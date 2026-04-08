<template>
  <div class="user-center">
    <div class="section-header">
      <h2 class="section-title">个人中心</h2>
      <div class="title-line"></div>
    </div>

    <div class="profile-layout">
      <div class="profile-sidebar">
        <div class="avatar-box">
          <img v-if="user.avatar" :src="getImgUrl(user.avatar)" class="avatar-img" />
          <el-icon v-else class="avatar-placeholder"><UserFilled /></el-icon>
        </div>
        <h3 class="username">{{ user.username }}</h3>
        <p class="role-tag">认证选手</p>
        <el-button type="primary" plain class="edit-btn" @click="handleEdit">编辑资料</el-button>
      </div>

      <div class="profile-main">
        <el-card class="info-card">
          <template #header>基本信息</template>
          <div class="info-grid">
            <div class="grid-item">
              <label>用户名</label>
              <div class="value">{{ user.username }}</div>
            </div>
            <div class="grid-item">
              <label>真实姓名</label>
              <div class="value">{{ user.realName || '-' }}</div>
            </div>
            <div class="grid-item">
              <label>Steam ID</label>
              <div class="value code-font">{{ user.steamId || '-' }}</div>
            </div>
            <div class="grid-item">
              <label>所属战队</label>
              <div class="value">
                <el-tag v-if="user.teamId" type="warning" effect="dark">{{ '战队 ID: ' + user.teamId }}</el-tag>
                <span v-else class="text-dim">暂未加入战队</span>
              </div>
            </div>
            <div class="grid-item">
              <label>邮箱</label>
              <div class="value">{{ user.email || '-' }}</div>
            </div>
             <div class="grid-item">
              <label>手机号</label>
              <div class="value">{{ user.phonenumber || '-' }}</div>
            </div>
          </div>
        </el-card>

        <el-card class="info-card" style="margin-top: 30px;">
          <template #header>近期战绩</template>
          <div v-if="matchHistory.length === 0" class="empty-status">
             <el-empty description="暂无近期比赛数据" :image-size="100" />
          </div>
          <div v-else class="match-history-list">
            <div v-for="match in matchHistory" :key="match.matchId" class="history-item">
              <div class="match-date">{{ formatDate(match.matchTime) }}</div>
              <div class="match-info">
                <span class="my-team">{{ getTeamName(user.teamId) }}</span>
                <span class="score">{{ match.scoreA }} : {{ match.scoreB }}</span>
                <span class="opponent">{{ user.teamId === match.teamAId ? getTeamName(match.teamBId) : getTeamName(match.teamAId) }}</span>
              </div>
              <div class="match-result">
                <el-tag :type="getResultClass(match) === 'win' ? 'success' : 'danger'" effect="dark">
                  {{ getResultText(match) }}
                </el-tag>
              </div>
            </div>
          </div>
        </el-card>
      </div>
    </div>

    <!-- Edit Profile Dialog -->
    <el-dialog v-model="dialogVisible" title="编辑资料" width="500px" append-to-body>
      <el-form :model="form" label-width="80px">
        <el-form-item label="头像">
          <el-upload
            class="avatar-uploader"
            action="/dev-api/common/upload"
            :show-file-list="false"
            :on-success="handleAvatarSuccess"
            :before-upload="beforeAvatarUpload"
            name="file"
            :headers="uploadHeaders"
          >
            <img v-if="form.avatar" :src="getImgUrl(form.avatar)" class="avatar" />
            <el-icon v-else class="avatar-uploader-icon"><Plus /></el-icon>
          </el-upload>
        </el-form-item>
        <el-form-item label="真实姓名">
          <el-input v-model="form.realName" placeholder="请输入真实姓名" />
        </el-form-item>
        <el-form-item label="Steam ID">
          <el-input v-model="form.steamId" placeholder="请输入 Steam ID" />
        </el-form-item>
        <el-form-item label="邮箱">
          <el-input v-model="form.email" placeholder="请输入邮箱" />
        </el-form-item>
        <el-form-item label="手机号">
          <el-input v-model="form.phonenumber" placeholder="请输入手机号" />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="dialogVisible = false">取消</el-button>
          <el-button type="primary" @click="submitForm">确定</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, onMounted, reactive, computed } from 'vue'
import { getUserProfile, updateUserProfile } from '@/api/auth'
import { getMyMatches } from '@/api/match'
import { getTeamList } from '@/api/tournament'
import { ElMessage } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import { getToken } from '@/utils/auth'

const user = ref({})
const dialogVisible = ref(false)
const matchHistory = ref([])
const teams = ref({})
const form = reactive({
  avatar: '',
  realName: '',
  steamId: '',
  email: '',
  phonenumber: ''
})

const uploadHeaders = computed(() => {
  return { Authorization: 'Bearer ' + getToken() }
})

onMounted(() => {
  getList()
})

async function getList() {
  const res = await getUserProfile()
  user.value = res.data
  
  if (user.value.teamId) {
    getMatchHistory(user.value.teamId)
  }
}

