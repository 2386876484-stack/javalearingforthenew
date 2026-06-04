<template>
  <div class="project-detail">
    <div v-if="loading"><el-skeleton :rows="10" animated /></div>

    <template v-else-if="project">
      <el-page-header @back="$router.push('/projects')">
        <template #content>
          <span class="detail-title">{{ project.name }}</span>
        </template>
        <template #extra>
          <el-tag :type="diffTypes[project.difficulty]">{{ diffLabels[project.difficulty] }}</el-tag>
        </template>
      </el-page-header>

      <div class="detail-body">
        <el-tabs v-model="activeTab" type="border-card">
          <el-tab-pane label="业务背景" name="desc">
            <div class="markdown-body" v-html="renderMd(project.description)" />
          </el-tab-pane>
          <el-tab-pane label="技术方案" name="tech">
            <div class="markdown-body" v-html="renderMd(project.techSolution)" />
          </el-tab-pane>
          <el-tab-pane label="核心代码" name="code">
            <div class="markdown-body" v-html="renderMd(project.coreCode)" />
          </el-tab-pane>
          <el-tab-pane label="简历建议" name="resume">
            <div class="markdown-body" v-html="renderMd(project.resumeTips)" />
          </el-tab-pane>
        </el-tabs>
      </div>
    </template>

    <el-empty v-else description="项目不存在" />
  </div>
</template>

<script setup>
import { ref, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import { projectApi } from '@/api/project'
import { marked } from 'marked'
import hljs from 'highlight.js'

const route = useRoute()
const project = ref(null)
const loading = ref(true)
const activeTab = ref('desc')

const diffLabels = { 1: '初级', 2: '中级', 3: '高级' }
const diffTypes = { 1: 'success', 2: 'warning', 3: 'danger' }

marked.setOptions({
  breaks: true, gfm: true,
  highlight(code, lang) {
    if (lang && hljs.getLanguage(lang)) return hljs.highlight(code, { language: lang }).value
    return hljs.highlightAuto(code).value
  }
})

function renderMd(text) {
  return marked.parse(text || '*暂无内容*')
}

async function fetchProject(id) {
  loading.value = true
  try { const res = await projectApi.getById(id); project.value = res.data }
  catch { project.value = null }
  finally { loading.value = false }
}

onMounted(() => fetchProject(route.params.id))
watch(() => route.params.id, (id) => { if (id) fetchProject(id) })
</script>

<style scoped>
.project-detail { max-width: 900px; margin: 0 auto; }
.detail-title { font-size: 20px; font-weight: 700; }
.detail-body { margin-top: 24px; }
.markdown-body { font-size: 15px; line-height: 1.8; color: #24292e; padding: 8px 0; }
.markdown-body :deep(h2) { margin-top: 24px; margin-bottom: 12px; font-size: 1.3em; }
.markdown-body :deep(pre) { border-radius: 8px; overflow-x: auto; }
.markdown-body :deep(pre code) { padding: 16px !important; font-size: 13px; line-height: 1.6; }
.markdown-body :deep(code) { font-family: 'SF Mono','Fira Code','Consolas',monospace; font-size: 0.9em; }
.markdown-body :deep(p) { margin-bottom: 16px; }
.markdown-body :deep(ul), .markdown-body :deep(ol) { padding-left: 24px; margin-bottom: 16px; }
</style>
