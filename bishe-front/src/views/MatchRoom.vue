<template>
  <div class="match-room-container">
    <!-- Match Header -->
    <div class="match-header" v-if="match">
      <div class="team-card team-a" :class="{ 'active-turn': isTurn(match.teamAId) }">
        <div class="team-name">{{ teamA ? teamA.teamName : 'Team A' }}</div>
        <div class="team-score" :class="{ 'winner': match.winnerId === match.teamAId }">{{ match.scoreA || 0 }}</div>
      </div>

      <div class="match-vs">
        <div class="vs-text">VS</div>
        <div class="match-status">
          <el-tag :type="getStatusType(match.status)">{{ getStatusLabel(match.status) }}</el-tag>
        </div>
        <div class="map-name" v-if="match.mapName">
          Map: {{ match.mapName }}
        </div>
        <div class="turn-indicator" v-if="!match.mapName && bpState.currentTurn && match.status !== '2'">
          <span v-if="isMyTurn" class="my-turn">轮到你的战队禁用地图</span>
          <span v-else class="waiting">等待对手禁用...</span>
        </div>
      </div>

      <div class="team-card team-b" :class="{ 'active-turn': isTurn(match.teamBId) }">
        <div class="team-score" :class="{ 'winner': match.winnerId === match.teamBId }">{{ match.scoreB || 0 }}</div>
        <div class="team-name">{{ teamB ? teamB.teamName : 'Team B' }}</div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="loading-container">
      <el-skeleton :rows="6" animated />
    </div>

    <!-- Main Content Area -->
    <div class="match-content" v-else-if="match">

      <!-- Phase 1: Map Veto (Pre-Match) -->
      <el-card class="action-card" v-if="!match.mapName && match.status !== '2'">
        <template #header>
                          <div class="card-header">
                              <span><el-icon><MapLocation /></el-icon> 地图 BP (Map Veto)</span>
                              <div class="bp-status" v-if="!match.mapName">
                                  剩余地图: {{ mapPool.length - (bpState.banned ? bpState.banned.length : 0) }}
                              </div>
                          </div>
        </template>

        <div class="map-grid">
          <div v-for="map in mapPool" :key="map" class="map-item" :class="{
            'banned': isBanned(map) && match.mapName !== map,
            'confirmed': match.mapName === map,
            'clickable': isMyTurn && !isBanned(map) && !match.mapName
          }" @click="handleMapClick(map)">
            <div class="map-image-placeholder">{{ getMapShortName(map) }}</div>
            <div class="map-label">{{ getMapDisplayName(map) }}</div>
            <div class="ban-overlay" v-if="isBanned(map) && match.mapName !== map">
              <span class="ban-text">BANNED</span>
            </div>
            <div class="pick-overlay" v-if="match.mapName === map">
              <span class="pick-text">PICKED</span>
            </div>
          </div>
        </div>
        <div class="bp-instruction" v-if="!match.mapName">
          {{ isMyTurn ? '请点击地图进行禁用 (Ban)' : '等待对方禁用地图...' }}
        </div>
      </el-card>

      <!-- Phase 2: Result Submission (Post-Match) -->
      <el-card class="action-card" v-if="match.mapName || match.status === '2'">
        <template #header>
          <div class="card-header">
            <span><el-icon>
                <Trophy />
              </el-icon> 比赛结算 (Result Submission)</span>
          </div>
        </template>

        <div v-if="match.status === '2'" class="result-display">
          <el-result icon="success" title="比赛已结束" :sub-title="'胜者: ' + getWinnerName()">
            <template #extra>
              <el-button type="primary" @click="$router.push('/')">返回大厅</el-button>
            </template>
          </el-result>
          
          <div class="match-summary">
                <el-divider>比赛详情</el-divider>
                <div class="summary-row" v-if="match.mapName">
                    <span class="label">比赛地图:</span>
                    <span class="value highlight">{{ match.mapName }}</span>
                </div>
                <div class="summary-row" v-if="bpState && bpState.banned && bpState.banned.length">
                    <span class="label">禁用地图:</span>
                    <span class="value">{{ bpState.banned.join(', ') }}</span>
                </div>
                <div class="summary-row proof-row">
                    <span class="label">比赛凭证:</span>
                    <div class="value">
                        <div v-if="match.proofUrl">
                            <el-image 
                                v-if="isImage(match.proofUrl)" 
                                style="width: 200px; height: 120px; border-radius: 4px;" 
                                :src="match.proofUrl" 
                                :preview-src-list="[match.proofUrl]" 
                                fit="cover"
                                hide-on-click-modal />
                            <el-link v-else :href="match.proofUrl" target="_blank" type="primary">
                                <el-icon><Document /></el-icon> 下载/查看凭证
                            </el-link>
                        </div>
                        <el-tag v-else type="info">暂无凭证</el-tag>
                    </div>
                </div>
            </div>
        </div>

        <el-form v-else ref="resultForm" :model="resultForm" :rules="rules" label-width="120px" class="result-form">
          <el-alert title="注意：请上传比赛截图或Demo凭证，管理员将审核并录入比分。" type="info" show-icon :closable="false"
            style="margin-bottom: 20px;" />

          <el-form-item label="比赛凭证" prop="proofUrl">
            <el-upload class="upload-demo" action="#" :http-request="handleFileUpload" :limit="1"
              :on-exceed="handleExceed" list-type="picture-card">
              <el-icon>
                <Plus />
              </el-icon>
            </el-upload>
            <div class="el-upload__tip">只能上传 jpg/png/zip 文件，且不超过 10MB</div>
          </el-form-item>

          <el-form-item>
            <el-button type="primary" @click="submitResult" :loading="submitting">上传凭证</el-button>
          </el-form-item>
        </el-form>
      </el-card>
    </div>
  </div>
