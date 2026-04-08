<template>
  <el-container class="main-container">
    <el-header class="nav-header">
      <div class="logo">
        <el-icon class="logo-icon"><Trophy /></el-icon>
        <span>CS 赛事管理系统</span>
      </div>
      <el-menu
        mode="horizontal"
        class="main-menu"
        :router="true"
        :ellipsis="false"
        :default-active="activeIndex"
        :key="activeIndex"
        active-text-color="#ff9d00"
      >
        <el-menu-item index="/">首页</el-menu-item>
        <el-menu-item index="/user">个人中心</el-menu-item>
        <el-menu-item index="/team">战队中心</el-menu-item>
        <el-menu-item index="/my-matches" v-if="isLogin">我的比赛</el-menu-item>
        <div class="flex-grow" />
        <el-menu-item index="/login" v-if="!isLogin">登录</el-menu-item>
        <el-menu-item index="/register" v-if="!isLogin">注册</el-menu-item>
        <el-sub-menu index="user-menu" v-if="isLogin">
          <template #title>我的账号</template>
          <el-menu-item @click="handleLogout">退出登录</el-menu-item>
        </el-sub-menu>
      </el-menu>
    </el-header>
    <el-main class="content-main">
      <div class="page-wrapper">
        <router-view />
      </div>
    </el-main>
    <el-footer class="main-footer">
      <p>&copy; 2026 CS Tournament System. All Rights Reserved.</p>
    </el-footer>
  </el-container>
</template>

<script setup>
import { ref, onMounted, watch, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { hasToken, removeToken } from '@/utils/auth'

const router = useRouter()
const route = useRoute()
const isLogin = ref(false)

const activeIndex = computed(() => route.path)

const checkToken = () => {
  isLogin.value = hasToken()
}

onMounted(() => {
  checkToken()
})

// Watch route changes to update login status
watch(() => route.path, () => {
  checkToken()
})

function handleLogout() {
  removeToken()
  isLogin.value = false
  router.push('/login')
}
</script>

<style>
:root {
  --bg-dark: #0f1214;
  --bg-card: #1a1d21;
  --accent-color: #ff9d00;
  --text-main: #e0e0e0;
  --text-dim: #999;
}

body {
  margin: 0;
  background-color: var(--bg-dark);
  color: var(--text-main);
  font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
}

.main-container {
  min-height: 100vh;
}

.nav-header {
  background-color: #000;
  border-bottom: 2px solid var(--accent-color);
  display: flex;
  align-items: center;
  padding: 0 50px;
  height: 70px !important;
  position: sticky;
  top: 0;
  z-index: 1000;
}

.logo {
  display: flex;
  align-items: center;
  font-size: 22px;
  font-weight: 800;
  color: var(--accent-color);
  margin-right: 40px;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.logo-icon {
  margin-right: 10px;
  font-size: 28px;
}

.main-menu {
  flex-grow: 1;
  background-color: transparent !important;
  border-bottom: none !important;
}

.main-menu .el-menu-item {
  color: #fff !important;
  font-weight: 600;
  font-size: 16px;
  text-transform: uppercase;
}

.main-menu .el-menu-item:hover,
.main-menu .el-menu-item.is-active {
  background-color: rgba(255, 157, 0, 0.1) !important;
}

.flex-grow {
  flex-grow: 1;
}

.content-main {
  padding: 40px 0;
  background: radial-gradient(circle at top, #1c2229 0%, #0f1214 100%);
}

.page-wrapper {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.main-footer {
  background-color: #000;
  color: var(--text-dim);
  text-align: center;
  padding: 20px;
  border-top: 1px solid #222;
}

/* Element Plus Overrides */
.el-card {
  background-color: var(--bg-card) !important;
  border: 1px solid #333 !important;
  color: var(--text-main) !important;
}

.el-card__header {
  border-bottom: 1px solid #333 !important;
  font-weight: bold;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.el-button--primary {
  background-color: var(--accent-color) !important;
  border-color: var(--accent-color) !important;
  font-weight: bold !important;
  color: #000 !important;
}

.el-button--primary:hover {
  filter: brightness(1.2);
}
</style>
