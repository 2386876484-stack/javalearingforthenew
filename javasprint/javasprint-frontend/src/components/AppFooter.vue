<template>
  <footer class="app-footer">
    <div class="footer-inner">
      <div class="footer-left">
        <p class="footer-brand">JavaSprint &copy; {{ year }} 职场人 Java 后端开发学习平台</p>
        <p class="footer-desc">系统提升企业级实战能力，助你跳槽晋升</p>
      </div>
      <div class="footer-right">
        <span>友情链接：</span>
        <a href="https://spring.io" target="_blank">Spring</a>
        <a href="https://vuejs.org" target="_blank">Vue</a>
        <a href="https://element-plus.org" target="_blank">Element Plus</a>
      </div>
    </div>
  </footer>
</template>

<script setup>
const year = new Date().getFullYear()
</script>

<style scoped>
.app-footer {
  background: #001529;
  color: rgba(255, 255, 255, 0.65);
  padding: 24px 0;
  margin-top: 48px;
}
.footer-inner {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 16px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 16px;
}
.footer-brand {
  color: #fff;
  font-weight: 600;
  margin: 0 0 4px 0;
}
.footer-desc {
  margin: 0;
  font-size: 13px;
}
.footer-right {
  display: flex;
  gap: 16px;
  align-items: center;
  font-size: 13px;
}
.footer-right a {
  color: rgba(255, 255, 255, 0.65);
  text-decoration: none;
}
.footer-right a:hover {
  color: #1890ff;
}
</style>
