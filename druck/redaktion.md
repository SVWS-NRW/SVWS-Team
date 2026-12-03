---
title: Redaktion – Druckansicht
search: false
outline: false
prev: false
next: false
---

<script setup>
import { data } from './redaktion.data.mjs'
</script>

# Redaktion – Druckansicht

<SectionPrintBook :articles="data.articles" :title="data.title" />
