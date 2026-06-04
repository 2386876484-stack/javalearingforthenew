<template>
  <div class="home-page">
    <!-- Hero 区域 -->
    <section class="hero">
      <h1 class="hero-title">从 1 年到 3 年，系统进阶 Java 后端</h1>
      <p class="hero-subtitle">企业级实战课程 · 项目驱动学习 · 面试宝典助力跳槽晋升</p>
      <div class="hero-actions">
        <el-button type="primary" size="large" @click="$router.push('/articles')">开始学习</el-button>
        <el-button size="large" @click="$router.push('/register')">免费注册</el-button>
      </div>
      <div class="hero-stats">
        <div class="stat-item">
          <span class="stat-num">{{ stats.articles }}</span>
          <span class="stat-label">篇文章</span>
        </div>
        <div class="stat-item">
          <span class="stat-num">{{ stats.projects }}</span>
          <span class="stat-label">个实战项目</span>
        </div>
        <div class="stat-item">
          <span class="stat-num">{{ stats.questions }}</span>
          <span class="stat-label">道面试题</span>
        </div>
      </div>
    </section>

    <!-- 特色介绍 -->
    <section class="features">
      <h2 class="section-title">为什么选择 JavaSprint</h2>
      <div class="feature-grid">
        <div class="feature-card" v-for="item in features" :key="item.title">
          <div class="feature-icon" :style="{ background: item.bg }">
            <el-icon :size="28"><component :is="item.icon" /></el-icon>
          </div>
          <h3>{{ item.title }}</h3>
          <p>{{ item.desc }}</p>
        </div>
      </div>
    </section>

    <!-- 推荐文章 -->
    <section class="recommend-section" v-if="recommended.length > 0">
      <div class="section-header">
        <h2 class="section-title">推荐文章</h2>
        <el-button text type="primary" @click="$router.push('/articles')">查看全部 →</el-button>
      </div>
      <div class="article-grid">
        <div
          v-for="article in recommended"
          :key="article.id"
          class="article-mini-card"
          @click="$router.push(`/articles/${article.id}`)"
        >
          <el-tag size="small" type="warning" class="rec-badge">推荐</el-tag>
          <h4>{{ article.title }}</h4>
          <p>{{ article.summary }}</p>
          <div class="card-foot">
            <span>{{ article.categoryName }}</span>
            <span>{{ article.viewCount }} 阅读</span>
          </div>
        </div>
      </div>
    </section>

    <!-- 学习路径预览 -->
    <section class="path-preview">
      <h2 class="section-title">进阶路线图</h2>
      <el-steps :active="5" align-center>
        <el-step title="Java 基础" description="集合/并发/JVM" />
        <el-step title="Spring Boot" description="自动配置/安全" />
        <el-step title="微服务" description="Cloud/RPC" />
        <el-step title="容器化" description="Docker/K8s" />
        <el-step title="性能调优" description="诊断/优化" />
      </el-steps>
      <div class="path-action">
        <el-button type="primary" @click="$router.push('/path')">查看完整路线图</el-button>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { Monitor, Reading, Notebook, DataAnalysis } from '@element-plus/icons-vue'
import { articleApi } from '@/api/article'
import { projectApi } from '@/api/project'
import { interviewApi } from '@/api/interview'

const recommended = ref([])
const stats = ref({ articles: 0, projects: 0, questions: 0 })

const features = [
  { icon: Monitor, bg: '#e6f7ff', title: '系统化学习路径', desc: '从 Java 基础到微服务、容器化、性能调优，五阶段循序渐进构建完整知识体系。' },
  { icon: Reading, bg: '#f6ffed', title: '企业级实战文章', desc: '每篇文章来自真实项目经验，涵盖 MySQL 优化、Redis 缓存、消息队列等核心技术。' },
  { icon: Notebook, bg: '#fff7e6', title: '项目驱动进阶', desc: '电商、后台管理、高并发秒杀三大典型项目，从业务背景到简历书写建议一应俱全。' },
  { icon: DataAnalysis, bg: '#f9f0ff', title: '面试宝典', desc: '按标签筛选高频面试题，每道题附带详细解析，帮你系统准备技术面试。' }
]

onMounted(async () => {
  try {
    const [articleRes, projectRes, questionRes] = await Promise.all([
      articleApi.getPage({ page: 1, size: 4 }),
      projectApi.getList(),
      interviewApi.getQuestions({ page: 1, size: 1 })
    ])
    // 推荐文章 = 前 4 篇最新文章
    recommended.value = articleRes.data.records || []
    stats.value.articles = articleRes.data.total || 0
    stats.value.projects = (projectRes.data || []).length
    stats.value.questions = questionRes.data.total || 0
  } catch { /* ignore */ }
})
</script>

<style scoped>
.hero { text-align: center; padding: 64px 16px 48px; background: linear-gradient(135deg, #e6f7ff 0%, #f0f5ff 100%); border-radius: 16px; margin-bottom: 48px; }
.hero-title { font-size: 36px; font-weight: 700; color: #1a1a1a; margin: 0 0 16px; }
.hero-subtitle { font-size: 16px; color: #666; margin: 0 0 32px; }
.hero-actions { display: flex; gap: 12px; justify-content: center; margin-bottom: 40px; }
.hero-stats { display: flex; justify-content: center; gap: 48px; }
.stat-item { display: flex; flex-direction: column; }
.stat-num { font-size: 28px; font-weight: 700; color: #1890ff; }
.stat-label { font-size: 13px; color: #999; margin-top: 4px; }

.section-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; }
.section-header .section-title { margin: 0; }
.section-title { text-align: center; font-size: 24px; font-weight: 600; color: #1a1a1a; margin: 0 0 32px; }

.features { margin-bottom: 48px; }
.feature-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 24px; }
.feature-card { text-align: center; padding: 32px 16px; border-radius: 12px; background: #fff; border: 1px solid #f0f0f0; transition: box-shadow 0.3s; }
.feature-card:hover { box-shadow: 0 4px 16px rgba(0,0,0,0.08); }
.feature-icon { width: 56px; height: 56px; border-radius: 12px; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; color: #1890ff; }
.feature-card h3 { font-size: 16px; margin: 0 0 8px; color: #1a1a1a; }
.feature-card p { font-size: 13px; color: #888; line-height: 1.6; margin: 0; }

.recommend-section { margin-bottom: 48px; }
.article-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 16px; }
.article-mini-card {
  background: #fff; border: 1px solid #f0f0f0; border-radius: 10px;
  padding: 20px; cursor: pointer; transition: all 0.2s; position: relative;
}
.article-mini-card:hover { border-color: #1890ff; box-shadow: 0 2px 12px rgba(24,144,255,0.08); }
.article-mini-card h4 { font-size: 15px; font-weight: 600; margin: 12px 0 8px; color: #1a1a1a; }
.article-mini-card p { font-size: 13px; color: #888; margin: 0 0 12px; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
.card-foot { display: flex; justify-content: space-between; font-size: 12px; color: #aaa; }
.rec-badge { position: absolute; top: 12px; right: 12px; }

.path-preview { margin-bottom: 48px; }
.path-action { text-align: center; margin-top: 32px; }

@media (max-width: 768px) {
  .hero-title { font-size: 24px; }
  .feature-grid { grid-template-columns: 1fr; }
  .article-grid { grid-template-columns: 1fr; }
  .hero-stats { gap: 24px; }
}
</style>
