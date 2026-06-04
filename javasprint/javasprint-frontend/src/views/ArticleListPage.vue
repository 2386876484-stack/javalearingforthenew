<template>
  <div class="article-list-page">
    <!-- 页面标题 -->
    <div class="page-header">
      <h1>课程文章</h1>
      <!-- 搜索框 -->
      <div class="search-bar">
        <el-input
          v-model="keyword"
          placeholder="搜索文章标题或摘要..."
          prefix-icon="Search"
          clearable
          @keyup.enter="handleSearch"
          @clear="handleSearch"
        />
        <el-button type="primary" @click="handleSearch">搜索</el-button>
      </div>
    </div>

    <div class="article-layout">
      <!-- 左侧分类导航 -->
      <aside class="category-sidebar">
        <h3>技术分类</h3>
        <el-menu :default-active="String(activeCategoryId)" @select="handleCategoryChange">
          <el-menu-item index="0">
            <el-icon><Grid /></el-icon>
            <span>全部文章</span>
          </el-menu-item>
          <el-menu-item
            v-for="cat in categories"
            :key="cat.id"
            :index="String(cat.id)"
          >
            <el-icon><Folder /></el-icon>
            <span>{{ cat.name }}</span>
          </el-menu-item>
        </el-menu>
      </aside>

      <!-- 右侧文章列表 -->
      <div class="article-main">
        <!-- 加载中 -->
        <div v-if="loading" class="loading-wrapper">
          <el-skeleton :rows="3" animated v-for="i in 3" :key="i" style="margin-bottom: 24px" />
        </div>

        <!-- 空状态 -->
        <el-empty v-else-if="articles.length === 0" description="暂无文章" />

        <!-- 文章卡片列表 -->
        <template v-else>
          <ArticleCard
            v-for="article in articles"
            :key="article.id"
            :article="article"
            @click="$router.push(`/articles/${article.id}`)"
          />

          <!-- 分页 -->
          <div class="pagination-wrapper">
            <el-pagination
              v-model:current-page="page"
              :page-size="size"
              :total="total"
              layout="prev, pager, next, total"
              @current-change="fetchArticles"
            />
          </div>
        </template>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { categoryApi } from '@/api/category'
import { articleApi } from '@/api/article'
import ArticleCard from '@/components/ArticleCard.vue'

// 分类列表
const categories = ref([])
const activeCategoryId = ref(0)

// 文章列表
const articles = ref([])
const loading = ref(false)
const page = ref(1)
const size = ref(10)
const total = ref(0)
const keyword = ref('')

onMounted(async () => {
  // 并行加载分类和文章
  await Promise.all([fetchCategories(), fetchArticles()])
})

async function fetchCategories() {
  try {
    const res = await categoryApi.getTree()
    categories.value = res.data
  } catch { /* ignore */ }
}

async function fetchArticles() {
  loading.value = true
  try {
    const params = {
      page: page.value,
      size: size.value,
      keyword: keyword.value || undefined
    }
    if (activeCategoryId.value > 0) {
      params.categoryId = activeCategoryId.value
    }
    const res = await articleApi.getPage(params)
    articles.value = res.data.records
    total.value = res.data.total
  } catch { /* ignore */ }
  finally {
    loading.value = false
  }
}

function handleCategoryChange(index) {
  activeCategoryId.value = Number(index)
  page.value = 1
  fetchArticles()
}

function handleSearch() {
  page.value = 1
  fetchArticles()
}
</script>

<style scoped>
.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 16px;
  margin-bottom: 24px;
}
.page-header h1 {
  font-size: 24px;
  font-weight: 700;
  color: #1a1a1a;
  margin: 0;
}
.search-bar {
  display: flex;
  gap: 8px;
  width: 360px;
}
.article-layout {
  display: flex;
  gap: 24px;
}
.category-sidebar {
  width: 200px;
  flex-shrink: 0;
}
.category-sidebar h3 {
  font-size: 16px;
  font-weight: 600;
  color: #1a1a1a;
  margin: 0 0 12px;
  padding-left: 12px;
}
.article-main {
  flex: 1;
  min-width: 0;
}
.pagination-wrapper {
  display: flex;
  justify-content: center;
  margin-top: 24px;
}
@media (max-width: 768px) {
  .article-layout { flex-direction: column; }
  .category-sidebar { width: 100%; }
  .search-bar { width: 100%; }
}
</style>
