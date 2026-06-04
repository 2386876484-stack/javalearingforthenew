<template>
  <div class="profile-page">
    <h1 class="page-title">个人中心</h1>

    <div v-if="!userStore.isLoggedIn" class="need-login">
      <el-empty description="请先登录查看个人中心">
        <el-button type="primary" @click="$router.push('/login')">去登录</el-button>
      </el-empty>
    </div>

    <template v-else>
      <!-- 用户信息卡片 -->
      <el-card class="user-card">
        <div class="user-info">
          <el-avatar :size="64" style="background-color:#1890ff;font-size:24px">
            {{ (userStore.userInfo?.nickname || 'U')[0].toUpperCase() }}
          </el-avatar>
          <div class="user-detail">
            <h2>{{ userStore.userInfo?.nickname }}</h2>
            <p>@{{ userStore.userInfo?.username }} · {{ userStore.userInfo?.role === 'ADMIN' ? '管理员' : '普通用户' }}</p>
          </div>
        </div>
      </el-card>

      <!-- 进度统计 -->
      <el-card class="stats-card">
        <template #header><h3>学习进度概览</h3></template>
        <div v-if="loadingStats"><el-skeleton :rows="2" animated /></div>
        <div v-else class="stats-grid">
          <div class="stat-item" v-for="item in statItems" :key="item.key">
            <el-progress type="dashboard" :percentage="item.percent" :color="item.color" :stroke-width="8" :width="120">
              <template #default="{ percentage }">
                <span class="percent-text">{{ percentage }}%</span>
              </template>
            </el-progress>
            <p class="stat-label">{{ item.label }}</p>
            <p class="stat-detail">{{ item.completed }}/{{ item.total }}</p>
          </div>
        </div>
      </el-card>

      <!-- 最近收藏 -->
      <el-card class="fav-card" v-if="favoriteArticles.length > 0">
        <template #header><h3>我的收藏</h3></template>
        <div class="fav-list">
          <div
            v-for="a in favoriteArticles"
            :key="a.id"
            class="fav-item"
            @click="$router.push(`/articles/${a.id}`)"
          >
            <span class="fav-title">{{ a.title }}</span>
            <span class="fav-meta">{{ a.viewCount }} 阅读</span>
          </div>
        </div>
      </el-card>

      <el-empty v-else description="还没有收藏文章，去课程文章看看吧" :image-size="80">
        <el-button type="primary" @click="$router.push('/articles')">浏览文章</el-button>
      </el-empty>
    </template>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useUserStore } from '@/stores/user'
import { progressApi } from '@/api/progress'
import { favoriteApi } from '@/api/favorite'

const userStore = useUserStore()
const stats = ref({})
const loadingStats = ref(true)
const favoriteArticles = ref([])

const statItems = computed(() => [
  {
    key: 'ARTICLE', label: '文章学习', color: '#1890ff',
    total: stats.value.ARTICLE?.total || 0,
    completed: stats.value.ARTICLE?.completed || 0,
    percent: stats.value.ARTICLE?.total > 0 ? Math.round((stats.value.ARTICLE.completed || 0) / stats.value.ARTICLE.total * 100) : 0
  },
  {
    key: 'PROJECT', label: '项目实战', color: '#52c41a',
    total: stats.value.PROJECT?.total || 0,
    completed: stats.value.PROJECT?.completed || 0,
    percent: stats.value.PROJECT?.total > 0 ? Math.round((stats.value.PROJECT.completed || 0) / stats.value.PROJECT.total * 100) : 0
  },
  {
    key: 'PATH_NODE', label: '学习路径', color: '#fa8c16',
    total: stats.value.PATH_NODE?.total || 0,
    completed: stats.value.PATH_NODE?.completed || 0,
    percent: stats.value.PATH_NODE?.total > 0 ? Math.round((stats.value.PATH_NODE.completed || 0) / stats.value.PATH_NODE.total * 100) : 0
  }
])

onMounted(async () => {
  if (!userStore.isLoggedIn) return

  try {
    const [statsRes, favRes] = await Promise.all([
      progressApi.getStats(),
      favoriteApi.getMyList()
    ])
    stats.value = statsRes.data
    favoriteArticles.value = favRes.data || []
  } catch { /* */ }
  finally { loadingStats.value = false }
})
</script>

<style scoped>
.profile-page { max-width: 800px; margin: 0 auto; }
.page-title { font-size: 24px; font-weight: 700; color: #1a1a1a; margin: 0 0 24px; }
.user-card { margin-bottom: 24px; }
.user-info { display: flex; align-items: center; gap: 20px; }
.user-detail h2 { font-size: 20px; font-weight: 600; margin: 0 0 4px; }
.user-detail p { font-size: 14px; color: #999; margin: 0; }
.stats-card { margin-bottom: 24px; }
.stats-card h3, .fav-card h3 { margin: 0; font-size: 16px; font-weight: 600; }
.stats-grid { display: flex; justify-content: space-around; flex-wrap: wrap; gap: 24px; }
.stat-item { text-align: center; }
.stat-label { font-size: 15px; font-weight: 600; color: #1a1a1a; margin: 8px 0 4px; }
.stat-detail { font-size: 13px; color: #999; margin: 0; }
.percent-text { font-size: 20px; font-weight: 700; }
.need-login { padding: 60px 0; }

.fav-list { display: flex; flex-direction: column; gap: 8px; }
.fav-item {
  display: flex; justify-content: space-between; align-items: center;
  padding: 12px 16px; border-radius: 8px; cursor: pointer;
  background: #fafafa; transition: all 0.2s;
}
.fav-item:hover { background: #e6f7ff; }
.fav-title { font-size: 14px; font-weight: 500; color: #1a1a1a; }
.fav-meta { font-size: 12px; color: #aaa; white-space: nowrap; margin-left: 12px; }
</style>
