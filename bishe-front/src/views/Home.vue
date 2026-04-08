<template>
  <div class="home-container">
    <div class="carousel-section">
      <el-carousel height="450px" indicator-position="outside" class="home-carousel">
        <el-carousel-item v-for="item in carousels" :key="item.carouselId">
          <div class="carousel-item-content" :style="{ backgroundImage: 'url(' + getImgUrl(item.imageUrl) + ')' }" @click="handleCarouselClick(item.targetUrl)">
            <div class="carousel-text">
               <h1 class="hero-title">{{ item.title || '巅峰对决 谁与争锋' }}</h1>
               <p class="hero-subtitle">{{ item.remark || '加入最火热的 CS 赛事，赢取丰厚奖金' }}</p>
            </div>
          </div>
        </el-carousel-item>
      </el-carousel>
    </div>

    <div class="section-header">
      <h2 class="section-title">热门赛事</h2>
      <div class="title-line"></div>
    </div>

    <el-row :gutter="30">
      <el-col :span="8" v-for="item in list" :key="item.tournamentId" style="margin-bottom: 30px;">
        <el-card class="tournament-card" :body-style="{ padding: '0px' }">
          <div class="card-banner">
             <!-- Decorative Background Icon -->
             <el-icon class="banner-bg-icon"><Trophy /></el-icon>
             <div class="status-badge" :class="'status-' + item.status">
                {{ getStatusLabel(item.status) }}
             </div>
          </div>
          <div class="card-content">
            <h3 class="tournament-name">{{ item.name }}</h3>
            <div class="tournament-info">
              <div class="info-item">
                <el-icon><Money /></el-icon>
                <span>奖金: <span class="highlight">{{ item.prizePool }}</span></span>
              </div>
              <div class="info-item">
                <el-icon><Calendar /></el-icon>
                <span>时间: {{ formatDate(item.startTime) }}</span>
              </div>
            </div>
            <p class="tournament-desc">{{ item.description }}</p>
            <el-button 
              class="enroll-btn" 
              type="primary" 
              :disabled="item.status !== '1'"
              @click="handleEnroll(item.tournamentId)"
            >
              {{ item.status === '1' ? '立即报名' : getStatusLabel(item.status) }}
            </el-button>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- Enrollment Dialog -->
    <el-dialog v-model="enrollDialogVisible" title="选择参赛队员" width="500px">
        <div style="margin-bottom: 15px;">请选择 5 名参赛队员：</div>
        <el-checkbox-group v-model="selectedPlayers" :min="5" :max="5">
            <el-checkbox v-for="member in teamMembers" :key="member.userId" :label="member.userId" style="display: block; margin-bottom: 10px;">
                {{ member.realName || member.username }} ({{ member.steamId || '无SteamID' }})
            </el-checkbox>
        </el-checkbox-group>
        <template #footer>
            <span class="dialog-footer">
                <el-button @click="enrollDialogVisible = false">取消</el-button>
                <el-button type="primary" @click="submitEnroll">确认报名</el-button>
            </span>
        </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getTournamentList, enroll, getCarouselList, getTeamMembers } from '@/api/tournament'
import { getUserProfile } from '@/api/auth'
import { ElMessage } from 'element-plus'
import { Money, Calendar, Trophy } from '@element-plus/icons-vue'

const list = ref([])
const carousels = ref([])
const enrollDialogVisible = ref(false)
const teamMembers = ref([])
const selectedPlayers = ref([])
const currentTournamentId = ref(null)

onMounted(() => {
  getTournamentList().then(res => {
    list.value = res.rows
  })
  
  getCarouselList().then(res => {
    if (res.rows && res.rows.length > 0) {
      carousels.value = res.rows
    } else {
      // Mock if empty
      carousels.value = [
        { carouselId: 1, title: 'CS 全球邀请赛', imageUrl: 'https://picsum.photos/1200/450?random=1', remark: '百万大奖等你来拿' },
        { carouselId: 2, title: '城市英雄争霸赛', imageUrl: 'https://picsum.photos/1200/450?random=2', remark: '家门口的电子竞技' },
        { carouselId: 3, title: '青训选拔赛', imageUrl: 'https://picsum.photos/1200/450?random=3', remark: '职业之路从这里开始' }
      ]
    }
  })
})

function handleCarouselClick(url) {
  if (url) window.open(url, '_blank')
}

function getImgUrl(url) {
  if (!url) return ''
  if (url.startsWith('http')) return url
  return '/dev-api' + url
}

function getStatusLabel(status) {
  const map = { '0': '筹备中', '1': '报名中', '2': '进行中', '3': '已结束' }
  return map[status] || status
}

function formatDate(dateStr) {
  if (!dateStr) return '-'
  return dateStr.substring(0, 10)
}

