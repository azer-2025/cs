<template>
  <div class="app-container home">
    <el-row :gutter="20">
      <el-col :sm="24" :lg="12" style="padding-left: 20px">
        <h2>CSGO 赛事管理系统</h2>
        <p>
          致力于打造最专业的电子竞技赛事管理平台。提供赛事举办、战队管理、赛程安排、实时BP及数据统计的一站式解决方案。
        </p>
        <p>
          <b>当前版本:</b> <span>v{{ version }}</span>
        </p>
      </el-col>

      <el-col :sm="24" :lg="12" style="padding-left: 50px">
        <el-row>
          <el-col :span="12">
            <h2>技术选型</h2>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="6">
            <h4>后端技术</h4>
            <ul>
              <li>SpringBoot</li>
              <li>MyBatis-Plus</li>
              <li>Druid</li>
              <li>Fastjson2</li>
            </ul>
          </el-col>
          <el-col :span="6">
            <h4>前端技术</h4>
            <ul>
              <li>Vue 3</li>
              <li>Element Plus</li>
              <li>ECharts</li>
              <li>Axios</li>
            </ul>
          </el-col>
        </el-row>
      </el-col>
    </el-row>

    <el-divider />

    <!-- Statistical Cards -->
    <el-row :gutter="20" class="stat-row">
      <el-col :xs="24" :sm="12" :md="6">
        <el-card shadow="hover" class="stat-card">
          <template #header>
            <div class="card-header">
              <span>赛事总数</span>
              <el-tag type="success">Total</el-tag>
            </div>
          </template>
          <div class="stat-value">{{ stats.tournaments }}</div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card shadow="hover" class="stat-card">
          <template #header>
            <div class="card-header">
              <span>注册战队</span>
              <el-tag type="primary">Teams</el-tag>
            </div>
          </template>
          <div class="stat-value">{{ stats.teams }}</div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card shadow="hover" class="stat-card">
          <template #header>
            <div class="card-header">
              <span>总场次</span>
              <el-tag type="warning">Matches</el-tag>
            </div>
          </template>
          <div class="stat-value">{{ stats.matches }}</div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="12" :md="6">
        <el-card shadow="hover" class="stat-card">
          <template #header>
            <div class="card-header">
              <span>注册用户</span>
              <el-tag type="danger">Users</el-tag>
            </div>
          </template>
          <div class="stat-value">{{ stats.users }}</div>
        </el-card>
      </el-col>
    </el-row>

    <!-- Charts -->
    <el-row :gutter="20" style="margin-top: 20px;">
      <el-col :xs="24" :sm="24" :lg="16">
        <el-card shadow="hover">
          <template #header>
            <div class="card-header">
              <span>近期比赛活跃度</span>
            </div>
          </template>
          <div ref="lineChartRef" style="height: 350px;"></div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :lg="8">
        <el-card shadow="hover">
          <template #header>
            <div class="card-header">
              <span>地图 BP 热度</span>
            </div>
          </template>
          <div ref="pieChartRef" style="height: 350px;"></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup name="Index">
import { ref, onMounted, reactive } from 'vue';
import * as echarts from 'echarts';
import { listTournament } from "@/api/tournament/list";
import { listTeam } from "@/api/tournament/team";
import { listMatch } from "@/api/tournament/match";
import { listFrontUser } from "@/api/tournament/frontuser";

const version = ref('3.9.1');
const lineChartRef = ref(null);
const pieChartRef = ref(null);

const stats = reactive({
  tournaments: 0,
  teams: 0,
  matches: 0,
  users: 0
});

// Mock Data for Charts
const lineChartOption = {
  tooltip: { trigger: 'axis' },
  grid: { left: '3%', right: '4%', bottom: '3%', containLabel: true },
  xAxis: {
    type: 'category',
    boundaryGap: false,
    data: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
  },
  yAxis: { type: 'value' },
  series: [
    {
      name: 'Matches',
      type: 'line',
      smooth: true,
      data: [5, 12, 8, 15, 20, 25, 18],
      itemStyle: { color: '#409EFF' },
      areaStyle: {
        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: 'rgba(64, 158, 255, 0.5)' },
          { offset: 1, color: 'rgba(64, 158, 255, 0.1)' }
        ])
      }
    }
  ]
};

const pieChartOption = {
  tooltip: { trigger: 'item' },
  legend: { top: '5%', left: 'center' },
  series: [
    {
      name: 'Map Pick Rate',
      type: 'pie',
      radius: ['40%', '70%'],
      avoidLabelOverlap: false,
      itemStyle: {
        borderRadius: 10,
        borderColor: '#fff',
        borderWidth: 2
      },
      label: { show: false, position: 'center' },
      emphasis: {
        label: { show: true, fontSize: 20, fontWeight: 'bold' }
      },
      labelLine: { show: false },
      data: [
        { value: 1048, name: 'Mirage' },
        { value: 735, name: 'Inferno' },
        { value: 580, name: 'Dust2' },
        { value: 484, name: 'Nuke' },
        { value: 300, name: 'Overpass' }
      ]
    }
  ]
};

function initCharts() {
  const lineChart = echarts.init(lineChartRef.value);
  lineChart.setOption(lineChartOption);

  const pieChart = echarts.init(pieChartRef.value);
  pieChart.setOption(pieChartOption);

  window.addEventListener('resize', () => {
    lineChart.resize();
    pieChart.resize();
  });
}

function fetchStats() {
  listTournament({ pageNum: 1, pageSize: 1 }).then(res => {
    stats.tournaments = res.total;
  });
  listTeam({ pageNum: 1, pageSize: 1 }).then(res => {
    stats.teams = res.total;
  });
  listMatch({ pageNum: 1, pageSize: 1 }).then(res => {
    stats.matches = res.total;
  });
  listFrontUser({ pageNum: 1, pageSize: 1 }).then(res => {
    stats.users = res.total;
  });
}

onMounted(() => {
  initCharts();
  fetchStats();
});
</script>

<style scoped lang="scss">
.home {
  font-family: "open sans", "Helvetica Neue", Helvetica, Arial, sans-serif;
  overflow-x: hidden;

  h2 {
    font-weight: 700;
    margin-bottom: 10px;
  }
  
  ul {
    list-style-type: none;
    padding: 0;
    li {
      margin-bottom: 5px;
    }
  }

  .stat-row {
    margin-top: 20px;
  }

  .stat-card {
    .card-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    .stat-value {
      font-size: 32px;
      font-weight: 900;
      color: #303133;
      text-align: center;
      padding: 10px 0;
    }
  }
}
</style>