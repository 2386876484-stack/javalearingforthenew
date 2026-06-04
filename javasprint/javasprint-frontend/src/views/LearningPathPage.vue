<template>
  <div class="path-page">
    <h1 class="page-title">学习路径</h1>
    <p class="page-desc">五阶段循序渐进，从 Java 基础到性能调优</p>

    <div v-if="loading" class="loading-wrap">
      <el-skeleton :rows="4" animated v-for="i in 3" :key="i" style="margin-bottom:24px" />
    </div>

    <template v-else>
      <div v-for="(nodes, phase) in groupedNodes" :key="phase" class="phase-section">
        <h2 class="phase-title">
          <span class="phase-icon">{{ phaseIcons[phase] }}</span>
          {{ phaseNames[phase] || '阶段 ' + phase }}
        </h2>
        <el-timeline>
          <el-timeline-item
            v-for="node in nodes"
            :key="node.id"
            :timestamp="node.description"
            placement="top"
            :color="getNodeStatus(node.id) === 2 ? '#67c23a' : nodeColors[phase]"
            size="large"
          >
            <el-card shadow="hover" class="node-card">
              <div class="node-header">
                <h3>{{ node.name }}</h3>
                <el-tag :type="getNodeStatus(node.id) === 2 ? 'success' : 'info'" size="small">
                  {{ getNodeStatus(node.id) === 2 ? '已完成' : '未开始' }}
                </el-tag>
              </div>
              <el-button
                v-if="userStore.isLoggedIn"
                :type="getNodeStatus(node.id) === 2 ? 'default' : 'primary'"
                size="small"
                @click="toggleNode(node)"
              >
                {{ getNodeStatus(node.id) === 2 ? '取消完成' : '标记完成' }}
              </el-button>
            </el-card>
          </el-timeline-item>
        </el-timeline>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useUserStore } from '@/stores/user'
import { pathApi } from '@/api/path'
import { progressApi } from '@/api/progress'
import { ElMessage } from 'element-plus'

const userStore = useUserStore()
const groupedNodes = ref({})
const progressMap = ref({})
const loading = ref(true)

const phaseNames = { 1: '一、Java 基础', 2: '二、Spring Boot', 3: '三、微服务', 4: '四、容器化', 5: '五、性能调优' }
const phaseIcons = { 1: '☕', 2: '🍃', 3: '☁️', 4: '🐳', 5: '⚡' }
const nodeColors = { 1: '#f56c6c', 2: '#67c23a', 3: '#409eff', 4: '#1890ff', 5: '#e6a23c' }

onMounted(async () => {
  try {
    const [nodesRes] = await Promise.all([pathApi.getNodes(), loadProgress()])
    groupedNodes.value = nodesRes.data
  } catch { /* ignore */ }
  loading.value = false
})

async function loadProgress() {
  if (!userStore.isLoggedIn) return
  try {
    const res = await progressApi.getList()
    // 构建 { nodeId: status } 映射
    const list = res.data || []
    list.forEach(p => {
      if (p.progressType === 'PATH_NODE' && p.nodeId) {
        progressMap.value[p.nodeId] = p.status
      }
    })
  } catch { /* ignore */ }
}

function getNodeStatus(nodeId) {
  return progressMap.value[nodeId] || 0
}

async function toggleNode(node) {
  const currentStatus = getNodeStatus(node.id)
  const newStatus = currentStatus === 2 ? 0 : 2
  try {
    await progressApi.mark({ progressType: 'PATH_NODE', targetId: node.id, status: newStatus })
    progressMap.value[node.id] = newStatus
    ElMessage.success(newStatus === 2 ? '已标记完成' : '已取消标记')
  } catch { /* ignore */ }
}
</script>

<style scoped>
.path-page { max-width: 800px; margin: 0 auto; }
.page-title { font-size: 24px; font-weight: 700; color: #1a1a1a; margin: 0 0 8px; }
.page-desc { color: #999; margin: 0 0 32px; }
.phase-section { margin-bottom: 40px; }
.phase-title { font-size: 18px; font-weight: 600; color: #1a1a1a; margin: 0 0 20px; }
.phase-icon { margin-right: 6px; }
.node-card { margin-top: -8px; }
.node-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.node-header h3 { font-size: 15px; font-weight: 600; margin: 0; }
</style>
