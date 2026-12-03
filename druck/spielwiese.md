---
title: Spielwiese – Druckansicht
search: false
outline: false
prev: false
next: false
---

<script setup>
import { data } from './spielwiese.data.mjs'
</script>

# Spielwiese – Druckansicht

<SectionPrintBook :articles="data.articles" :title="data.title" />
