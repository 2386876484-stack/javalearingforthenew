<p align="center">
  <h1 align="center">⚡ JavaSprint</h1>
  <p align="center"><strong>面向应届生 & 初级开发者的 Java 后端学习平台</strong></p>
  <p align="center">
    <img src="https://img.shields.io/badge/Java-17-orange?logo=openjdk" alt="Java 17">
    <img src="https://img.shields.io/badge/Spring%20Boot-3.2-brightgreen?logo=springboot" alt="Spring Boot 3.2">
    <img src="https://img.shields.io/badge/Vue-3.4-4FC08D?logo=vuedotjs" alt="Vue 3">
    <img src="https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql" alt="MySQL 8.0">
    <img src="https://img.shields.io/badge/Redis-7-DC382D?logo=redis" alt="Redis 7">
    <img src="https://img.shields.io/badge/Docker-✓-2496ED?logo=docker" alt="Docker">
    <img src="https://img.shields.io/badge/license-MIT-blue" alt="License MIT">
  </p>
</p>

---

## 📖 项目简介

JavaSprint 是一个**专为应届生和 1-3 年 Java 开发者**设计的学习平台。不是简单的教程集合，而是**按照学习路径系统编排**的进阶路线，从 Java 基础 → Spring Boot → 微服务 → 容器化 → 性能调优，每个阶段都有对应的文章、练习题和面试题。

**特色**：每篇文章都注重 **"编程思维"** 的培养，不是罗列知识点，而是告诉你"为什么这样设计"和"遇到问题怎么思考"。

## ✨ 核心功能

| 功能 | 说明 |
|------|------|
| 🔐 用户认证 | JWT + Spring Security 无状态登录注册 |
| 📚 学习路径 | 5 阶段 16 节点进阶路线，时间线展示，支持标记完成 |
| 📝 课程文章 | 25 篇原创文章，Markdown 渲染 + GitHub Dark 代码高亮 |
| 🏗 项目实战 | 3 个企业级项目（学生管理 / 博客系统 / 商城系统） |
| 🎯 面试宝典 | 20 道高频面试题，按标签筛选，展开查看详细解析 |
| ✏️ 练习题库 | 8 道分层练习题（入门→初级→初级+），含参考答案 |
| 📊 进度追踪 | 个人中心仪表盘，百分比展示三类学习进度 |
| 🔍 全局搜索 | 搜索文章 + 面试题 |
| 📱 响应式 | PC 为主，移动端可用 |
| 🤖 AI 编程指南 | Claude Code 全流程实战教学 |

## 🛠 技术栈

### 后端
- **Java 17** + **Spring Boot 3.2**
- **Spring Security** + **JWT** (无状态认证)
- **MyBatis-Plus 3.5** (ORM + 分页)
- **MySQL 8.0** (主数据库)
- **Redis 7** (缓存)
- **Knife4j** (API 文档)

### 前端
- **Vue 3** (Composition API + `<script setup>`)
- **Vite** (构建工具)
- **Vue Router 4** (路由)
- **Pinia** (状态管理)
- **Element Plus** (UI 组件库)
- **Axios** (HTTP 请求)
- **marked** + **highlight.js** (Markdown 渲染 + 代码高亮)

### 部署
- **Docker** + **Docker Compose** (一键启动)
- **Nginx** (前端静态服务 + API 代理)

## 🚀 快速开始

### 方式一：Docker Compose（推荐，一键启动）

```bash
# 1. 克隆项目
git clone https://github.com/your-username/javasprint.git
cd javasprint

# 2. 一键启动（MySQL + Redis + 后端 + 前端）
docker-compose up -d

# 3. 访问
# 前端: http://localhost
# API 文档: http://localhost:8080/doc.html

# 4. 导入种子数据
docker exec -i javasprint-mysql mysql -uroot -proot javasprint < db/seed_content.sql
docker exec -i javasprint-mysql mysql -uroot -proot javasprint < db/exercises.sql
docker exec -i javasprint-mysql mysql -uroot -proot javasprint < db/claude_guide.sql
```

### 方式二：手动启动（开发模式）

**前置条件**: JDK 17+, Maven 3.9+, Node 20+, MySQL 8.0+, Redis 7+

```bash
# 1. 初始化数据库
mysql -u root -p < db/init.sql
mysql -u root -p javasprint < db/seed_content.sql
mysql -u root -p javasprint < db/exercises.sql
mysql -u root -p javasprint < db/claude_guide.sql

# 2. 启动后端
cd javasprint-backend
# 修改 src/main/resources/application.yml 中的数据库密码
mvn spring-boot:run
# 后端运行在 http://localhost:8080
# API 文档: http://localhost:8080/doc.html

# 3. 启动前端（新终端）
cd javasprint-frontend
npm install
npm run dev
# 前端运行在 http://localhost:5173
```

## 📁 项目结构

