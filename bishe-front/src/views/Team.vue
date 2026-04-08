<template>
  <div class="team-center">
    <div class="section-header">
      <h2 class="section-title">战队中心</h2>
      <div class="title-line"></div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="loading-container">
      <el-skeleton :rows="5" animated />
    </div>

    <!-- User HAS Team: Show Team Dashboard -->
    <div v-else-if="hasTeam" class="team-detail-container">
      <el-row :gutter="30">
        <el-col :span="8">
          <el-card class="team-sidebar-card">
            <div class="team-logo-box">
               <img v-if="team.logoUrl" :src="getImgUrl(team.logoUrl)" class="team-logo" />
               <el-icon v-else><Picture /></el-icon>
            </div>
            <h3 class="team-name">
              {{ team.teamName }}
              <el-button v-if="user.isCaptain === '1'" type="primary" link :icon="Edit" @click="openEditDialog" style="margin-left: 5px;" />
            </h3>
            <div class="team-meta">
              <div class="meta-item">
                <label>邀请码</label>
                <span class="value">{{ team.inviteCode }}</span>
              </div>
              <div class="meta-item">
                <label>队长 ID</label>
                <span class="value">{{ team.captainId }}</span>
              </div>
               <div class="meta-item">
                <label>人数</label>
                <span class="value">{{ teamMembers.length }} / {{ team.maxPlayers || 5 }}</span>
              </div>
            </div>
            <div class="team-actions" style="margin-top: 20px;">
               <el-button v-if="user.isCaptain !== '1'" type="danger" plain style="width: 100%" @click="handleLeave">退出战队</el-button>
            </div>
          </el-card>
        </el-col>
        <el-col :span="16">
          <el-card class="team-main-card">
            <template #header>战队成员</template>
            <el-table :data="teamMembers" style="width: 100%" class="dark-table">
               <el-table-column prop="username" label="成员" />
               <el-table-column prop="realName" label="真实姓名" />
               <el-table-column prop="steamId" label="Steam ID" />
               <el-table-column prop="isCaptain" label="职位">
                  <template #default="scope">
                     <el-tag :type="scope.row.isCaptain === '1' ? 'warning' : 'info'">{{ scope.row.isCaptain === '1' ? '队长' : '队员' }}</el-tag>
                  </template>
               </el-table-column>
               <el-table-column label="操作" width="180" v-if="user.isCaptain === '1'">
                  <template #default="scope">
                     <div v-if="scope.row.userId !== user.userId">
                        <el-button type="danger" link size="small" @click="handleKick(scope.row)">踢出</el-button>
                        <el-button type="warning" link size="small" @click="handleTransfer(scope.row)">转让队长</el-button>
                     </div>
                  </template>
               </el-table-column>
            </el-table>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- User NO Team: Split View (Create | Browse) -->
    <div v-else class="no-team-container">
      <el-row :gutter="40">
        <!-- LEFT: Create Team -->
        <el-col :span="10">
          <el-card class="action-card create-card">
            <div class="card-header">
              <el-icon class="card-icon"><Trophy /></el-icon>
              <h3>创建战队</h3>
              <p>组建你的精英小队，向冠军发起冲击</p>
            </div>
            <el-form :model="form" label-position="top" class="create-form dark-form">
              <el-form-item label="战队Logo">
                 <el-upload
                    class="avatar-uploader"
                    :action="uploadUrl"
                    :headers="headers"
                    :show-file-list="false"
                    :on-success="handleCreateUploadSuccess"
                  >
                    <img v-if="form.logoUrl" :src="getImgUrl(form.logoUrl)" class="avatar" />
                    <el-icon v-else class="avatar-uploader-icon"><Plus /></el-icon>
                  </el-upload>
              </el-form-item>
              <el-form-item label="战队名称">
                <el-input v-model="form.teamName" placeholder="请输入战队名称" size="large" />
              </el-form-item>
              <el-form-item label="战队简介">
                <el-input v-model="form.description" type="textarea" :rows="3" placeholder="介绍一下你的战队..." />
              </el-form-item>
              <el-form-item label="最大人数">
                 <el-input-number v-model="form.maxPlayers" :min="1" :max="20" />
              </el-form-item>
              <el-button type="primary" size="large" class="full-width-btn theme-btn" @click="handleCreate">
                立即创建
              </el-button>
            </el-form>
          </el-card>
        </el-col>

        <!-- RIGHT: Browse Teams -->
        <el-col :span="14">
          <div class="browse-section">
            <div class="browse-header">
              <h3>寻找战队</h3>
              <div class="search-box">
                <el-input v-model="queryParams.teamName" placeholder="搜索战队..." prefix-icon="Search" @keyup.enter="handleSearch" clearable @clear="handleSearch" />
              </div>
            </div>
            
            <div class="team-list">
              <el-empty v-if="teamList.length === 0" description="暂无战队" />
              <div v-for="item in teamList" :key="item.teamId" class="team-list-item">
                <div class="item-left">
                  <div class="mini-logo">
                    <img v-if="item.logoUrl" :src="getImgUrl(item.logoUrl)" />
                    <el-icon v-else><UserFilled /></el-icon>
                  </div>
                  <div class="item-info">
                    <div class="item-name">{{ item.teamName }}</div>
                    <div class="item-desc">{{ item.description || '暂无简介' }}</div>
                  </div>
                </div>
                <div class="item-right">
                   <div class="member-count">
                      <el-icon><User /></el-icon> {{ item.memberCount || 0 }} / {{ item.maxPlayers || 5 }}
                   </div>
                   <el-button type="primary" size="small" class="theme-btn" @click="handleJoin(item)">加入</el-button>
                </div>
              </div>
            </div>
             <div class="pagination-box">
               <el-pagination
                  background
                  layout="prev, pager, next"
                  :total="total"
                  :page-size="queryParams.pageSize"
                  @current-change="handlePageChange"
               />
             </div>
          </div>
        </el-col>
      </el-row>
    </div>

    <!-- Edit Dialog -->
    <el-dialog v-model="editDialogVisible" title="编辑战队信息" width="500px" custom-class="dark-dialog">
        <el-form :model="editForm" label-width="80px" class="dark-form">
            <el-form-item label="战队Logo">
                 <el-upload
                    class="avatar-uploader"
                    :action="uploadUrl"
                    :headers="headers"
                    :show-file-list="false"
                    :on-success="handleEditUploadSuccess"
                  >
                    <img v-if="editForm.logoUrl" :src="getImgUrl(editForm.logoUrl)" class="avatar" />
                    <el-icon v-else class="avatar-uploader-icon"><Plus /></el-icon>
                  </el-upload>
            </el-form-item>
            <el-form-item label="战队名称">
                <el-input v-model="editForm.teamName" />
            </el-form-item>
            <el-form-item label="简介">
                <el-input v-model="editForm.description" type="textarea" />
            </el-form-item>
            <el-form-item label="最大人数">
                <el-input-number v-model="editForm.maxPlayers" :min="1" :max="20" />
            </el-form-item>
        </el-form>
        <template #footer>
            <span class="dialog-footer">
                <el-button @click="editDialogVisible = false">取消</el-button>
                <el-button type="primary" class="theme-btn" @click="handleUpdate">保存</el-button>
            </span>
        </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { addTeam, getTeam, getTeamList, updateTeam, getTeamMembers, leaveTeam, kickMember, transferCaptain, joinTeam } from '@/api/tournament'