function handleEnroll(id) {
  getUserProfile().then(res => {
      const user = res.data
      if (user.isCaptain !== '1') {
          ElMessage.warning('只有队长可以报名')
          return
      }
      if (!user.teamId) {
          ElMessage.warning('请先创建或加入战队')
          return
      }
      
      currentTournamentId.value = id
      selectedPlayers.value = []
      
      getTeamMembers(user.teamId).then(res => {
          teamMembers.value = res.rows
          enrollDialogVisible.value = true
      })
  })
}

function submitEnroll() {
    if (selectedPlayers.value.length !== 5) {
        ElMessage.warning('必须选择 5 名参赛队员')
        return
    }
    
    enroll({ 
        tournamentId: currentTournamentId.value, 
        playerIds: selectedPlayers.value.join(',') 
    }).then(res => {
        ElMessage.success('报名成功')
        enrollDialogVisible.value = false
    })
}
</script>

<style scoped>
/* ... (Carousel Styles kept same) ... */
.carousel-section {
  margin-bottom: 40px;
  border-radius: 8px;
  overflow: hidden;
  border: 1px solid #333;
}

.carousel-item-content {
  width: 100%;
  height: 100%;
  background-size: cover;
  background-position: center;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  position: relative;
}

.carousel-item-content::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.4);
}

.carousel-text {
  position: relative;
  z-index: 1;
  text-align: center;
}

.hero-title {
  font-size: 48px;
  font-weight: 900;
  margin-bottom: 10px;
  color: #fff;
  text-transform: uppercase;
  text-shadow: 0 0 20px rgba(255, 157, 0, 0.5);
}

.hero-subtitle {
  font-size: 18px;
  color: var(--text-dim);
}

.section-header {
  margin-bottom: 30px;
}

.section-title {
  font-size: 24px;
  color: #fff;
  text-transform: uppercase;
  margin-bottom: 5px;
}

.title-line {
  width: 60px;
  height: 4px;
  background-color: var(--accent-color);
}

.tournament-card {
  transition: transform 0.3s, box-shadow 0.3s;
  overflow: hidden;
  border-radius: 8px; /* Softer corners */
  border: 1px solid #333;
  background-color: #1e2226; /* Slightly lighter than pure black */
}

.tournament-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 30px rgba(0,0,0,0.5);
  border-color: var(--accent-color) !important;
}

/* Enhanced Banner */
.card-banner {
  height: 110px;
  background-image: linear-gradient(135deg, #2b323b 0%, #1e2327 100%);
  position: relative;
  overflow: hidden;
  border-bottom: 1px solid #2a2e33;
}

/* Texture Pattern */
.card-banner::after {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-image: radial-gradient(#ffffff 1px, transparent 1px);
  background-size: 16px 16px;
  opacity: 0.03;
}

/* Decorative Icon */
.banner-bg-icon {
  position: absolute;
  right: -10px;
  bottom: -20px;
  font-size: 100px;
  color: rgba(255, 255, 255, 0.04);
  transform: rotate(-15deg);
  pointer-events: none;
}

.status-badge {
  position: absolute;
  top: 12px;
  right: 12px;
  padding: 5px 12px;
  border-radius: 20px; /* Pill shape */
  font-size: 12px;
  font-weight: bold;
  letter-spacing: 1px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.3);
  z-index: 2;
  border: 1px solid rgba(255,255,255,0.1);
  backdrop-filter: blur(4px);
}

.status-0 { /* Prep */
  background: linear-gradient(135deg, #606c88 0%, #3f4c6b 100%);
  color: #fff;
}
.status-1 { /* Registration */
  background: linear-gradient(135deg, #ffb347 0%, #ffcc33 100%);
  color: #8c4e00;
  text-shadow: 0 1px 0 rgba(255,255,255,0.2);
}
.status-2 { /* Ongoing */
  background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
  color: #fff;
}
.status-3 { /* Finished */
  background: rgba(255, 255, 255, 0.1);
  color: #888;
}

.card-content {
  padding: 20px;
}

.tournament-name {
  font-size: 18px;
  font-weight: bold;
  margin-bottom: 15px;
  color: #fff;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.tournament-info {
  margin-bottom: 15px;
}

.info-item {
  display: flex;
  align-items: center;
  font-size: 13px;
  color: #a0a0a0;
  margin-bottom: 8px;
}

.info-item .el-icon {
  margin-right: 8px;
  color: var(--accent-color);
}

.highlight {
  color: #ffb700;
  font-weight: bold;
  margin-left: 4px;
}

.tournament-desc {
  font-size: 13px;
  color: #666;
  height: 36px;
  line-height: 18px;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  margin-bottom: 20px;
}

.enroll-btn {
  width: 100%;
  height: 36px;
  font-weight: bold;
  border-radius: 4px;
}
</style>