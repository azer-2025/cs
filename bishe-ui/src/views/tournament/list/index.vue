<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="赛事名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入赛事名称" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="赛事状态" clearable>
          <el-option v-for="dict in b_tournament_status" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['b:tournament:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate" v-hasPermi="['b:tournament:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete" v-hasPermi="['b:tournament:remove']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Download" @click="handleExport" v-hasPermi="['b:tournament:export']">导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="tournamentList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="编号" align="center" prop="tournamentId" />
      <el-table-column label="名称" align="center" prop="name" />
      <el-table-column label="奖金池" align="center" prop="prizePool" />
      <el-table-column label="开始时间" align="center" prop="startTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.startTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束时间" align="center" prop="endTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.endTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status">
        <template #default="scope">
          <dict-tag :options="b_tournament_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="最大参赛数" align="center" prop="maxTeams" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['b:tournament:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['b:tournament:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.pageNum" v-model:limit="queryParams.pageSize" @pagination="getList" />

    <!-- Add/Edit Dialog -->
    <el-dialog :title="title" v-model="open" width="600px" append-to-body>
      <el-form ref="tournamentRef" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="名称" prop="name">
          <el-input v-model="form.name" placeholder="请输入赛事名称" />
        </el-form-item>
        <el-form-item label="描述" prop="description">
          <el-input v-model="form.description" type="textarea" placeholder="请输入描述" />
        </el-form-item>
        <el-form-item label="规则" prop="rules">
          <el-input v-model="form.rules" type="textarea" placeholder="请输入规则" />
        </el-form-item>
        <el-form-item label="奖金池" prop="prizePool">
          <el-input v-model="form.prizePool" placeholder="请输入奖金池" />
        </el-form-item>
        <el-form-item label="最大参赛数" prop="maxTeams">
          <el-input-number v-model="form.maxTeams" :min="2" label="最大参赛数" />
        </el-form-item>
        <el-form-item label="开始时间" prop="startTime">
          <el-date-picker v-model="form.startTime" type="datetime" placeholder="选择开始时间" value-format="YYYY-MM-DD HH:mm:ss" />
        </el-form-item>
        <el-form-item label="结束时间" prop="endTime">
          <el-date-picker v-model="form.endTime" type="datetime" placeholder="选择结束时间" value-format="YYYY-MM-DD HH:mm:ss" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio v-for="dict in b_tournament_status" :key="dict.value" :value="dict.value">{{ dict.label }}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="地图池" prop="mapPoolArray">
          <el-checkbox-group v-model="form.mapPoolArray">
            <el-checkbox v-for="dict in mapPoolOptions" :key="dict.dictCode" :label="dict.dictCode">{{ dict.dictLabel }}</el-checkbox>
          </el-checkbox-group>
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

<script setup name="Tournament">
import { listTournament, getTournament, delTournament, addTournament, updateTournament } from "@/api/tournament/list";
import { getDicts } from "@/api/system/dict/data";

const { proxy } = getCurrentInstance();
const { b_tournament_status } = proxy.useDict("b_tournament_status");
const mapPoolOptions = ref([]);

// Fetch Map Pool Options manually to ensure we get dictCode
getDicts("b_map_pool").then(response => {
  mapPoolOptions.value = response.data;
});

const tournamentList = ref([]);
const open = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const title = ref("");

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    name: undefined,
    status: undefined
  },
  rules: {
    name: [{ required: true, message: "名称不能为空", trigger: "blur" }],
    status: [{ required: true, message: "状态不能为空", trigger: "change" }]
  }
});

const { queryParams, form, rules } = toRefs(data);

/** Query list */
function getList() {
  loading.value = true;
  listTournament(queryParams.value).then(response => {
    tournamentList.value = response.rows;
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
    tournamentId: undefined,
    name: undefined,
    description: undefined,
    rules: undefined,
    prizePool: undefined,
    startTime: undefined,
    endTime: undefined,
    status: "0",
    maxTeams: 16,
    mapPool: undefined,
    mapPoolArray: []
  };
  proxy.resetForm("tournamentRef");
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
  ids.value = selection.map(item => item.tournamentId);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** Add button */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "新增赛事";
}

/** Update button */
function handleUpdate(row) {
  reset();
  const tournamentId = row.tournamentId || ids.value;
  getTournament(tournamentId).then(response => {
    form.value = response.data;
    
    // Normalize Map Pool to Dictionary Codes
    let rawPool = form.value.mapPool ? form.value.mapPool.split(",") : [];
    let cleanPool = new Set();
    const dictItems = mapPoolOptions.value;
    console.log("Dict Items:", dictItems);

    rawPool.forEach(map => {
        let m = map.trim();
        if (!m) return;
        
        // Check if it's already a code (number)
        if (/^\d+$/.test(m)) {
            // Validate if code exists in dict
            if (dictItems.some(d => d.dictCode == m)) {
                cleanPool.add(Number(m));
                return;
            }
        }

        // Try to match name/value to code (Legacy Support)
        let norm = m.replace(/^de_/i, '').toLowerCase();
        let match = dictItems.find(d => 
            (d.dictValue && d.dictValue.toLowerCase() === norm) || 
            (d.dictLabel && d.dictLabel.toLowerCase() === norm)
        );
        
        if (match) {
            cleanPool.add(match.dictCode);
        }
    });
    
    form.value.mapPoolArray = Array.from(cleanPool);
    open.value = true;
    title.value = "修改赛事";
  });
}

/** Submit form */
function submitForm() {
  proxy.$refs["tournamentRef"].validate(valid => {
    if (valid) {
      form.value.mapPool = form.value.mapPoolArray.join(",");
      if (form.value.tournamentId != undefined) {
        updateTournament(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addTournament(form.value).then(response => {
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
  const tournamentIds = row.tournamentId || ids.value;
  proxy.$modal.confirm('是否确认删除赛事编号为"' + tournamentIds + '"的数据项？').then(function() {
    return delTournament(tournamentIds);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("删除成功");
  }).catch(() => {});
}

/** Export button */
function handleExport() {
  proxy.download("tournament/list/export", {
    ...queryParams.value
  }, `tournament_${new Date().getTime()}.xlsx`);
}

getList();
</script>