import { getUserProfile } from '@/api/auth'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Search, UserFilled, User, Trophy, Picture, Edit, Plus } from '@element-plus/icons-vue'
import { getToken } from '@/utils/auth'

const loading = ref(true)
const hasTeam = ref(false)
const user = ref({})
const team = ref({})
const teamMembers = ref([])
const teamList = ref([])
const total = ref(0)
const editDialogVisible = ref(false)

const uploadUrl = '/dev-api/common/upload'
const headers = { Authorization: 'Bearer ' + getToken() }

const form = reactive({
  teamName: '',
  description: '',
  maxPlayers: 5,
  logoUrl: ''
})

const editForm = reactive({
    teamId: null,
    teamName: '',
    description: '',
    maxPlayers: 5,
    logoUrl: ''
})

const queryParams = reactive({
  pageNum: 1,
  pageSize: 10,
  teamName: ''
})

onMounted(() => {
  initData()
})

function initData() {
  loading.value = true
  getUserProfile().then(res => {
    user.value = res.data || {}
    if (user.value.teamId) {
      hasTeam.value = true
      fetchMyTeam(user.value.teamId)
    } else {
      switchToNoTeamMode()
    }
  }).catch(() => {
    loading.value = false
  })
}

function fetchMyTeam(teamId) {
  Promise.all([getTeam(teamId), getTeamMembers(teamId)]).then(([teamRes, memberRes]) => {
    if (!teamRes.data || !teamRes.data.teamId) {
      switchToNoTeamMode()
      return
    }
    team.value = teamRes.data
    teamMembers.value = memberRes.rows || []
    loading.value = false
  }).catch(() => {
    switchToNoTeamMode()
  })
}

function fetchTeamList() {
  return getTeamList(queryParams).then(res => {
    teamList.value = res.rows
    total.value = res.total
  }).catch(() => {
    teamList.value = []
    total.value = 0
  })
}

function switchToNoTeamMode() {
  hasTeam.value = false
  team.value = {}
  teamMembers.value = []
  fetchTeamList().finally(() => {
    loading.value = false
  })
}

function handleSearch() {
  queryParams.pageNum = 1
  fetchTeamList()
}

