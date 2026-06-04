<template>
  <div class="article-detail-page">
    <!-- 加载中 -->
    <template v-if="loading">
      <el-skeleton :rows="2" animated />
      <el-skeleton :rows="8" animated style="margin-top: 24px" />
    </template>

    <!-- 文章内容 -->
    <template v-else-if="article">
      <article class="article-content">
        <header class="article-header">
          <h1 class="article-title">{{ article.title }}</h1>
          <div class="article-meta">
            <span><el-icon><View /></el-icon> {{ article.viewCount }} 次阅读</span>
            <span><el-icon><Clock /></el-icon> {{ formatDate(article.createdAt) }}</span>
          </div>
          <!-- 操作按钮 -->
          <div class="article-actions" v-if="userStore.isLoggedIn">
            <el-button
              :type="isFavorited ? 'warning' : 'default'"
              size="small"
              @click="toggleFavorite"
            >
              <el-icon><Star /></el-icon> {{ isFavorited ? '已收藏' : '收藏' }}
            </el-button>
            <el-button
              :type="progressStatus === 2 ? 'success' : 'default'"
              size="small"
              @click="toggleComplete"
            >
              <el-icon><Check /></el-icon> {{ progressStatus === 2 ? '已完成' : '标记完成' }}
            </el-button>
          </div>
          <el-divider />
        </header>

        <!-- Markdown 渲染区 -->
        <div class="markdown-body" v-html="renderedContent" />
      </article>
    </template>

    <!-- 文章不存在 -->
    <el-empty v-else description="文章不存在" />
  </div>
</template>

<script setup>
import { ref, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { articleApi } from '@/api/article'
import { favoriteApi } from '@/api/favorite'
import { progressApi } from '@/api/progress'
import { marked } from 'marked'
import hljs from 'highlight.js'
import 'highlight.js/styles/github-dark.css'
import { ElMessage } from 'element-plus'

const route = useRoute()
const userStore = useUserStore()
const article = ref(null)
const loading = ref(true)
const isFavorited = ref(false)
const progressStatus = ref(0)

marked.setOptions({
  breaks: true, gfm: true,
  highlight(code, lang) {
    if (lang && hljs.getLanguage(lang)) return hljs.highlight(code, { language: lang }).value
    return hljs.highlightAuto(code).value
  }
})

const renderedContent = ref('')

async function fetchArticle(id) {
  loading.value = true
  try {
    const res = await articleApi.getById(id)
    article.value = res.data
    renderedContent.value = marked.parse(res.data.content || '*暂无内容*')

    // 登录状态下检查收藏和进度
    if (userStore.isLoggedIn) {
      checkFavorite()
      checkProgress()
    }
  } catch { article.value = null }
  finally { loading.value = false }
}

async function checkFavorite() {
  try {
    const res = await favoriteApi.check(article.value.id)
    isFavorited.value = res.data
  } catch { /* */ }
}

async function checkProgress() {
  try {
    const res = await progressApi.getList()
    const list = res.data || []
    const found = list.find(p => p.progressType === 'ARTICLE' && p.articleId === article.value.id)
    progressStatus.value = found ? found.status : 0
  } catch { /* */ }
}

async function toggleFavorite() {
  try {
    if (isFavorited.value) {
      await favoriteApi.remove(article.value.id)
      isFavorited.value = false
      ElMessage.success('已取消收藏')
    } else {
      await favoriteApi.add(article.value.id)
      isFavorited.value = true
      ElMessage.success('收藏成功')
    }
  } catch { /* */ }
}

async function toggleComplete() {
  const newStatus = progressStatus.value === 2 ? 0 : 2
  try {
    await progressApi.mark({ progressType: 'ARTICLE', targetId: article.value.id, status: newStatus })
    progressStatus.value = newStatus
    ElMessage.success(newStatus === 2 ? '已标记完成' : '已取消标记')
  } catch { /* */ }
}

function formatDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('zh-CN')
}

onMounted(() => fetchArticle(route.params.id))
watch(() => route.params.id, (newId) => { if (newId) fetchArticle(newId) })
</script>

<style scoped>
.article-detail-page { max-width: 800px; margin: 0 auto; }
.article-header { margin-bottom: 32px; }
.article-title { font-size: 28px; font-weight: 700; color: #1a1a1a; margin: 0 0 16px; line-height: 1.4; }
.article-meta { display: flex; gap: 24px; font-size: 13px; color: #999; margin-bottom: 12px; }
.article-meta span { display: flex; align-items: center; gap: 4px; }
.article-actions { display: flex; gap: 8px; }

.markdown-body { font-size: 15px; line-height: 1.8; color: #24292e; }
.markdown-body :deep(h1), .markdown-body :deep(h2), .markdown-body :deep(h3) {
  margin-top: 24px; margin-bottom: 16px; font-weight: 600; color: #1a1a1a;
}
.markdown-body :deep(h1) { font-size: 1.8em; border-bottom: 1px solid #eaecef; padding-bottom: 8px; }
.markdown-body :deep(h2) { font-size: 1.5em; border-bottom: 1px solid #eaecef; padding-bottom: 6px; }
.markdown-body :deep(p) { margin-bottom: 16px; }
.markdown-body :deep(ul), .markdown-body :deep(ol) { padding-left: 24px; margin-bottom: 16px; }
.markdown-body :deep(pre) { margin-bottom: 16px; border-radius: 8px; overflow-x: auto; }
.markdown-body :deep(pre code) { padding: 16px !important; font-size: 13px; line-height: 1.6; }
.markdown-body :deep(code) { font-family: 'SF Mono','Fira Code','Consolas',monospace; font-size: 0.9em; }
.markdown-body :deep(blockquote) { border-left: 4px solid #1890ff; padding: 8px 16px; margin: 0 0 16px; color: #666; background: #f6f8fa; }
.markdown-body :deep(table) { width: 100%; border-collapse: collapse; margin-bottom: 16px; }
.markdown-body :deep(th), .markdown-body :deep(td) { border: 1px solid #e1e4e8; padding: 8px 12px; text-align: left; }
.markdown-body :deep(th) { background: #f6f8fa; font-weight: 600; }
.markdown-body :deep(img) { max-width: 100%; }
.markdown-body :deep(a) { color: #1890ff; }

@media (max-width: 768px) {
  .article-title { font-size: 22px; }
  .article-meta { flex-wrap: wrap; gap: 12px; }
}
</style>