</template>

<script>
import { getMatchDetail, banMap, submitMatchResult, uploadProof } from "@/api/match";
import { getTeamList, getTournament } from "@/api/tournament";
import { getDicts } from "@/api/dict";
import { getUserProfile } from '@/api/auth';
import { MapLocation, Trophy, Plus, Document } from '@element-plus/icons-vue'

export default {
  name: "MatchRoom",
  components: { MapLocation, Trophy, Plus, Document },
  data () {
    return {
      matchId: null,
      match: null,
      teamA: null,
      teamB: null,
      currentUser: null,
      loading: true,
      submitting: false,
      timer: null,

      // Map BP
      mapPool: ['Mirage', 'Inferno', 'Overpass', 'Nuke', 'Vertigo', 'Ancient', 'Dust2'],
      mapDict: [],
      bpState: {
        banned: [],
        currentTurn: null
      },

      // Result Form
      resultForm: {
        proofUrl: ''
      },
      rules: {
        proofUrl: [{ required: true, message: '必须上传比赛凭证', trigger: 'change' }]
      }
    };
  },
  computed: {
    isMyTurn () {
      if (!this.currentUser || !this.bpState.currentTurn) return false;
      // console.log('Checking Turn:', this.currentUser.teamId, this.bpState.currentTurn);
      return String(this.currentUser.teamId) === String(this.bpState.currentTurn);
    }
  },
  created () {
    this.matchId = this.$route.params.id;
    if (this.matchId) {
      this.initData();
    }
  },
  beforeUnmount () {
    if (this.timer) clearInterval(this.timer);
  },
  methods: {
    async initData () {
      this.loading = true;
      // 0. Get Dicts
      try {
        const dictRes = await getDicts("b_map_pool");
        this.mapDict = dictRes.data;
      } catch (e) {
        console.error("Failed to fetch map dict", e);
      }

      // 1. Get User
      const userRes = await getUserProfile();
      this.currentUser = userRes.data;

      // 2. Initial Fetch
      await this.fetchData();

      // 3. Start Polling
      this.timer = setInterval(this.fetchData, 3000);

      // 4. Check Entry Time
      this.checkEntryTime();
    },
    fetchData () {
      return getMatchDetail(this.matchId).then(response => {
        this.match = response.data;
        // console.log("Raw Match Data:", this.match);
        if (this.match.bpState) {
          try {
            this.bpState = JSON.parse(this.match.bpState);
            // console.log("Parsed BP State:", this.bpState);
          } catch (e) {
            console.error("Failed to parse bpState", e);
            this.bpState = { banned: [], currentTurn: this.match.teamAId };
          }
        } else {
          // Initialize default logic if null (usually handled by backend on first ban, but for display)
          // If backend initializes only on first interaction, we might assume Team A starts.
          if (!this.match.mapName) {
            this.bpState = { banned: [], currentTurn: this.match.teamAId };
          }
        }

        this.resultForm.proofUrl = this.match.proofUrl || '';

        // Teams (only need to fetch once really, but simple here)
        if (!this.teamA) {
          getTeamList().then(res => {
            const teams = res.rows;
            this.teamA = teams.find(t => t.teamId === this.match.teamAId);
            this.teamB = teams.find(t => t.teamId === this.match.teamBId);
          });
          // Fetch Tournament Map Pool
          if (this.match.tournamentId) {
            getTournament(this.match.tournamentId).then(res => {
              if (res.data && res.data.mapPool) {
                // Map Pool contains IDs (e.g. "113,114") or legacy Strings
                const rawPool = res.data.mapPool.split(',').map(m => m.trim()).filter(m => m);
                const resolvedPool = [];

                rawPool.forEach(item => {
                  // Try to find by dictCode
                  const dictItem = this.mapDict.find(d => d.dictCode == item); // loose eq for string/number
                  if (dictItem) {
                    resolvedPool.push(dictItem.dictValue);
                  } else {
                    // Fallback: assume it's a legacy string name (e.g. "Dust2")
                    resolvedPool.push(item);
                  }
                });

                if (resolvedPool.length > 0) {
                  this.mapPool = resolvedPool;
                }
              }
            });
          }
          this.loading = false;
        } else {
          this.loading = false;
        }
      });
    },
    checkEntryTime () {
      if (this.match && this.match.status !== '0') return; // Already started or finished
      const now = new Date().getTime();
      const matchTime = new Date(this.match.matchTime).getTime();
      const diff = matchTime - now;

      // If more than 10 minutes (600000ms) before match
      if (diff > 600000) {
        this.$alert('比赛开始前10分钟方可进入房间进行BP。', '未到时间', {
          confirmButtonText: '返回',
          callback: action => {
            this.$router.push('/my-matches');
          }
        });
      }
    },
    handleMapClick (map) {
      if (this.match.mapName) return; // Already locked
      if (this.isBanned(map)) return;
      if (!this.isMyTurn) {
        this.$message.warning("还没轮到你选图！");
        return;
      }

      this.$confirm(`确认禁用 (Ban) ${map} 吗?`, '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        const data = {
          matchId: this.matchId,
          teamId: this.currentUser.teamId,
          mapName: map
        };
        banMap(data).then(res => {
          this.$message.success("已禁用 " + map);
          // Update local state immediately from response
          if (res.data) {
            this.match = res.data;
            if (this.match.bpState) {
              try {
                this.bpState = JSON.parse(this.match.bpState);
              } catch (e) {
                console.error("Failed to parse bpState from response", e);
              }
            }
          }
          this.fetchData(); // Still fetch to ensure sync
        });
      });
    },
    isBanned (map) {
      // console.log("Checking ban for", map, this.bpState);
      return this.bpState && this.bpState.banned && Array.isArray(this.bpState.banned) && this.bpState.banned.includes(map);
    },
    isTurn (teamId) {
      return !this.match.mapName && this.bpState.currentTurn === teamId;
    },
    handleFileUpload (param) {
      const formData = new FormData();
      formData.append("file", param.file);

      uploadProof(formData).then(response => {
        this.resultForm.proofUrl = response.url; // Assuming backend returns { url: ... }
        this.$message.success("上传成功");
      }).catch(() => {
        this.$message.error("上传失败");
      });
    },
    handleExceed () {
      this.$message.warning("只能上传一个凭证文件");
    },
    submitResult () {
      this.$refs.resultForm.validate(valid => {
        if (valid) {
          this.submitting = true;
          const data = {
            matchId: this.matchId,
            proofUrl: this.resultForm.proofUrl
            // Do not update status or scores - admin handles verification
          };

          submitMatchResult(data).then(() => {
            this.$message.success("凭证上传成功，请等待管理员审核");
            this.fetchData();
            this.submitting = false;
          }).catch(() => {
            this.submitting = false;
          });
        }
      });
    },
    getStatusType (status) {
      if (status === '0') return 'info';
      if (status === '1') return 'primary';
      if (status === '2') return 'success';
      return 'danger';
    },
    getStatusLabel (status) {
      const map = { '0': '未开始', '1': '进行中', '2': '已结束', '3': '争议' };
      return map[status] || '未知';
    },
    getWinnerName () {
      if (!this.match.winnerId) return '未知';
      if (this.match.winnerId === this.match.teamAId) return this.teamA ? this.teamA.teamName : 'Team A';
      if (this.match.winnerId === this.match.teamBId) return this.teamB ? this.teamB.teamName : 'Team B';
      return '';
    },
    getMapDisplayName (map) {
      if (!map) return '';
      return map.toLowerCase().startsWith('de_') ? map.substring(3) : map;
    },
    getMapShortName (map) {
      if (!map) return '';
      const name = this.getMapDisplayName(map);
      return name.substring(0, 2);
    },
    isImage(url) {
      return /\.(jpeg|jpg|gif|png|webp|bmp)$/i.test(url);
    }
  }
};
</script>

