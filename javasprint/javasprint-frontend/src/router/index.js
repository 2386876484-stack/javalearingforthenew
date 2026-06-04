import { createRouter, createWebHistory } from 'vue-router'

// 懒加载页面组件
const MainLayout = () => import('@/layouts/MainLayout.vue')
const HomePage = () => import('@/views/HomePage.vue')
const LoginPage = () => import('@/views/LoginPage.vue')
const RegisterPage = () => import('@/views/RegisterPage.vue')
const ArticleListPage = () => import('@/views/ArticleListPage.vue')
const ArticleDetailPage = () => import('@/views/ArticleDetailPage.vue')
const LearningPathPage = () => import('@/views/LearningPathPage.vue')
const ProjectListPage = () => import('@/views/ProjectListPage.vue')
const ProjectDetailPage = () => import('@/views/ProjectDetailPage.vue')
const InterviewListPage = () => import('@/views/InterviewListPage.vue')
const ProfilePage = () => import('@/views/ProfilePage.vue')
const SearchResultPage = () => import('@/views/SearchResultPage.vue')

const routes = [
  {
    path: '/',
    component: MainLayout,
    children: [
      { path: '', name: 'Home', component: HomePage, meta: { title: '首页' } },
      { path: 'articles', name: 'ArticleList', component: ArticleListPage, meta: { title: '课程文章' } },
      { path: 'articles/:id', name: 'ArticleDetail', component: ArticleDetailPage, meta: { title: '文章详情' } },
      { path: 'path', name: 'LearningPath', component: LearningPathPage, meta: { title: '学习路径' } },
      { path: 'projects', name: 'ProjectList', component: ProjectListPage, meta: { title: '项目实战' } },
      { path: 'projects/:id', name: 'ProjectDetail', component: ProjectDetailPage, meta: { title: '项目详情' } },
      { path: 'interview', name: 'InterviewList', component: InterviewListPage, meta: { title: '面试宝典' } },
      { path: 'profile', name: 'Profile', component: ProfilePage, meta: { title: '个人中心' } },
      { path: 'search', name: 'Search', component: SearchResultPage, meta: { title: '搜索' } }
    ]
  },
  {
    path: '/login', name: 'Login', component: LoginPage, meta: { title: '登录' }
  },
  {
    path: '/register', name: 'Register', component: RegisterPage, meta: { title: '注册' }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior() { return { top: 0 } }
})

router.beforeEach((to) => {
  document.title = to.meta.title ? `${to.meta.title} - JavaSprint` : 'JavaSprint'
})

export default router
