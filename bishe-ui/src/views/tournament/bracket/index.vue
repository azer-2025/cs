<template>
  <div class="app-container">
    <el-card class="box-card" style="background-color: #1b1b1b; border: none; color: #fff;">
      <div slot="header" class="clearfix">
        <span style="font-size: 18px; font-weight: bold;">对阵图生成与管理</span>
      </div>
      <el-form :inline="true" class="dark-form">
        <el-form-item label="选择赛事" style="color: #fff;">
          <el-select v-model="tournamentId" placeholder="请选择赛事" @change="fetchBracket" popper-class="dark-select">
            <el-option
              v-for="item in tournamentList"
              :key="item.tournamentId"
              :label="item.name"
              :value="item.tournamentId">
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleGenerate" :disabled="!canGenerate">
            <el-icon><MagicStick /></el-icon> 一键生成对阵
          </el-button>
          <el-button type="success" @click="handleGenerateNextRound" :disabled="!canGenerate">
            <el-icon><ArrowRight /></el-icon> 生成下一轮
          </el-button>
          <el-button @click="fetchBracket" type="info">
            <el-icon><Refresh /></el-icon> 刷新
          </el-button>
        </el-form-item>
      </el-form>

      <div class="bracket-container" v-loading="loading" element-loading-background="rgba(0, 0, 0, 0.8)">
        <div v-if="matches.length === 0" class="empty-bracket">
          <span v-if="!tournamentId">请选择赛事以查看对阵</span>
          <span v-else-if="!canGenerate && selectedTournament?.status === '3'">赛事已结束</span>
          <span v-else>暂无对阵数据，请点击“一键生成”</span>
        </div>
        
        <!-- Display Matches by Round -->
        <div class="round-column" v-for="roundName in sortedRoundKeys" :key="roundName">
            <div class="round-title">{{ roundName }}</div>
                        <div class="match-list">
                            <div class="match-pair" v-for="(pair, pIndex) in pairedMatches[roundName]" :key="pIndex">
                                <!-- Top Match -->
                                <div v-if="pair[0]" class="match-card-wrapper match-top">
                                    <div class="match-card">
                                        <div class="match-info-header">
                                            <span class="match-time">{{ getDisplayDate(pair[0]) }}</span>
                                            <el-tag size="small" effect="dark" :type="getStatusType(pair[0].status)">{{ getStatusLabel(pair[0].status) }}</el-tag>
                                        </div>
                                        <!-- Team A -->
                                        <div class="team-row" :class="{ 'winner': isWinner(pair[0], pair[0].teamAId), 'loser': isLoser(pair[0], pair[0].teamAId) }">
                                            <div class="team-info">
                                                <div class="team-logo-placeholder" :style="{backgroundColor: isWinner(pair[0], pair[0].teamAId) ? '#0055ff' : '#444'}">
                                                    {{ getTeamName(pair[0].teamAId).substring(0,1) }}
                                                </div>
                                                <span class="team-name">{{ getTeamName(pair[0].teamAId) }}</span>
                                            </div>
                                            <div class="team-score">
                                                <span v-if="pair[0].status === '2'" class="score-num">{{ pair[0].scoreA }}</span>
                                                <el-input-number v-else v-model="pair[0].scoreA" size="small" :min="0" :controls="false" class="score-input" @change="updateScore(pair[0])"></el-input-number>
                                            </div>
                                        </div>
                                        <!-- Team B -->
                                        <div class="team-row" :class="{ 'winner': isWinner(pair[0], pair[0].teamBId), 'loser': isLoser(pair[0], pair[0].teamBId) }">
                                            <div class="team-info">
                                                <div class="team-logo-placeholder" :style="{backgroundColor: isWinner(pair[0], pair[0].teamBId) ? '#0055ff' : '#444'}">
                                                    {{ getTeamName(pair[0].teamBId) ? getTeamName(pair[0].teamBId).substring(0,1) : '?' }}
                                                </div>
                                                <span class="team-name">{{ getTeamName(pair[0].teamBId) || '轮空' }}</span>
                                            </div>
                                            <div class="team-score">
                                                <span v-if="pair[0].status === '2'" class="score-num">{{ pair[0].scoreB }}</span>
                                                <el-input-number v-else v-model="pair[0].scoreB" size="small" :min="0" :controls="false" class="score-input" @change="updateScore(pair[0])"></el-input-number>
                                            </div>
                                        </div>
                                        <div class="match-actions" v-if="pair[0].status !== '2'">
                                            <el-button type="primary" size="small" link @click="setWinner(pair[0], pair[0].teamAId)">A胜</el-button>
                                            <el-button type="primary" size="small" link @click="setWinner(pair[0], pair[0].teamBId)">B胜</el-button>
                                        </div>
                                    </div>
                                </div>
            
                                <!-- Spacer Connector between matches in a pair -->
                                <div v-if="pair.length === 2" class="match-connector">
                                    <div class="connector-path"></div>
                                </div>
            
                                <!-- Bottom Match -->
                                <div v-if="pair[1]" class="match-card-wrapper match-bottom">
                                    <div class="match-card">
                                        <div class="match-info-header">
                                            <span class="match-time">{{ getDisplayDate(pair[1]) }}</span>
                                            <el-tag size="small" effect="dark" :type="getStatusType(pair[1].status)">{{ getStatusLabel(pair[1].status) }}</el-tag>
                                        </div>
                                        <!-- Team A -->
                                        <div class="team-row" :class="{ 'winner': isWinner(pair[1], pair[1].teamAId), 'loser': isLoser(pair[1], pair[1].teamAId) }">
                                            <div class="team-info">
                                                <div class="team-logo-placeholder" :style="{backgroundColor: isWinner(pair[1], pair[1].teamAId) ? '#0055ff' : '#444'}">
                                                    {{ getTeamName(pair[1].teamAId).substring(0,1) }}
                                                </div>
                                                <span class="team-name">{{ getTeamName(pair[1].teamAId) }}</span>
                                            </div>
                                            <div class="team-score">
                                                <span v-if="pair[1].status === '2'" class="score-num">{{ pair[1].scoreA }}</span>
                                                <el-input-number v-else v-model="pair[1].scoreA" size="small" :min="0" :controls="false" class="score-input" @change="updateScore(pair[1])"></el-input-number>
                                            </div>
                                        </div>
                                        <!-- Team B -->
                                        <div class="team-row" :class="{ 'winner': isWinner(pair[1], pair[1].teamBId), 'loser': isLoser(pair[1], pair[1].teamBId) }">
                                            <div class="team-info">
                                                <div class="team-logo-placeholder" :style="{backgroundColor: isWinner(pair[1], pair[1].teamBId) ? '#0055ff' : '#444'}">
                                                    {{ getTeamName(pair[1].teamBId) ? getTeamName(pair[1].teamBId).substring(0,1) : '?' }}
                                                </div>
                                                <span class="team-name">{{ getTeamName(pair[1].teamBId) || '轮空' }}</span>
                                            </div>
                                            <div class="team-score">
                                                <span v-if="pair[1].status === '2'" class="score-num">{{ pair[1].scoreB }}</span>
                                                <el-input-number v-else v-model="pair[1].scoreB" size="small" :min="0" :controls="false" class="score-input" @change="updateScore(pair[1])"></el-input-number>
                                            </div>
                                        </div>
                                        <div class="match-actions" v-if="pair[1].status !== '2'">
                                            <el-button type="primary" size="small" link @click="setWinner(pair[1], pair[1].teamAId)">A胜</el-button>
                                            <el-button type="primary" size="small" link @click="setWinner(pair[1], pair[1].teamBId)">B胜</el-button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
        </div>
      </div>
    </el-card>
  </div>
