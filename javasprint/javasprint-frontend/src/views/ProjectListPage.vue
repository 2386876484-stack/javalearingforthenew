<template>
  <div class="project-page">
    <h1 class="page-title">项目实战库</h1>
    <p class="page-desc">从业务背景到简历书写，手把手带你实战企业级项目</p>

    <div v-if="loading">
      <el-skeleton :rows="3" animated v-for="i in 3" :key="i" style="margin-bottom:16px" />
    </div>

    <el-empty v-else-if="projects.length === 0" description="暂无项目" />

    <div v-else class="project-grid">
      <div
        v-for="p in projects"
        :key="p.id"
        class="project-card"
        @click="$router.push(`/projects/${p.id}`)"
      >
        <div class="card-cover" :style="{ background: coverColors[p.id % 5] }">
          <span class="cover-icon">{{ p.name[0] }}</span>
        </div>
        <div class="card-body">
          <h3>{{ p.name }}</h3>
          <p class="card-summary">{{ p.summary || '暂无简介' }}</p>
          <div class="card-footer">
            <el-tag :type="diffTypes[p.difficulty]" size="small">
              {{ diffLabels[p.difficulty] }}
            </el-tag>
            <div class="tech-tags">
              <el-tag
                v-for="tag in (p.techTags || '').split(',').filter(Boolean)"
                :key="tag"
                size="small"
                effect="plain"
              >{{ tag }}</el-tag>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { projectApi } from '@/api/project'

const projects = ref([])
const loading = ref(true)

const diffLabels = { 1: '初级', 2: '中级', 3: '高级' }
const diffTypes = { 1: 'success', 2: 'warning', 3: 'danger' }
const coverColors = ['#1890ff', '#52c41a', '#fa8c16', '#722ed1', '#eb2f96']

onMounted(async () => {
  try {
    const res = await projectApi.getList()
    projects.value = res.data
  } catch { /* ignore */ }
  finally { loading.value = false }
})
</script>

<style scoped>
.project-page { max-width: 1000px; margin: 0 auto; }
.page-title { font-size: 24px; font-weight: 700; color: #1a1a1a; margin: 0 0 8px; }
.page-desc { color: #999; margin: 0 0 32px; }
.project-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 20px; }
.project-card {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  cursor: pointer;
  border: 1px solid #f0f0f0;
  transition: all 0.2s;
}
.project-card:hover { border-color: #1890ff; box-shadow: 0 4px 16px rgba(24,144,255,0.1); transform: translateY(-2px); }
.card-cover {
  height: 80px;
  display: flex;
  align-items: center;
  justify-content: center;
}
.cover-icon { font-size: 28px; color: #fff; font-weight: 700; }
.card-body { padding: 16px 20px 20px; }
.card-body h3 { font-size: 16px; font-weight: 600; margin: 0 0 8px; color: #1a1a1a; }
.card-summary { font-size: 13px; color: #888; margin: 0 0 14px; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
.card-footer { display: flex; align-items: center; gap: 8px; flex-wrap: wrap; }
.tech-tags { display: flex; gap: 4px; flex-wrap: wrap; }
</style>