<style scoped>
.match-room-container {
  padding: 20px;
  background-color: #121212;
  min-height: 100vh;
  color: #fff;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', Arial, sans-serif;
}

/* Header */
.match-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: #1e1e1e;
  padding: 30px;
  border-radius: 8px;
  margin-bottom: 30px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.5);
}

.team-card {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 20px;
  padding: 10px;
  border-radius: 8px;
  transition: background-color 0.3s;
}

.team-card.active-turn {
  background-color: rgba(64, 158, 255, 0.1);
  box-shadow: 0 0 15px rgba(64, 158, 255, 0.3);
  border: 1px solid #409eff;
}

.team-a {
  flex-direction: row;
  text-align: right;
}

.team-b {
  flex-direction: row-reverse;
  text-align: left;
}

.team-name {
  font-size: 24px;
  font-weight: bold;
  color: #ddd;
}

.team-score {
  font-size: 48px;
  font-weight: 900;
  color: #555;
  background: #252525;
  padding: 0 20px;
  border-radius: 4px;
  min-width: 80px;
  text-align: center;
}

.team-score.winner {
  color: #4caf50;
  text-shadow: 0 0 10px rgba(76, 175, 80, 0.5);
}

.match-vs {
  display: flex;
  flex-direction: column;
  align-items: center;
  margin: 0 40px;
}