function handlePageChange(val) {
  queryParams.pageNum = val
  fetchTeamList()
}

function handleCreate() {
  if(!form.teamName) {
    ElMessage.warning('请输入战队名称')
    return
  }
  
  const data = {
    teamName: form.teamName,
    description: form.description,
    maxPlayers: form.maxPlayers,
    logoUrl: form.logoUrl
  }
  
  addTeam(data).then(res => {
    ElMessage.success('战队创建成功')
    initData() // Refresh state
  })
}

function openEditDialog() {
    editForm.teamId = team.value.teamId
    editForm.teamName = team.value.teamName
    editForm.description = team.value.description
    editForm.maxPlayers = team.value.maxPlayers || 5
    editForm.logoUrl = team.value.logoUrl
    editDialogVisible.value = true
}

function handleUpdate() {
    updateTeam(editForm).then(() => {
        ElMessage.success('更新成功')
        editDialogVisible.value = false
        initData()
    })
}

function handleLeave() {
    ElMessageBox.confirm('确定要退出当前战队吗？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
    }).then(() => {
        leaveTeam().then(() => {
            ElMessage.success('已退出战队')
            initData() 
        })
    }).catch(() => {})
}

function handleKick(member) {
    ElMessageBox.confirm(`确定要把成员 ${member.realName || member.username} 踢出战队吗？`, '警告', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
    }).then(() => {
        kickMember(member.userId).then(() => {
            ElMessage.success('踢出成功')
            fetchMyTeam(user.value.teamId)
        })
    }).catch(() => {})
}

function handleTransfer(member) {
    ElMessageBox.confirm(`确定要把队长转让给 ${member.realName || member.username} 吗？转让后您将成为普通成员。`, '警告', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
    }).then(() => {
        transferCaptain(member.userId).then(() => {
            ElMessage.success('转让成功')
            initData() 
        })
    }).catch(() => {})
}

function handleCreateUploadSuccess(res) {
    if (res.code === 200) {
        form.logoUrl = res.url || res.fileName
    } else {
        ElMessage.error(res.msg)
    }
}

function handleEditUploadSuccess(res) {
    if (res.code === 200) {
        editForm.logoUrl = res.url || res.fileName
    } else {
        ElMessage.error(res.msg)
    }
}

function handleJoin(teamItem) {
   ElMessageBox.prompt('请输入加入邀请码', '申请加入', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    inputPlaceholder: '战队邀请码',
    customClass: 'dark-message-box'
  }).then(({ value }) => {
    if (!value) {
        ElMessage.warning('请输入邀请码')
        return
    }
    joinTeam(value).then(() => {
        ElMessage.success('成功加入战队')
        initData()
    })
  }).catch(() => {})
}

function getImgUrl(url) {
  if (!url) return ''
  if (url.startsWith('http')) return url
  return '/dev-api' + url
}
</script>

<style scoped>
.team-center {
  padding: 20px 0;
}

.section-header {
  margin-bottom: 30px;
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

/* Action Cards */
.action-card {
  height: auto;
  min-height: 550px;
  display: flex;
  flex-direction: column;
}

.create-card {
  background: linear-gradient(135deg, #1f2429 0%, #1a1d21 100%);
  border: 1px solid #333;
}

.card-header {
  text-align: center;
  margin-bottom: 20px;
  padding-top: 10px;
}

.card-icon {
  font-size: 48px;
  color: var(--accent-color);
  margin-bottom: 10px;
}

.card-header h3 {
  font-size: 24px;
  margin-bottom: 5px;
}

.card-header p {
  color: var(--text-dim);
  font-size: 14px;
}

.create-form {
  padding: 0 20px 20px;
}

.full-width-btn {
  width: 100%;
  margin-top: 20px;
  font-weight: bold;
}

/* Theme Button */
.theme-btn {
    background-color: var(--accent-color) !important;
    border-color: var(--accent-color) !important;
    color: #000 !important;
    font-weight: bold;
}
.theme-btn:hover {
    opacity: 0.9;
    transform: scale(1.02);
}

/* Browse Section */
.browse-section {
  background-color: var(--bg-card);
  border: 1px solid #333;
  border-radius: 8px;
  padding: 20px;
  height: 550px;
  display: flex;
  flex-direction: column;
}

.browse-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 1px solid #333;
}

.browse-header h3 {
  margin: 0;
  font-size: 18px;
}

.search-box {
  width: 250px;
}

.team-list {
  flex-grow: 1;
  overflow-y: auto;
  padding-right: 5px;
}

.team-list-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: #252a30;
  padding: 15px;
  border-radius: 6px;
  margin-bottom: 10px;
  border: 1px solid transparent;
  transition: all 0.3s;
}

.team-list-item:hover {
  border-color: var(--accent-color);
  background-color: #2a3036;
}

