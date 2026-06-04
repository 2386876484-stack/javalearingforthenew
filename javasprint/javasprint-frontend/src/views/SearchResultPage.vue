<template>
  <div class="search-page">
    <!-- 搜索框 -->
    <div class="search-header">
      <el-input
        v-model="keyword"
        size="large"
        placeholder="搜索文章或面试题..."
        prefix-icon="Search"
        clearable
        @keyup.enter="doSearch"
      />
      <el-button type="primary" size="large" @click="doSearch">搜索</el-button>
    </div>

    <div v-if="loading"><el-skeleton :rows="4" animated /></div>

    <template v-else-if="searched">
      <!-- 文章结果 -->
      <section class="result-section">
        <h3>文章 ({{ articles.length }})</h3>
        <el-empty v-if="articles.length === 0" description="未找到相关文章" :image-size="60" />
        <ArticleCard
          v-for="a in articles" :key="'a'+a.id" :article="a"
          @click="$router.push(`/articles/${a.id}`)"
        />
      </section>

      <!-- 面试题结果 -->
      <section class="result-section">
        <h3>面试题 ({{ questions.length }})</h3>
        <el-empty v-if="questions.length === 0" description="未找到相关面试题" :image-size="60" />
        <div v-for="q in questions" :key="'q'+q.id" class="q-item" @click="$router.push('/interview')">
          <span class="q-title">{{ q.title }}</span>
          <el-tag :type="diffTags[q.difficulty]" size="small">{{ diffLabels[q.difficulty] }}</el-tag>
        </div>
      </section>
    </template>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRoute } from 'vue-router'
import { searchApi } from '@/api/search'
import ArticleCard from '@/components/ArticleCard.vue'

const route = useRoute()
const keyword = ref(route.query.keyword || '')
const articles = ref([])
const questions = ref([])
const loading = ref(false)
const searched = ref(false)

const diffLabels = { 1: '简单', 2: '中等', 3: '困难' }
const diffTags = { 1: 'success', 2: 'warning', 3: 'danger' }

async function doSearch() {
  if (!keyword.value.trim()) return
  loading.value = true
  searched.value = true
  try {
    const res = await searchApi.search({ keyword: keyword.value, size: 5 })
    articles.value = res.data.articles || []
    questions.value = res.data.questions || []
  } catch { /* ignore */ }
  finally { loading.value = false }
}

// 如果 URL 携带 keyword，自动搜索
if (keyword.value) doSearch()
</script>

<style scoped>
.search-page { max-width: 800px; margin: 0 auto; }
.search-header { display: flex; gap: 12px; margin-bottom: 32px; }
.result-section { margin-bottom: 32px; }
.result-section h3 { font-size: 17px; font-weight: 600; color: #1a1a1a; margin: 0 0 12px; }
.q-item {
  display: flex; justify-content: space-between; align-items: center;
  padding: 14px 20px; background: #fff; border: 1px solid #f0f0f0;
  border-radius: 8px; margin-bottom: 8px; cursor: pointer; transition: all 0.2s;
}
.q-item:hover { border-color: #1890ff; }
.q-title { font-size: 14px; font-weight: 500; color: #1a1a1a; }
</style>