</template>

<script>
import { listMatch, updateMatch } from "@/api/tournament/match";
import { listTeam } from "@/api/tournament/team"; 
import request from '@/utils/request'
import { MagicStick, Refresh, ArrowRight } from '@element-plus/icons-vue'

export default {
  name: "Bracket",
  components: {
    MagicStick,
    Refresh,
    ArrowRight
  },
  data() {
    return {
      tournamentId: null,
      tournamentList: [],
      matches: [],
      teams: {}, // Cache for team names
      loading: false
    };
  },
  computed: {
    groupedMatches() {
        const groups = {};
        this.matches.forEach(match => {
            const round = match.roundName || 'Unassigned';
            if (!groups[round]) {
                groups[round] = [];
            }
            groups[round].push(match);
        });
        // Sort matches within round by ID
        for(let key in groups){
            groups[key].sort((a,b) => a.matchId - b.matchId);
        }
        return groups;
    },
    selectedTournament() {
        return this.tournamentList.find(t => t.tournamentId === this.tournamentId);
    },
    canGenerate() {
        if (!this.selectedTournament) return false;
        // 1=Registration, 2=In Progress. Support both string and number types.
        const status = this.selectedTournament.status;
        return ['1', '2', 1, 2].includes(status);
    },
    pairedMatches() {
        const pairs = {};
        for(let round in this.groupedMatches) {
            pairs[round] = [];
            const matches = this.groupedMatches[round];
            for(let i = 0; i < matches.length; i += 2) {
                if(i + 1 < matches.length) {
                    pairs[round].push([matches[i], matches[i+1]]);
                } else {
                    pairs[round].push([matches[i]]); // Orphan match (shouldn't happen in power of 2, but safe to handle)
                }
            }
        }
        return pairs;
    },
    sortedRoundKeys() {
        const roundOrder = [
            "三十二分之一",
            "十六分之一",
            "八分之一",
            "四分之一",
            "半决赛",
            "决赛"
        ];
        
        const keys = Object.keys(this.groupedMatches);
        return keys.sort((a, b) => {
             // Find indices in roundOrder
             let indexA = -1;
             let indexB = -1;
             
             for (let i = 0; i < roundOrder.length; i++) {
                 if (a.includes(roundOrder[i])) indexA = i;
                 if (b.includes(roundOrder[i])) indexB = i;
             }
             
             // If both found in predefined list, sort by list order
             if (indexA !== -1 && indexB !== -1) {
                 return indexA - indexB;
             }
             
             // If only one found, predefined comes first
             if (indexA !== -1) return -1;
             if (indexB !== -1) return 1;

             // Fallback: search for numbers
             const numA = parseInt(a.replace(/[^\d]/g, ''));
             const numB = parseInt(b.replace(/[^\d]/g, ''));
             if (!isNaN(numA) && !isNaN(numB)) return numA - numB;
             
             return a.localeCompare(b);
        });
    }
  },
  created() {
    this.getTournaments();
    this.getAllTeams(); // Should optimize to fetch only relevant teams
  },
  methods: {
    // ... (existing methods) ...
    
    getDisplayDate(match) {
        if (match.status === '2' && match.winnerId) {
            return '胜者: ' + this.getTeamName(match.winnerId);
        }
        return this.parseTime(match.matchTime, '{m}月{d}日 {h}:{i}') || '待定';
    },
    // ... (rest of methods)

    getTournaments() {
      request({
        url: '/tournament/list/list',
        method: 'get'
      }).then(response => {
        this.tournamentList = response.rows;
      });
    },
    getAllTeams() {
        // Fetch teams to display names instead of IDs
        // Assuming listTeam exists and we can get all or search
        // For simplicity, fetching all active teams
        request({
            url: '/tournament/team/list',
            method: 'get'
        }).then(res => {
            if(res.rows) {
                res.rows.forEach(t => {
                    this.teams[t.teamId] = t.teamName;
                });
            }
        });
    },
    getTeamName(id) {
        if(!id) return '';
        return this.teams[id] || 'Team ' + id;
    },
    fetchBracket() {
      if (!this.tournamentId) return;
      this.loading = true;
      // Also refresh tournament list to get latest status
      this.getTournaments(); 
      listMatch({ tournamentId: this.tournamentId }).then(response => {
        this.matches = response.rows;
        this.loading = false;
      });
    },
    handleGenerate() {
      if (!this.tournamentId) {
        this.$message.warning("请先选择赛事");
        return;
      }
      this.$confirm('是否确认生成对阵？这将初始化该赛事的赛程。', '警告', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          this.loading = true;
          request({
            url: '/tournament/match/generate/' + this.tournamentId,
            method: 'post'
          }).then(() => {
            this.$message.success("生成成功");
            this.fetchBracket();
          }).catch(() => {
            this.loading = false;
          });
        });
    },
    handleGenerateNextRound() {
      if (!this.tournamentId) {
        this.$message.warning("请先选择赛事");
        return;
      }
      this.$confirm('是否确认结算当前轮次并生成下一轮对阵？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'info'
        }).then(() => {
          this.loading = true;
          request({
            url: '/tournament/match/generateNext/' + this.tournamentId,
            method: 'post'
          }).then(() => {
            this.$message.success("下一轮生成成功");
            this.fetchBracket();
          }).catch(() => {
            this.loading = false;
          });
        });
    },
    updateScore(match) {
        updateMatch(match).then(res => {
            // this.$message.success("比分更新成功");
        });
    },
    setWinner(match, winnerId) {
        match.winnerId = winnerId;
        match.status = '2'; // Finished
        updateMatch(match).then(res => {
            this.$message.success("胜者已设置");
        });
    },
    isWinner(match, teamId) {
        return match.status === '2' && match.winnerId === teamId;
    },
    isLoser(match, teamId) {
        return match.status === '2' && match.winnerId && match.winnerId !== teamId;
    },
    getStatusType(status) {
        if (status === '0') return 'info';
        if (status === '1') return 'primary';
        if (status === '2') return 'success';
        return 'danger';
    },
    getStatusLabel(status) {
        const map = {'0': '未开始', '1': '进行中', '2': '已结束', '3': '争议'};
        return map[status] || '未知';
    }
  }
};
</script>

