<template>
  <div class="auth-page">
    <div class="auth-card">
      <div class="auth-header">
        <h2>新玩家注册</h2>
        <p>创建您的 CS 赛事身份</p>
      </div>
      <el-form :model="form" label-position="top">
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="用户名">
              <el-input v-model="form.username" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="登录密码">
              <el-input v-model="form.password" type="password" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="真实姓名">
              <el-input v-model="form.realName" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="Steam ID">
              <el-input v-model="form.steamId" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-button type="primary" @click="handleRegister" class="auth-btn">立即创建账号</el-button>
        <div class="auth-footer">
          已经有账号？ <router-link to="/login">返回登录</router-link>
        </div>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { reactive } from 'vue'
import { useRouter } from 'vue-router'
import { register } from '@/api/auth'
import { ElMessage } from 'element-plus'

const router = useRouter()
const form = reactive({
  username: '',
  password: '',
  realName: '',
  steamId: ''
})

function handleRegister() {
  register(form).then(res => {
    ElMessage.success('注册成功')
    router.push('/login')
  })
}
</script>

<style scoped>
.auth-page {
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 40px 0;
}

.auth-card {
  width: 550px;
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
  letter-spacing: 2px;
}

.auth-footer {
  text-align: center;
  margin-top: 20px;
  font-size: 14px;
  color: var(--text-dim);
}
</style>
