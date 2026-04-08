<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="用户名" prop="username">
        <el-input v-model="queryParams.username" placeholder="请输入用户名" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="真实姓名" prop="realName">
        <el-input v-model="queryParams.realName" placeholder="请输入真实姓名" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['b:frontuser:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate" v-hasPermi="['b:frontuser:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete" v-hasPermi="['b:frontuser:remove']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Download" @click="handleExport" v-hasPermi="['b:frontuser:export']">导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="frontUserList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="用户编号" align="center" prop="userId" />
      <el-table-column label="用户名" align="center" prop="username" />
      <el-table-column label="真实姓名" align="center" prop="realName" />
      <el-table-column label="Steam ID" align="center" prop="steamId" />
      <el-table-column label="战队编号" align="center" prop="teamId" />
      <el-table-column label="是否队长" align="center" prop="isCaptain">
         <template #default="scope">
            <span>{{ scope.row.isCaptain == '1' ? '是' : '否' }}</span>
         </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status">
          <template #default="scope">
            <span>{{ scope.row.status == '0' ? '正常' : '封禁' }}</span>
         </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['b:frontuser:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['b:frontuser:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.pageNum" v-model:limit="queryParams.pageSize" @pagination="getList" />

    <!-- Add/Edit Dialog -->
    <el-dialog :title="title" v-model="open" width="600px" append-to-body>
      <el-form ref="frontUserRef" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="用户名" prop="username">
          <el-input v-model="form.username" placeholder="请输入用户名" />
        </el-form-item>
        <el-form-item label="密码" prop="password">
          <el-input v-model="form.password" placeholder="请输入密码" type="password" />
        </el-form-item>
        <el-form-item label="真实姓名" prop="realName">
          <el-input v-model="form.realName" placeholder="请输入真实姓名" />
        </el-form-item>
        <el-form-item label="Steam ID" prop="steamId">
          <el-input v-model="form.steamId" placeholder="Steam ID" />
        </el-form-item>
        <el-form-item label="手机号码" prop="phonenumber">
          <el-input v-model="form.phonenumber" placeholder="请输入手机号码" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
           <el-radio-group v-model="form.status">
             <el-radio label="0">正常</el-radio>
             <el-radio label="1">封禁</el-radio>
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

<script setup name="FrontUser">
import { listFrontUser, getFrontUser, delFrontUser, addFrontUser, updateFrontUser } from "@/api/tournament/frontuser";

const { proxy } = getCurrentInstance();

const frontUserList = ref([]);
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
    username: undefined,
    realName: undefined
  },
  rules: {
    username: [{ required: true, message: "用户名不能为空", trigger: "blur" }]
  }
});

const { queryParams, form, rules } = toRefs(data);

/** Query list */
function getList() {
  loading.value = true;
  listFrontUser(queryParams.value).then(response => {
    frontUserList.value = response.rows;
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
    userId: undefined,
    username: undefined,
    password: undefined,
    realName: undefined,
    steamId: undefined,
    teamId: undefined,
    isCaptain: "0",
    email: undefined,
    phonenumber: undefined,
    avatar: undefined,
    status: "0"
  };
  proxy.resetForm("frontUserRef");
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
  ids.value = selection.map(item => item.userId);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** Add button */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "添加用户";
}

/** Update button */
function handleUpdate(row) {
  reset();
  const userId = row.userId || ids.value;
  getFrontUser(userId).then(response => {
    form.value = response.data;
    open.value = true;
    title.value = "修改用户";
  });
}

/** Submit form */
function submitForm() {
  proxy.$refs["frontUserRef"].validate(valid => {
    if (valid) {
      if (form.value.userId != undefined) {
        updateFrontUser(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addFrontUser(form.value).then(response => {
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
  const userIds = row.userId || ids.value;
  proxy.$modal.confirm('是否确认删除用户编号为"' + userIds + '"的数据项？').then(function() {
    return delFrontUser(userIds);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("删除成功");
  }).catch(() => {});
}

/** Export button */
function handleExport() {
  proxy.download("tournament/frontuser/export", {
    ...queryParams.value
  }, `frontuser_${new Date().getTime()}.xlsx`);
}

getList();
</script>