```
javasprint/
├── README.md
├── LICENSE
├── .gitignore
├── docker-compose.yml              # 一键部署编排
├── db/                             # 数据库脚本
│   ├── init.sql                    # DDL 建表 + 分类/路径/标签初始数据
│   ├── seed_content.sql            # 文章 + 项目 + 面试题种子数据
│   ├── exercises.sql               # 练习题数据
│   └── claude_guide.sql            # AI 编程指南
├── javasprint-backend/             # Spring Boot 后端
│   ├── pom.xml
│   ├── Dockerfile
│   └── src/main/java/com/javasprint/
│       ├── JavasprintApplication.java
│       ├── common/                 # Result, 异常处理
│       ├── config/                 # Security, JWT, CORS, MyBatisPlus
│       ├── controller/             # 10 个 Controller
│       ├── dto/                    # 数据传输对象
│       ├── entity/                 # 10 张表实体
│       ├── mapper/                 # MyBatis-Plus Mapper
│       ├── service/                # 业务逻辑
│       └── util/                   # JWT 工具类
└── javasprint-frontend/            # Vue 3 前端
    ├── package.json
    ├── vite.config.js
    ├── Dockerfile
    ├── nginx.conf
    └── src/
        ├── api/                    # 11 个 API 模块
        ├── components/             # 导航栏、页脚、文章卡片
        ├── layouts/                # 主布局
        ├── router/                 # 路由配置
        ├── stores/                 # Pinia 状态管理
        ├── styles/                 # 全局样式
        └── views/                  # 12 个页面组件
```

## 🗄 数据库设计

| 表名 | 说明 | 关键字段 |
|------|------|----------|
| `user` | 用户表 | username(UK), password(BCrypt), role |
| `category` | 文章分类 | parent_id(两级分类) |
| `article` | 文章/课程 | content(Markdown), category_id(FK) |
| `article_favorite` | 文章收藏 | user_id + article_id(联合唯一) |
| `project` | 项目实战 | description/tech_solution/core_code/resume_tips |
| `interview_question` | 面试题 | answer(Markdown), difficulty |
| `interview_tag` | 面试标签 | name(UK) |
| `question_tag_relation` | 题-标签关联 | question_id + tag_id(联合唯一) |
| `learning_path_node` | 学习路径节点 | phase(1-5), sort_order |
| `learning_progress` | 学习进度 | progress_type(ARTICLE/PROJECT/PATH_NODE) |

## 📡 API 接口一览

```
# 认证
POST   /api/auth/register           # 注册
POST   /api/auth/login               # 登录
GET    /api/user/me                  # 当前用户信息

# 分类
GET    /api/categories               # 分类树

# 文章
GET    /api/articles                 # 分页查询(?page=1&size=10&categoryId=1&keyword=)
GET    /api/articles/{id}            # 文章详情(浏览量+1)

# 项目
GET    /api/projects                 # 项目列表
GET    /api/projects/{id}            # 项目详情

# 面试
GET    /api/interview/tags           # 标签列表
GET    /api/interview/questions      # 分页查询(?tagId=&keyword=)
GET    /api/interview/questions/{id} # 详情(浏览量+1)

# 学习路径
GET    /api/path/nodes               # 路径节点(按阶段分组)

# 进度
POST   /api/progress                 # 标记进度(登录后)
GET    /api/progress/stats           # 进度统计
GET    /api/progress/list            # 进度列表

# 收藏
POST   /api/favorites/{articleId}    # 收藏
DELETE /api/favorites/{articleId}    # 取消收藏
GET    /api/favorites                # 我的收藏
GET    /api/favorites/check/{id}     # 是否已收藏

# 搜索
GET    /api/search?keyword=          # 全局搜索
```

## 🎨 页面展示

| 页面 | 路由 | 说明 |
|------|------|------|
| 首页 | `/` | Hero + 推荐文章 + 路线图预览 |
| 课程文章 | `/articles` | 分类侧栏 + 搜索 + 分页 |
| 文章详情 | `/articles/:id` | Markdown渲染 + 收藏 + 标记完成 |
| 学习路径 | `/path` | 5阶段时间线，登录可标记进度 |
| 项目实战 | `/projects` | 3个项目卡片 |
| 项目详情 | `/projects/:id` | 4个Tab切换 |
| 面试宝典 | `/interview` | 标签筛选 + 展开解析 |
| 个人中心 | `/profile` | 进度仪表盘 + 收藏列表 |
| 搜索 | `/search?keyword=` | 文章+面试题结果 |
| 登录/注册 | `/login` `/register` | 表单校验 |

## 🧪 学习路径

```
阶段1 Java基础       阶段2 Spring Boot     阶段3 微服务
  ├ 面向对象            ├ SpringBoot核心      ├ 微服务入门
  ├ 集合框架            ├ Spring Security     ├ REST API设计
  ├ 并发编程            └ MyBatis-Plus        └ 分布式事务
  └ JVM入门

阶段4 容器化         阶段5 性能调优
  ├ Docker入门          ├ 性能诊断
  ├ K8s初识             ├ MySQL调优
  └ CI/CD               └ 缓存架构
```

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

- 🐛 报告 Bug: 附带复现步骤和截图
- 💡 功能建议: 描述使用场景和预期效果
- 📝 内容贡献: 文章/面试题/练习题，格式参考现有数据
- 🔧 代码贡献: Fork → Feature Branch → PR

## 📄 License

MIT License © 2024 JavaSprint

---

<p align="center">
  <strong>如有帮助，请给个 ⭐ Star 支持一下！</strong>
</p>