<style scoped>
.bracket-container {
    display: flex;
    padding: 20px; /* Reduced from 40px */
    background: #1b1b1b;
    min-height: 300px; /* Reduced from 400px */
    overflow-x: auto;
    font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', Arial, sans-serif;
}
.round-column {
    display: flex;
    flex-direction: column;
    margin-right: 40px; /* Reduced from 50px */
    min-width: 260px; /* Reduced from 280px */
    justify-content: center; /* Center matches vertically */
}
.round-title {
    text-align: center;
    font-weight: bold;
    margin-bottom: 15px; /* Reduced from 25px */
    color: #909399;
    font-size: 14px; /* Reduced from 16px */
    text-transform: uppercase;
    letter-spacing: 1px;
    border-bottom: 2px solid #333;
    padding-bottom: 8px;
}
.match-list {
    display: flex;
    flex-direction: column;
    justify-content: center; /* Changed from space-around */
    height: 100%;
    padding: 10px 0;
}

.match-pair {
    display: flex;
    flex-direction: column;
    justify-content: center;
    position: relative;
    margin: 10px 0; /* Add consistent margin */
}

.match-card-wrapper {
    margin: 5px 0; /* Reduced from 10px */
    position: relative;
    z-index: 1;
    flex: 0 0 auto;
}

