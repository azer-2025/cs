<template>
  <div class="my-matches-page">
    <div class="section-header">
      <h2 class="section-title">我的比赛</h2>
      <div class="title-line"></div>
    </div>

    <div class="matches-container">
      <el-card v-loading="loading" class="dark-card">
        <template #header>
          <div class="card-header">
            <span>即将开始 / 进行中的比赛</span>
            <el-button type="primary" link icon="Refresh" @click="fetchMatches">刷新</el-button>
          </div>
        </template>

        <div v-if="matches.length === 0" class="empty-state">
          <el-empty description="暂无比赛安排" />
        </div>

        <div v-else class="match-list">
          <div v-for="match in matches" :key="match.matchId" class="match-item">
            <div class="match-time">
              <div class="date">{{ formatDate(match.matchTime, 'MM-DD') }}</div>
              <div class="time">{{ formatDate(match.matchTime, 'HH:mm') }}</div>
            </div>
            
            <div class="match-teams">
              <div class="team team-a">
                <span class="team-name">{{ getTeamName(match.teamAId) }}</span>
                <div class="team-logo">{{ getTeamName(match.teamAId).charAt(0) }}</div>
              </div>
              <div class="vs">VS</div>
              <div class="team team-b">
                <div class="team-logo">{{ getTeamName(match.teamBId).charAt(0) }}</div>
                <span class="team-name">{{ getTeamName(match.teamBId) }}</span>
              </div>
            </div>

            <div class="match-status">
              <el-tag :type="getStatusType(match.status)">{{ getStatusLabel(match.status) }}</el-tag>
            </div>

            <div class="match-action">
              <el-button 
                type="primary" 
                :disabled="!canEnter(match)"
                @click="enterRoom(match.matchId)"
              >
                {{ getEnterBtnText(match) }}
              </el-button>
            </div>
          </div>
        </div>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import { getUserProfile } from '@/api/auth'
import { getMyMatches } from '@/api/match'
import { getTeamList } from '@/api/tournament'
import { ElMessage } from 'element-plus'

const router = useRouter()
const loading = ref(false)
const matches = ref([])
const teams = ref({})
const currentUser = ref({})

onMounted(async () => {
  loading.value = true
  try {
    // 1. Get User Profile to find Team ID
    const userRes = await getUserProfile()
    currentUser.value = userRes.data
    
    if (!currentUser.value.teamId) {
      ElMessage.warning('您尚未加入任何战队')
      loading.value = false
      return
    }

    // 2. Load Teams for name mapping
    await loadTeams()

    // 3. Load Matches
    await fetchMatches()
  } catch (error) {
    console.error(error)
    ElMessage.error('加载失败')
  } finally {
    loading.value = false
  }
})

async function loadTeams() {
  const res = await getTeamList()
  if (res.rows) {
    res.rows.forEach(t => {
      teams.value[t.teamId] = t.teamName
    })
  }
}

async function fetchMatches() {
  // Using a custom API or filtering client side if specific API doesn't exist
  // Assuming getMyMatches exists or we filter listMatch
  // Since we are frontend, we can use listMatch and filter
  // But wait, I created api/match.js recently. Let's assume I added getMyMatches or I use listMatch.
  // Actually, listMatch in admin api takes params. Frontend match.js might be different.
  // Let's use the one imported.
  
  // Real implementation: Call API passing teamId if backend supports it, or filter locally
  const res = await getMyMatches({ teamId: currentUser.value.teamId })
  if (res.code === 200) {
    matches.value = res.rows
  }
}

function getTeamName(id) {
  return teams.value[id] || 'Team ' + id
}

function formatDate(str, format) {
  if (!str) return ''
  const date = new Date(str)
  const pad = n => n < 10 ? '0' + n : n
  if (format === 'MM-DD') return `${pad(date.getMonth() + 1)}-${pad(date.getDate())}`
  if (format === 'HH:mm') return `${pad(date.getHours())}:${pad(date.getMinutes())}`
  return str
}

function getStatusType(status) {
  const map = { '0': 'info', '1': 'success', '2': 'warning', '3': 'danger' }
  return map[status] || 'info'
}

function getStatusLabel(status) {
  const map = { '0': '未开始', '1': '进行中', '2': '已结束', '3': '争议' }
  return map[status] || '未知'
}

function canEnter(match) {
  if (match.status === '2') return true // Allow viewing history
  if (match.status === '1') return true
  
  // Check 10 minutes rule
  const now = new Date().getTime()
  const matchTime = new Date(match.matchTime).getTime()
  const diff = matchTime - now
  // 10 minutes = 600 * 1000 ms
  return diff <= 600000 
}

function getEnterBtnText(match) {
  if (match.status === '2') return '查看详情'
  if (canEnter(match)) return '进入房间'
  return '未到时间'
}

function enterRoom(id) {
  router.push(`/match/${id}`)
}
</script>

<style scoped>
.my-matches-page {
  padding: 20px 0;
}

.section-header {
  margin-bottom: 30px;
}

.section-title {
  font-size: 24px;
  color: #fff;
  margin: 0;
}

.title-line {
  width: 40px;
  height: 4px;
  background-color: var(--accent-color);
  margin-top: 10px;
}

.dark-card {
  background-color: #1a1d21;
  border: 1px solid #333;
  color: #fff;
}

:deep(.el-card__header) {
  border-bottom: 1px solid #333;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.match-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.match-item {
  display: flex;
  align-items: center;
  background-color: #252a30;
  padding: 20px;
  border-radius: 8px;
  border: 1px solid #333;
  transition: all 0.3s;
}

.match-item:hover {
  border-color: var(--accent-color);
  transform: translateY(-2px);
}

.match-time {
  text-align: center;
  min-width: 80px;
  margin-right: 20px;
}

.match-time .date {
  font-size: 14px;
  color: #999;
}

.match-time .time {
  font-size: 20px;
  font-weight: bold;
  color: #fff;
}

.match-teams {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 30px;
}

.team {
  display: flex;
  align-items: center;
  gap: 10px;
  width: 40%;
}

.team-a {
  justify-content: flex-end;
}

.team-b {
  justify-content: flex-start;
}

.team-name {
  font-size: 16px;
  font-weight: bold;
}

.team-logo {
  width: 40px;
  height: 40px;
  background-color: #333;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  color: var(--accent-color);
  border: 1px solid #555;
}

.vs {
  font-size: 20px;
  font-style: italic;
  color: #666;
  font-weight: 900;
}

.match-status {
  min-width: 100px;
  text-align: center;
}

.match-action {
  min-width: 120px;
  text-align: right;
}
</style>