async function getMatchHistory(teamId) {
  // 1. Get Teams for mapping
  const teamRes = await getTeamList()
  if (teamRes.rows) {
    teamRes.rows.forEach(t => {
      teams.value[t.teamId] = t.teamName
    })
  }

  // 2. Get Matches
  const matchRes = await getMyMatches({ teamId })
  if (matchRes.rows) {
    // Filter for finished matches and sort by date descending
    matchHistory.value = matchRes.rows
      .filter(m => m.status === '2')
      .sort((a, b) => new Date(b.matchTime) - new Date(a.matchTime))
      .slice(0, 5) // Show top 5 recent
  }
}

function getTeamName(id) {
  return teams.value[id] || 'Team ' + id
}

function formatDate(str) {
  if (!str) return ''
  const date = new Date(str)
  return `${date.getMonth() + 1}-${date.getDate()}`
}

function getResultClass(match) {
  if (!match.winnerId) return 'draw'
  return match.winnerId === user.value.teamId ? 'win' : 'loss'
}

function getResultText(match) {
  if (!match.winnerId) return '平局'
  return match.winnerId === user.value.teamId ? '胜利' : '失败'
}

function getImgUrl(url) {
  if (!url) return ''
  if (url.startsWith('http')) return url
  return '/dev-api' + url
}

function handleEdit() {
  form.avatar = user.value.avatar
  form.realName = user.value.realName
  form.steamId = user.value.steamId
  form.email = user.value.email
  form.phonenumber = user.value.phonenumber
  dialogVisible.value = true
}

function handleAvatarSuccess(res) {
  if (res.code === 200) {
    form.avatar = res.fileName
  } else {
    ElMessage.error(res.msg || '上传失败')
  }
}

function beforeAvatarUpload(file) {
  const isJPG = file.type === 'image/jpeg' || file.type === 'image/png'
  const isLt2M = file.size / 1024 / 1024 < 2

  if (!isJPG) {
    ElMessage.error('上传头像图片只能是 JPG/PNG 格式!')
  }
  if (!isLt2M) {
    ElMessage.error('上传头像图片大小不能超过 2MB!')
  }
  return isJPG && isLt2M
}

function submitForm() {
  updateUserProfile(form).then(res => {
    ElMessage.success('修改成功')
    dialogVisible.value = false
    getList()
  })
}
</script>

<style scoped>
.user-center {
  padding: 20px 0;
}

.section-header {
  margin-bottom: 40px;
}

.section-title {
  font-size: 28px;
  color: #fff;
}

.title-line {
  width: 60px;
  height: 4px;
  background-color: var(--accent-color);
  margin-top: 10px;
}

.profile-layout {
  display: flex;
  gap: 30px;
}

.profile-sidebar {
  width: 250px;
  background-color: var(--bg-card);
  border-radius: 8px;
  padding: 30px;
  text-align: center;
  border: 1px solid #333;
  height: fit-content;
}

.avatar-box {
  width: 120px;
  height: 120px;
  background-color: #252a30;
  border-radius: 50%;
  margin: 0 auto 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  border: 2px solid var(--accent-color);
  overflow: hidden;
}

.avatar-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.avatar-placeholder {
  font-size: 60px;
  color: #444;
}

.username {
  font-size: 22px;
  margin-bottom: 10px;
}

.role-tag {
  color: var(--accent-color);
  font-size: 14px;
  font-weight: bold;
  background-color: rgba(255, 157, 0, 0.1);
  display: inline-block;
  padding: 4px 12px;
  border-radius: 20px;
  margin-bottom: 20px;
}

.edit-btn {
  width: 100%;
}

.profile-main {
  flex-grow: 1;
}

.info-card {
  border-radius: 8px;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 20px;
}

.grid-item label {
  display: block;
  font-size: 13px;
  color: var(--text-dim);
  margin-bottom: 8px;
  text-transform: uppercase;
}

.grid-item .value {
  font-size: 16px;
  color: #fff;
  font-weight: 600;
}

.code-font {
  font-family: 'Courier New', Courier, monospace;
}

.empty-status {
  padding: 20px 0;
}

/* Avatar Uploader Styles */
.avatar-uploader .el-upload {
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}
.avatar-uploader .el-upload:hover {
  border-color: var(--accent-color);
}
.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 120px;
  height: 120px;
  text-align: center;
  line-height: 120px;
  border: 1px dashed #555;
  border-radius: 50%;
}
.avatar {
  width: 120px;
  height: 120px;
  display: block;
  border-radius: 50%;
}

.match-history-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.history-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 15px;
  background-color: #252a30;
  border-radius: 6px;
  border: 1px solid #333;
}

.match-date {
  color: #777;
  font-size: 14px;
  width: 60px;
}

.match-info {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 20px;
  font-size: 16px;
  font-weight: bold;
}

.my-team {
  color: var(--accent-color);
}

.score {
  font-family: 'Impact', sans-serif;
  font-size: 20px;
  color: #fff;
  letter-spacing: 2px;
}

.opponent {
  color: #bbb;
}

.match-result {
  width: 60px;
  text-align: right;
}
</style>
