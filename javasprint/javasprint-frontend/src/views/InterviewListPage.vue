<template>
  <div class="interview-page">
    <h1 class="page-title">面试宝典</h1>
    <p class="page-desc">按标签筛选高频面试题，点击展开详细解析</p>

    <!-- 标签筛选 -->
    <div class="tag-filter">
      <el-tag
        v-for="tag in tags"
        :key="tag.id"
        :effect="activeTagId === tag.id ? 'dark' : 'plain'"
        :type="activeTagId === tag.id ? 'primary' : 'info'"
        class="filter-tag"
        @click="selectTag(tag.id)"
      >{{ tag.name }}</el-tag>
    </div>

    <!-- 搜索 -->
    <div class="search-row">
      <el-input v-model="keyword" placeholder="搜索面试题..." prefix-icon="Search" clearable
        @keyup.enter="fetchQuestions" @clear="fetchQuestions" />
      <el-button type="primary" @click="fetchQuestions">搜索</el-button>
    </div>

    <!-- 题目列表 -->
    <div v-if="loading"><el-skeleton :rows="2" animated v-for="i in 3" :key="i" style="margin-bottom:12px" /></div>
    <el-empty v-else-if="questions.length === 0" description="暂无匹配的面试题" />

    <div v-else class="question-list">
      <div v-for="q in questions" :key="q.id" class="question-item" @click="toggleExpand(q)">
        <div class="q-header">
          <span class="q-title">{{ q.title }}</span>
          <div class="q-meta">
            <el-tag :type="diffTags[q.difficulty]" size="small">{{ diffLabels[q.difficulty] }}</el-tag>
            <el-icon :class="{ expanded: expandedId === q.id }"><ArrowDown /></el-icon>
          </div>
        </div>
        <div v-if="expandedId === q.id" class="q-answer">
          <div class="markdown-body" v-html="renderMd(q.answer || '*暂无解析*')" />
        </div>
      </div>
    </div>

    <!-- 分页 -->
    <div class="pagination-wrap" v-if="total > size">
      <el-pagination v-model:current-page="page" :page-size="size" :total="total"
        layout="prev, pager, next" @current-change="fetchQuestions" />
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { interviewApi } from '@/api/interview'
import { marked } from 'marked'
import hljs from 'highlight.js'

const tags = ref([])
const questions = ref([])
const activeTagId = ref(null)
const keyword = ref('')
const page = ref(1)
const size = ref(10)
const total = ref(0)
const loading = ref(false)
const expandedId = ref(null)

const diffLabels = { 1: '简单', 2: '中等', 3: '困难' }
const diffTags = { 1: 'success', 2: 'warning', 3: 'danger' }

marked.setOptions({
  breaks: true, gfm: true,
  highlight(code, lang) {
    if (lang && hljs.getLanguage(lang)) return hljs.highlight(code, { language: lang }).value
    return hljs.highlightAuto(code).value
  }
})

function renderMd(text) { return marked.parse(text || '') }

onMounted(async () => {
  try { const res = await interviewApi.getTags(); tags.value = res.data } catch { /* */ }
  fetchQuestions()
})

function selectTag(tagId) {
  activeTagId.value = activeTagId.value === tagId ? null : tagId
  page.value = 1
  fetchQuestions()
}

function toggleExpand(q) {
  expandedId.value = expandedId.value === q.id ? null : q.id
  // 展开时同时加载详情(浏览量+1)
  if (expandedId.value === q.id) {
    interviewApi.getQuestionDetail(q.id).then(res => {
      if (res.data?.question) {
        q.answer = res.data.question.answer
        q.viewCount = res.data.question.viewCount
      }
    }).catch(() => {})
  }
}

async function fetchQuestions() {
  loading.value = true
  try {
    const res = await interviewApi.getQuestions({
      page: page.value, size: size.value,
      tagId: activeTagId.value || undefined,
      keyword: keyword.value || undefined
    })
    questions.value = res.data.records
    total.value = res.data.total
  } catch { /* */ }
  finally { loading.value = false }
}
</script>

<style scoped>
.interview-page { max-width: 800px; margin: 0 auto; }
.page-title { font-size: 24px; font-weight: 700; color: #1a1a1a; margin: 0 0 8px; }
.page-desc { color: #999; margin: 0 0 24px; }
.tag-filter { display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 16px; }
.filter-tag { cursor: pointer; }
.search-row { display: flex; gap: 8px; margin-bottom: 24px; }
.question-item {
  background: #fff;
  border: 1px solid #f0f0f0;
  border-radius: 10px;
  padding: 16px 20px;
  margin-bottom: 10px;
  cursor: pointer;
  transition: all 0.2s;
}
.question-item:hover { border-color: #1890ff; }
.q-header { display: flex; justify-content: space-between; align-items: center; }
.q-title { font-size: 15px; font-weight: 600; color: #1a1a1a; }
.q-meta { display: flex; align-items: center; gap: 12px; }
.q-meta .el-icon { transition: transform 0.2s; }
.q-meta .el-icon.expanded { transform: rotate(180deg); }
.q-answer { margin-top: 16px; padding-top: 16px; border-top: 1px solid #f0f0f0; }
.markdown-body { font-size: 14px; line-height: 1.8; color: #24292e; }
.markdown-body :deep(pre) { border-radius: 8px; overflow-x: auto; }
.markdown-body :deep(pre code) { padding: 16px !important; font-size: 13px; }
.markdown-body :deep(code) { font-family: 'SF Mono','Fira Code','Consolas',monospace; }
.pagination-wrap { display: flex; justify-content: center; margin-top: 24px; }
</style>
