<template>
  <div class="article-card" @click="$emit('click')">
    <div class="card-body">
      <h3 class="card-title">{{ article.title }}</h3>
      <p class="card-summary">{{ article.summary || '暂无摘要' }}</p>
      <div class="card-meta">
        <el-tag size="small" type="primary" effect="plain">{{ article.categoryName }}</el-tag>
        <span class="meta-item">
          <el-icon><User /></el-icon> {{ article.authorName }}
        </span>
        <span class="meta-item">
          <el-icon><View /></el-icon> {{ article.viewCount }}
        </span>
        <span class="meta-item">
          <el-icon><Clock /></el-icon> {{ formatDate(article.createdAt) }}
        </span>
      </div>
    </div>
    <div class="card-arrow">
      <el-icon><ArrowRight /></el-icon>
    </div>
  </div>
</template>

<script setup>
defineProps({
  article: { type: Object, required: true }
})
defineEmits(['click'])

function formatDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('zh-CN')
}
</script>

<style scoped>
.article-card {
  display: flex;
  align-items: center;
  padding: 20px 24px;
  margin-bottom: 12px;
  background: #fff;
  border: 1px solid #f0f0f0;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.2s;
}
.article-card:hover {
  border-color: #1890ff;
  box-shadow: 0 2px 12px rgba(24, 144, 255, 0.1);
}
.card-body { flex: 1; min-width: 0; }
.card-title {
  font-size: 16px;
  font-weight: 600;
  color: #1a1a1a;
  margin: 0 0 8px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}
.card-summary {
  font-size: 13px;
  color: #888;
  margin: 0 0 12px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
.card-meta {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-wrap: wrap;
}
.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #aaa;
}
.card-arrow {
  color: #ccc;
  flex-shrink: 0;
  margin-left: 16px;
}
</style>
