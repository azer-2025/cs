<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="战队名称" prop="teamName">
        <el-input v-model="queryParams.teamName" placeholder="请输入战队名称" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="战队状态" clearable>
          <el-option v-for="dict in b_team_status" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['b:team:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate" v-hasPermi="['b:team:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete" v-hasPermi="['b:team:remove']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Download" @click="handleExport" v-hasPermi="['b:team:export']">导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="teamList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="编号" align="center" prop="teamId" />
      <el-table-column label="战队名称" align="center" prop="teamName" />
      <el-table-column label="队标" align="center" prop="logoUrl">
        <template #default="scope">
           <el-image v-if="scope.row.logoUrl" :src="scope.row.logoUrl" style="width: 50px; height: 50px" />
        </template>
      </el-table-column>
      <el-table-column label="队长编号" align="center" prop="captainId" />
      <el-table-column label="邀请码" align="center" prop="inviteCode" />
      <el-table-column label="状态" align="center" prop="status">
        <template #default="scope">
          <dict-tag :options="b_team_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['b:team:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['b:team:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.pageNum" v-model:limit="queryParams.pageSize" @pagination="getList" />

    <!-- Add/Edit Dialog -->
    <el-dialog :title="title" v-model="open" width="600px" append-to-body>
      <el-form ref="teamRef" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="战队名称" prop="teamName">
          <el-input v-model="form.teamName" placeholder="请输入战队名称" />
        </el-form-item>
        <el-form-item label="队长编号" prop="captainId">
          <el-input v-model="form.captainId" placeholder="请输入队长编号" />
        </el-form-item>
        <el-form-item label="邀请码" prop="inviteCode">
          <el-input v-model="form.inviteCode" placeholder="请输入邀请码" />
        </el-form-item>
        <el-form-item label="队标 URL" prop="logoUrl">
          <el-input v-model="form.logoUrl" placeholder="请输入队标 URL" />
        </el-form-item>
        <el-form-item label="描述" prop="description">
          <el-input v-model="form.description" type="textarea" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio v-for="dict in b_team_status" :key="dict.value" :value="dict.value">{{ dict.label }}</el-radio>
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

<script setup name="Team">
import { listTeam, getTeam, delTeam, addTeam, updateTeam } from "@/api/tournament/team";

const { proxy } = getCurrentInstance();
const { b_team_status } = proxy.useDict("b_team_status");

const teamList = ref([]);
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
    teamName: undefined,
    status: undefined
  },
  rules: {
    teamName: [{ required: true, message: "战队名称不能为空", trigger: "blur" }],
    captainId: [{ required: true, message: "队长编号不能为空", trigger: "blur" }]
  }
});

const { queryParams, form, rules } = toRefs(data);

/** Query list */
function getList() {
  loading.value = true;
  listTeam(queryParams.value).then(response => {
    teamList.value = response.rows;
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
    teamId: undefined,
    teamName: undefined,
    captainId: undefined,
    inviteCode: undefined,
    logoUrl: undefined,
    description: undefined,
    status: "0"
  };
  proxy.resetForm("teamRef");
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
  ids.value = selection.map(item => item.teamId);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** Add button */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "新增战队";
}

/** Update button */
function handleUpdate(row) {
  reset();
  const teamId = row.teamId || ids.value;
  getTeam(teamId).then(response => {
    form.value = response.data;
    open.value = true;
    title.value = "修改战队";
  });
}

/** Submit form */
function submitForm() {
  proxy.$refs["teamRef"].validate(valid => {
    if (valid) {
      if (form.value.teamId != undefined) {
        updateTeam(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addTeam(form.value).then(response => {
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
  const teamIds = row.teamId || ids.value;
  proxy.$modal.confirm('是否确认删除战队编号为"' + teamIds + '"的数据项？').then(function() {
    return delTeam(teamIds);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("删除成功");
  }).catch(() => {});
}

/** Export button */
function handleExport() {
  proxy.download("tournament/team/export", {
    ...queryParams.value
  }, `team_${new Date().getTime()}.xlsx`);
}

getList();
</script>