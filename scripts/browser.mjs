import { chromium } from 'playwright'
import { createServer } from 'node:http'
import { readFile, mkdir } from 'node:fs/promises'
import { extname, resolve, sep } from 'node:path'
import assert from 'node:assert/strict'
import project from '../.vitepress/project.json' with { type: 'json' }
import navigation from '../.vitepress/navigation.json' with { type: 'json' }

const dist=resolve('.vitepress/dist')
const mime={'.html':'text/html; charset=utf-8','.js':'application/javascript','.css':'text/css','.png':'image/png','.jpg':'image/jpeg','.jpeg':'image/jpeg','.svg':'image/svg+xml','.webp':'image/webp'}
const server=createServer(async (request,response)=>{
 try{
  const url=new URL(request.url,'http://localhost')
  let pathname=decodeURIComponent(url.pathname)
  if(pathname.endsWith('/'))pathname+='index.html'
  if(!extname(pathname))pathname+='.html'
  const file=resolve(dist,'.'+pathname)
  if(!file.startsWith(dist+sep))throw Error('Ungültiger Pfad')
  const bytes=await readFile(file)
  response.writeHead(200,{'Content-Type':mime[extname(file)]||'application/octet-stream'})
  response.end(bytes)
 }catch{
  response.writeHead(404)
  response.end()
 }
})
await new Promise(resolve=>server.listen(0,'127.0.0.1',resolve))
const base='http://127.0.0.1:'+server.address().port
let browser
await mkdir('test-results',{recursive:true})
try{
 browser=await chromium.launch()
 const page=await browser.newPage()
 await page.addInitScript(()=>{window.print=()=>{window.__printCount=(window.__printCount||0)+1}})
 const pageErrors=[]
 page.on('pageerror',error=>pageErrors.push(error.message))
 const view=async route=>{
  const response=await page.goto(base+route,{waitUntil:'networkidle'})
  assert.equal(response.status(),200,route)
 }
 const headings=project.repo.endsWith('SVWS-Schulungen')?['Arnsberg','Detmold','Düsseldorf','Köln','Münster','Hilfe']:['Tipps','Neu im Team','Fachberatung','Moderation','Datenbanken','Workshops','Redaktion']
 await page.setViewportSize({width:1440,height:900})
 await view('/')
 for(const [label,route] of [['Impressum','impressum'],['Datenschutzerklärung','datenschutz'],['Barrierefreiheitserklärung','barrierefreiheit'],['Leichte Sprache','leichtesprache'],['Lizenz','LICENSE']]){
  const link=page.locator('.site-footer').getByRole('link',{name:label,exact:true})
  assert.equal(await link.getAttribute('href'),'/'+route+'.html')
  await link.click()
  await page.waitForURL('**/'+route+'.html')
  await view('/')
 }
 assert.deepEqual((await page.locator('.VPNavBarMenu > a').allTextContents()).map(text=>text.trim()),headings)
 assert.equal((await page.locator('.VPNavBarTitle .title').innerText()).trim(),'SVWS-Team')
 assert.deepEqual(await page.locator('.VPHero .actions a').evaluateAll(links=>links.map(link=>[
  link.textContent.trim(),link.getAttribute('href')
 ])),[
  ['Neu im Team','/neu-im-team/'],
  ['SVWS-Doku','https://doku.svws-nrw.de/'],
  ['SchILD3-Doku','https://schild3.svws-nrw.de/']
 ])
 for(const section of navigation.nav){
  await view(section.link)
  assert.equal((await page.locator('#VPSidebarNav a').first().innerText()).trim(),'Rubrik drucken',section.text)
  const sidebar=page.locator('#VPSidebarNav')
  assert.equal(await sidebar.locator('.VPSidebarItem.level-0').count(),1,section.text)
  assert.equal(await sidebar.getByText('Weitere Bereiche',{exact:true}).count(),0,section.text)
  const entries=(await sidebar.locator('.VPSidebarItem.level-1 > .item a').allTextContents()).map(text=>text.trim())
  if(section.link==='/neu-im-team/'){
   assert.equal((await sidebar.locator('.VPSidebarItem.level-0 > .item').innerText()).trim(),'Neu im Team')
   assert.deepEqual(entries,['Rubrik drucken','Erste Schritte','Kommunikation','Zusammenarbeit','Wichtige Links'])
  }
  if(section.link==='/Datenbanken/'){
   assert.deepEqual(entries,['Rubrik drucken','Übersicht','Testdatenbanken','Schulungsdatenbanken','Problemdatenbanken'])
  }
 }
 await view('/moderation/')
 const sidebarLinks=await page.locator('#VPSidebarNav a').allTextContents()
 assert.deepEqual(sidebarLinks.slice(0,7).map(text=>text.trim()),['Rubrik drucken','Übersicht','Schulung vorbereiten','Schulung durchführen','Schulung nachbereiten','Schulungsvorlagen','Material weiterentwickeln'])
 await view('/beratung/arbeitsplatz.html')
 const workplace=page.locator('#VPSidebarNav .VPSidebarItem.level-1').filter({has:page.getByRole('link',{name:'Arbeitsplatz vorbereiten',exact:true})})
 const children=(await workplace.locator('.VPSidebarItem.level-2 > .item a').allTextContents()).map(text=>text.trim())
 assert.deepEqual(children,['Testumgebung','Ergänzende Installationsbilder'])
 await view('/moderation/')
 const moderation=(await page.locator('#VPSidebarNav .VPSidebarItem.level-1 > .item a').allTextContents()).map(text=>text.trim())
 assert.equal(moderation.at(-1),'Schulungsumgebung')
 for(const [route,section] of [['/umgebungen/einrichten.html','Fachberatung'],['/Fachberatung_Fortbildungen/Installation_Fachberatung_Moderation_offline/','Fachberatung'],['/Fachberatung_Anleitungen/Test-_und_Schulungsserver/','Moderation']]){
  await view(route)
  assert.deepEqual((await page.locator('.VPNavBarMenu > a.active').allTextContents()).map(text=>text.trim()),[section],route)
 }
 await view('/technik/')
 await page.waitForURL('**/Datenbanken/')
 const article='/redaktion/github-editor.html'
 for(const width of [1440,390]){
  await page.setViewportSize({width,height:900})
  await view(article)
  const controls=page.locator('h1 .article-print-controls')
  await controls.waitFor()
  assert.deepEqual(await controls.locator('a').evaluateAll(links=>links.map(link=>link.href)),[
   'https://github.com/'+project.repo+'/edit/dev/redaktion/github-editor.md',
   'https://github.dev/'+project.repo+'/blob/dev/redaktion/github-editor.md'
  ])
  for(const dark of [false,true]){
   await page.evaluate(value=>document.documentElement.classList.toggle('dark',value),dark)
   assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+2),'Kein horizontaler Überlauf')
   await page.emulateMedia({media:'print'})
   assert.equal(await controls.evaluate(node=>getComputedStyle(node).display),'none')
   await page.emulateMedia({media:'screen'})
  }
  await controls.locator('button').click()
  await page.waitForFunction(()=>window.__printCount===1)
 }
 await view('/redaktion/mitarbeiten.html')
 await page.locator('.article-editor-link').first().waitFor()
 assert.equal(await page.locator('.article-editor-link').first().getAttribute('href'),'https://github.com/'+project.repo+'/edit/dev/CONTRIBUTING.md')
 await view('/redaktion/redaktionsworkflow.html')
 await page.locator('.article-editor-link').first().waitFor()
 assert.equal(await page.locator('.article-editor-link').first().getAttribute('href'),'https://github.com/'+project.repo+'/edit/dev/WORKFLOW.md')
 await view('/redaktion/alle-artikel.html')
 assert.ok(await page.locator('.article-index a').count()>10)
 assert.match(await page.locator('.article-index a').first().getAttribute('href'),/artikel=az/)
 await view('/redaktion/github-editor.html?artikel=az')
 await page.locator('.article-editor-link').first().waitFor()
 await page.locator('#VPSidebarNav a[href*="artikel=az"]').first().waitFor({state:'attached'})
 await view('/bilder/')
 const catalog=page.locator('.vp-doc img').first()
 await catalog.waitFor()
 assert(await catalog.evaluate(img=>img.decode().then(()=>img.naturalWidth>0)))
 for(const group of Object.values(navigation.sections)){
  const link=group.find(item=>item.link?.startsWith('/druck/')).link
  await view(link+'.html')
  assert.ok(await page.locator('.book-toc li').count()>0,link)
  assert.equal(await page.locator('.article-print-controls').count(),0)
 }
 for(const route of ['/druck/redaktion.html', project.repo.endsWith('SVWS-Schulungen') ? '/druck/arnsberg.html' : '/druck/datenbanken-installation.html']){
  await view(route)
  await page.locator('.book-toolbar button').click()
  await page.waitForFunction(()=>window.__printCount===1)
 }
 assert.deepEqual(pageErrors,[],'Keine Browserfehler')
 console.log('Kopfmenü, Druck und Editoren, A–Z-Navigation, Bilderkatalog und Rubrikdruck geprüft.')
}catch(error){
 if(browser?.contexts()[0]?.pages()[0])await browser.contexts()[0].pages()[0].screenshot({path:'test-results/bedienung.png',fullPage:false})
 throw error
}finally{
 await browser?.close()
 server.close()
}
