<template>
  <div class="auth-page">
    <div class="auth-card">
      <div class="auth-header">
        <h2>用户登录</h2>
        <p>欢迎回到 CS 赛事系统</p>
      </div>
      <el-form :model="form" label-position="top">
        <el-form-item label="用户名">
          <el-input v-model="form.username" placeholder="请输入您的账号" />
        </el-form-item>
        <el-form-item label="密码">
          <el-input v-model="form.password" type="password" placeholder="请输入密码" show-password />
        </el-form-item>
        <el-button type="primary" @click="handleLogin" class="auth-btn">立即登录</el-button>
        <div class="auth-footer">
          还没有账号？ <router-link to="/register">立即注册</router-link>
        </div>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { reactive } from 'vue'
import { useRouter } from 'vue-router'
import { login } from '@/api/auth'
import { ElMessage } from 'element-plus'
import { setToken } from '@/utils/auth'

const router = useRouter()
const form = reactive({
  username: '',
  password: ''
})

function handleLogin() {
  login(form).then(res => {
    if (!res.token) {
      ElMessage.error('登录失败，未收到有效令牌')
      return
    }
    setToken(res.token)
    ElMessage.success('登录成功')
    router.replace('/')
  })
}
</script>

<style scoped>
.auth-page {
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 60px 0;
}

.auth-card {
  width: 450px;
  background-color: var(--bg-card);
  padding: 40px;
  border-radius: 8px;
  border: 1px solid #333;
  box-shadow: 0 20px 50px rgba(0,0,0,0.5);
}

.auth-header {
  text-align: center;
  margin-bottom: 40px;
}

.auth-header h2 {
  font-size: 28px;
  margin-bottom: 10px;
  letter-spacing: 2px;
}

.auth-header p {
  color: var(--text-dim);
}

.auth-btn {
  width: 100%;
  height: 45px;
  margin-top: 20px;
  font-size: 16px;
  letter-spacing: 4px;
}

.auth-footer {
  text-align: center;
  margin-top: 20px;
  font-size: 14px;
  color: var(--text-dim);
}
</style>