/* Match Card Styles */
.match-card {
    background: #2d2d2d;
    border-radius: 4px;
    padding: 0;
    box-shadow: 0 4px 6px rgba(0,0,0,0.3);
    overflow: hidden;
    position: relative;
    transition: transform 0.2s;
    width: 100%;
}
.match-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.5);
}

.match-info-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 6px 10px; /* Reduced padding */
    background: #252525;
    border-bottom: 1px solid #333;
}
.match-time {
    color: #777;
    font-size: 10px; /* Smaller font */
}

.team-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 8px 12px; /* Reduced padding */
    background: #2d2d2d;
    border-bottom: 1px solid #333;
    transition: background 0.3s;
    height: 44px; /* Reduced from 50px */
}
.team-row:last-child {
    border-bottom: none;
}
.team-row.winner {
    background: #004dc9; /* Darker blue for background */
}
.team-row.winner .team-name {
    color: #fff;
    font-weight: bold;
    text-shadow: 0 0 5px rgba(255,255,255,0.5);
}
.team-row.loser {
    opacity: 0.5;
}

.team-info {
    display: flex;
    align-items: center;
}
.team-logo-placeholder {
    width: 20px; /* Reduced from 24px */
    height: 20px;
    border-radius: 50%;
    background: #444;
    color: #fff;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 10px;
    margin-right: 8px;
    font-weight: bold;
}
.team-name {
    color: #ddd;
    font-size: 13px; /* Reduced from 14px */
}

.team-score {
    font-weight: bold;
    color: #fff;
    font-size: 14px; /* Reduced from 16px */
    min-width: 25px;
    text-align: center;
    position: relative;
    z-index: 2;
}
.score-num {
    display: block;
    width: 100%;
}
.score-input {
    width: 40px;
}
:deep(.el-input-number .el-input__inner) {
    background: #444;
    color: #fff;
    border: none;
    text-align: center;
    padding: 0;
}

.match-actions {
    position: absolute;
    top: 0;
    right: 0;
    bottom: 0;
    left: 0;
    background: rgba(0,0,0,0.7);
    display: flex;
    justify-content: center;
    align-items: center;
    opacity: 0;
    transition: opacity 0.2s;
}
.match-card:hover .match-actions {
    opacity: 1;
}

.empty-bracket {
    text-align: center;
    color: #666;
    width: 100%;
    margin-top: 100px;
    font-size: 18px;
}

/* Horizontal line leaving each match */
.match-card-wrapper::after {
    content: '';
    position: absolute;
    right: -20px;
    top: 50%;
    width: 20px;
    height: 2px;
    background: #444;
}

.match-connector {
    flex: 0 0 40px; /* Fixed gap instead of growing */
    position: relative;
}

.connector-path {
    position: absolute;
    right: -20px;
    top: -61px; /* Center of top match (Match card is ~122px tall now) */
    bottom: -61px; /* Center of bottom match */
    width: 2px;
    background: #444;
}

/* Horizontal line leaving the connector to the next round */
.connector-path::after {
    content: '';
    position: absolute;
    top: 50%;
    right: -20px; /* Extend towards next round */
    width: 20px;
    height: 2px;
    background: #444;
}

/* Hide connectors for the last round */
.round-column:last-child .match-card-wrapper::after,
.round-column:last-child .match-connector {
    display: none;
}
</style>