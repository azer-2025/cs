<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="赛事编号" prop="tournamentId">
        <el-input v-model="queryParams.tournamentId" placeholder="赛事编号" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="比赛状态" clearable>
          <el-option v-for="dict in b_match_status" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['b:match:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate" v-hasPermi="['b:match:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete" v-hasPermi="['b:match:remove']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Download" @click="handleExport" v-hasPermi="['b:match:export']">导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="matchList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="编号" align="center" prop="matchId" />
      <el-table-column label="赛事" align="center" prop="tournamentName" :show-overflow-tooltip="true" />
      <el-table-column label="战队A" align="center" prop="teamAName" :show-overflow-tooltip="true" />
      <el-table-column label="战队B" align="center" prop="teamBName" :show-overflow-tooltip="true" />
      <el-table-column label="比分" align="center">
        <template #default="scope">
           {{ scope.row.scoreA }} : {{ scope.row.scoreB }}
        </template>
      </el-table-column>
      <el-table-column label="地图" align="center" prop="mapName">
        <template #default="scope">
          <span>{{ formatMapName(scope.row.mapName) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status">
        <template #default="scope">
          <dict-tag :options="b_match_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="比赛时间" align="center" prop="matchTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.matchTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['b:match:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['b:match:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.pageNum" v-model:limit="queryParams.pageSize" @pagination="getList" />

    <!-- Add/Edit Dialog -->
    <el-dialog :title="title" v-model="open" width="600px" append-to-body>
      <el-form ref="matchRef" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="赛事编号" prop="tournamentId">
          <el-input v-model="form.tournamentId" placeholder="赛事编号" />
        </el-form-item>
        <el-form-item label="战队A编号" prop="teamAId">
          <el-select v-model="form.teamAId" placeholder="请选择战队A" filterable clearable>
            <el-option
              v-for="item in teamList"
              :key="item.teamId"
              :label="item.teamName + ' (' + item.teamId + ')'"
              :value="item.teamId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="战队B编号" prop="teamBId">
          <el-select v-model="form.teamBId" placeholder="请选择战队B" filterable clearable>
            <el-option
              v-for="item in teamList"
              :key="item.teamId"
              :label="item.teamName + ' (' + item.teamId + ')'"
              :value="item.teamId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="比分A" prop="scoreA">
          <el-input-number v-model="form.scoreA" :min="0" />
        </el-form-item>
        <el-form-item label="比分B" prop="scoreB">
          <el-input-number v-model="form.scoreB" :min="0" />
        </el-form-item>
        <el-form-item label="获胜方编号" prop="winnerId">
          <el-select v-model="form.winnerId" placeholder="请选择获胜方" filterable clearable>
            <el-option
              v-for="item in teamList"
              :key="item.teamId"
              :label="item.teamName + ' (' + item.teamId + ')'"
              :value="item.teamId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="比赛时间" prop="matchTime">
          <el-date-picker v-model="form.matchTime" type="datetime" placeholder="选择比赛时间" value-format="YYYY-MM-DD HH:mm:ss" />
        </el-form-item>
        <el-form-item label="回合/轮次" prop="roundName">
          <el-input v-model="form.roundName" placeholder="例如：决赛" />
        </el-form-item>
        <el-form-item label="地图名称" prop="mapName">
          <el-select v-model="form.mapName" placeholder="请选择地图" clearable>
            <el-option v-for="dict in filteredMapOptions" :key="dict.dictCode" :label="dict.dictLabel" :value="dict.dictValue" />
          </el-select>
        </el-form-item>
        <el-form-item label="证明链接" prop="proofUrl">
          <el-input v-model="form.proofUrl" placeholder="证明链接" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio v-for="dict in b_match_status" :key="dict.value" :value="dict.value">{{ dict.label }}</el-radio>
          </el-radio-group>
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确定</el-button>
          <el-button @click="cancel">取消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="Match">
import { listMatch, getMatch, delMatch, addMatch, updateMatch } from "@/api/tournament/match";
import { listTeam } from "@/api/tournament/team";
import { getTournament } from "@/api/tournament/list";
import { getDicts } from "@/api/system/dict/data";

const { proxy } = getCurrentInstance();
const { b_match_status } = proxy.useDict("b_match_status");

const matchList = ref([]);
const teamList = ref([]);
const tournamentMapPool = ref(null);
const fullMapDict = ref([]);
const open = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const title = ref("");

// Fetch full dict data for maps
getDicts("b_map_pool").then(response => {
  fullMapDict.value = response.data;
});

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    tournamentId: undefined,
    status: undefined
  },
  rules: {
    tournamentId: [{ required: true, message: "赛事编号不能为空", trigger: "blur" }]
  }
});

const { queryParams, form, rules } = toRefs(data);

/** Format Map Name */
function formatMapName(mapVal) {
  if (!mapVal) return '';
  if (!fullMapDict.value.length) return mapVal;
  
  // Try exact match with dictValue
  let match = fullMapDict.value.find(d => d.dictValue == mapVal);
  if (match) return match.dictLabel;
  
  // Try match with dictCode (if mapVal is ID)
  match = fullMapDict.value.find(d => String(d.dictCode) == String(mapVal));
  if (match) return match.dictLabel;

  // Try loose match (handle de_ prefix)
  const norm = mapVal.toLowerCase().replace(/^de_/, '');
  match = fullMapDict.value.find(d => d.dictValue.toLowerCase() == norm);
  if (match) return match.dictLabel;
  
  return mapVal;
}

/** Filtered Map Options */
const filteredMapOptions = computed(() => {
  // If dict not loaded yet, return empty list to avoid flashing wrong data
  if (!fullMapDict.value.length) return [];
  // If no tournament selected or no map pool configured, show all available maps
  if (!tournamentMapPool.value || tournamentMapPool.value === "") return fullMapDict.value;
  
  const pool = tournamentMapPool.value.split(",").map(p => p.trim()).filter(p => p);
  if (pool.length === 0) return fullMapDict.value;
  
  return fullMapDict.value.filter(dict => {
    // 1. Check ID Match (dictCode) - used by modern saves
    if (pool.includes(String(dict.dictCode))) return true;
    
    // 2. Check Name Match (dictValue/Label) - legacy support
    const val = dict.dictValue ? dict.dictValue.toLowerCase() : "";
    const label = dict.dictLabel ? dict.dictLabel.toLowerCase() : "";
    
    return pool.some(p => {
        const pLow = p.toLowerCase();
        // Support direct matches or de_ prefix discrepancies (e.g. 'de_dust2' vs 'Dust2')
        return pLow === val || pLow === label || 
               pLow === "de_" + val || val === "de_" + pLow ||
               pLow === "de_" + label || label === "de_" + pLow;
    });
  });
});

/** Watch tournamentId to fetch map pool */
watch(() => form.value.tournamentId, (newVal) => {
  if (newVal) {
    getTournament(newVal).then(response => {
      tournamentMapPool.value = (response.data && response.data.mapPool) ? response.data.mapPool : "";
    });
  } else {
    tournamentMapPool.value = "";
  }
}, { immediate: true });

/** Get Team List */
function getTeams() {
  listTeam({ pageNum: 1, pageSize: 1000 }).then(response => {
    teamList.value = response.rows;
  });
}

/** Query list */
function getList() {
  loading.value = true;
  listMatch(queryParams.value).then(response => {
    matchList.value = response.rows;
    total.value = response.total;
    loading.value = false;
  });
}

/** Cancel button */
function cancel() {
  open.value = false;
  reset();
}

/** Reset form */
function reset() {
  form.value = {
    matchId: undefined,
    tournamentId: undefined,
    teamAId: undefined,
    teamBId: undefined,
    scoreA: 0,
    scoreB: 0,
    winnerId: undefined,
    matchTime: undefined,
    status: "0",
    roundName: undefined,
    mapName: undefined,
    proofUrl: undefined
  };
  proxy.resetForm("matchRef");
}

/** Search button */
function handleQuery() {
  queryParams.value.pageNum = 1;
  getList();
}

/** Reset query */
function resetQuery() {
  proxy.resetForm("queryRef");
  handleQuery();
}

/** Selection change */
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.matchId);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** Add button */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "新增比赛";
}

/** Update button */
function handleUpdate(row) {
  reset();
  const matchId = row.matchId || ids.value;
  getMatch(matchId).then(response => {
    form.value = response.data;
    open.value = true;
    title.value = "修改比赛";
  });
}

/** Submit form */
function submitForm() {
  proxy.$refs["matchRef"].validate(valid => {
    if (valid) {
      if (form.value.matchId != undefined) {
        updateMatch(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addMatch(form.value).then(response => {
          proxy.$modal.msgSuccess("新增成功");
          open.value = false;
          getList();
        });
      }
    }
  });
}

/** Delete button */
function handleDelete(row) {
  const matchIds = row.matchId || ids.value;
  proxy.$modal.confirm('是否确认删除比赛编号为"' + matchIds + '"的数据项？').then(function() {
    return delMatch(matchIds);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("删除成功");
  }).catch(() => {});
}

/** Export button */
function handleExport() {
  proxy.download("tournament/match/export", {
    ...queryParams.value
  }, `match_${new Date().getTime()}.xlsx`);
}

getList();
getTeams();
</script>