.item-left {
  display: flex;
  align-items: center;
}

.mini-logo {
  width: 50px;
  height: 50px;
  background-color: #1a1d21;
  border-radius: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 15px;
  color: #666;
  font-size: 24px;
  overflow: hidden;
}

.mini-logo img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.item-name {
  font-weight: bold;
  font-size: 16px;
  color: #fff;
  margin-bottom: 4px;
}

.item-desc {
  font-size: 12px;
  color: #888;
  max-width: 250px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.item-right {
  text-align: right;
  display: flex;
  align-items: center;
  gap: 15px;
}

.member-count {
  font-size: 13px;
  color: #888;
  display: flex;
  align-items: center;
  gap: 5px;
}

.pagination-box {
  margin-top: 15px;
  display: flex;
  justify-content: center;
}

/* Dashboard Styles */
.team-sidebar-card {
  text-align: center;
  padding: 20px;
}

.team-logo-box {
  width: 100px;
  height: 100px;
  background-color: #252a30;
  margin: 0 auto 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 40px;
  color: #444;
  border: 1px solid #333;
  overflow: hidden;
}

.team-logo {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.team-name {
  font-size: 24px;
  margin-bottom: 20px;
}

.team-meta {
  text-align: left;
  border-top: 1px solid #333;
  padding-top: 20px;
}

.meta-item {
  display: flex;
  justify-content: space-between;
  margin-bottom: 12px;
  font-size: 14px;
}

.meta-item label {
  color: var(--text-dim);
}

.meta-item .value {
  color: #fff;
  font-weight: bold;
}

/* Table Style */
.dark-table {
  background-color: transparent !important;
}

:deep(.el-table) {
  --el-table-bg-color: transparent;
  --el-table-tr-bg-color: transparent;
  --el-table-header-bg-color: #252a30;
  color: #fff;
}

:deep(.el-table th.el-table__cell) {
  background-color: #252a30;
  border-bottom: 1px solid #333;
}

:deep(.el-table td.el-table__cell) {
  border-bottom: 1px solid #333;
}

:deep(.el-table--enable-row-hover .el-table__body tr:hover > td.el-table__cell) {
  background-color: rgba(255, 157, 0, 0.1);
}

/* Upload Styles */
.avatar-uploader .el-upload {
  border: 1px dashed #555;
  border-radius: 8px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  transition: all 0.3s;
  background-color: rgba(255, 255, 255, 0.05);
}

.avatar-uploader .el-upload:hover {
  border-color: var(--accent-color);
  background-color: rgba(255, 255, 255, 0.1);
}

.avatar-uploader-icon {
  font-size: 32px;
  color: #888;
  width: 120px;
  height: 120px;
  text-align: center;
  display: flex;
  justify-content: center;
  align-items: center;
  transition: color 0.3s;
}

.avatar-uploader .el-upload:hover .avatar-uploader-icon {
  color: var(--accent-color);
}

.avatar {
  width: 120px;
  height: 120px;
  display: block;
  object-fit: cover;
}

/* Dark Form and Dialog Overrides */
:deep(.dark-form .el-form-item__label) {
    color: #bbb;
}

:deep(.el-input__wrapper), :deep(.el-textarea__inner) {
    background-color: #2a2e33 !important;
    box-shadow: 0 0 0 1px #444 inset !important;
}

:deep(.el-input__inner), :deep(.el-textarea__inner) {
    color: #fff !important;
}

:deep(.el-input__wrapper.is-focus) {
    box-shadow: 0 0 0 1px var(--accent-color) inset !important;
}

:deep(.el-input-number__decrease), :deep(.el-input-number__increase) {
    background-color: #3a3f35 !important;
    color: #fff !important;
    border-color: #444 !important;
}

:deep(.el-dialog) {
    background-color: #1e2226 !important;
    border: 1px solid #444;
}

:deep(.el-dialog__title), :deep(.el-dialog__body) {
    color: #fff !important;
}

:deep(.el-message-box) {
    background-color: #1e2226 !important;
    border: 1px solid #444 !important;
    box-shadow: 0 4px 12px rgba(0,0,0,0.5) !important;
}
:deep(.el-message-box__title) {
    color: #fff !important;
}
:deep(.el-message-box__message), :deep(.el-message-box__content) {
    color: #bbb !important;
}
:deep(.el-message-box__btns .el-button--primary) {
    background-color: var(--accent-color) !important;
    border-color: var(--accent-color) !important;
    color: #000 !important;
    font-weight: bold;
}
:deep(.el-message-box__btns .el-button--default) {
    background-color: transparent !important;
    border: 1px solid #555 !important;
    color: #ccc !important;
}
:deep(.el-message-box__btns .el-button--default:hover) {
    background-color: rgba(255,255,255,0.1) !important;
    color: #fff !important;
}
</style>