.vs-text {
  font-size: 32px;
  font-weight: bold;
  font-style: italic;
  color: #777;
}

.map-name {
  margin-top: 10px;
  font-size: 16px;
  color: #ffd700;
  font-weight: bold;
}

.turn-indicator {
  margin-top: 10px;
  font-size: 14px;
}

.my-turn {
  color: #409eff;
  animation: blink 1.5s infinite;
}

.waiting {
  color: #909399;
}

@keyframes blink {
  0% {
    opacity: 1;
  }

  50% {
    opacity: 0.5;
  }

  100% {
    opacity: 1;
  }
}

/* Cards */
.action-card {
  background: #1e1e1e;
  border: 1px solid #333;
  color: #fff;
  margin-bottom: 20px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 18px;
  font-weight: bold;
}

/* Map Grid */
.map-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
  gap: 15px;
  margin-bottom: 20px;
}

.map-item {
  background: #2d2d2d;
  border-radius: 4px;
  cursor: default;
  position: relative;
  overflow: hidden;
  transition: all 0.2s;
  border: 2px solid transparent;
  opacity: 0.8;
}

.map-item.clickable {
  cursor: pointer;
  opacity: 1;
}

.map-item.clickable:hover {
  transform: translateY(-2px);
  border-color: #f56c6c;
  /* Ban color */
}

.map-item.banned {
  opacity: 0.4;
  filter: grayscale(100%);
}

.map-item.confirmed {
  border-color: #67c23a;
  background: #1e3b20;
  opacity: 1;
  transform: scale(1.05);
  box-shadow: 0 0 20px rgba(103, 194, 58, 0.5);
  z-index: 10;
}

.map-image-placeholder {
  height: 80px;
  background: #333;
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 24px;
  color: #555;
  font-weight: bold;
}

.map-label {
  padding: 10px;
  text-align: center;
  font-weight: bold;
}

.ban-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.7);
  display: flex;
  justify-content: center;
  align-items: center;
}

.ban-text {
  color: #f56c6c;
  font-weight: 900;
  font-size: 20px;
  transform: rotate(-30deg);
  border: 2px solid #f56c6c;
  padding: 5px 10px;
  border-radius: 4px;
}

.pick-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(103, 194, 58, 0.2);
  display: flex;
  justify-content: center;
  align-items: center;
}

.pick-text {
  color: #67c23a;
  font-weight: 900;
  font-size: 24px;
  text-shadow: 0 0 5px #000;
}

.bp-instruction {
  text-align: center;
  color: #909399;
  margin-top: 10px;
  font-size: 16px;
  height: 24px;
}

/* Result Form */
.result-form {
  max-width: 800px;
  margin: 0 auto;
}

:deep(.el-form-item__label) {
  color: #ddd;
}

:deep(.el-upload--picture-card) {
  background-color: #2d2d2d;
  border-color: #444;
}

.proof-link {
  font-size: 16px;
  margin-left: 10px;
}

.match-summary {
  width: 100%;
  max-width: 500px;
  margin: 0 auto;
  text-align: left;
  background: #252525;
  padding: 20px;
  border-radius: 8px;
}

.summary-row {
  display: flex;
  margin-bottom: 12px;
  line-height: 1.5;
}

.summary-row.proof-row {
  align-items: flex-start;
}

.summary-row .label {
  width: 80px;
  color: #909399;
  font-weight: bold;
  flex-shrink: 0;
}

.summary-row .value {
  color: #eee;
  flex: 1;
}

.summary-row .value.highlight {
  color: #e6a23c;
  font-weight: bold;
  font-size: 16px;
}
</style>