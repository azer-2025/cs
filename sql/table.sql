-- ----------------------------
-- 1、部门表
-- ----------------------------
drop table if exists sys_dept;
create table sys_dept (
  dept_id           bigint(20)      not null auto_increment    comment '部门id',
  parent_id         bigint(20)      default 0                  comment '父部门id',
  ancestors         varchar(50)     default ''                 comment '祖级列表',
  dept_name         varchar(30)     default ''                 comment '部门名称',
  order_num         int(4)          default 0                  comment '显示顺序',
  leader            varchar(20)     default null               comment '负责人',
  phone             varchar(11)     default null               comment '联系电话',
  email             varchar(50)     default null               comment '邮箱',
  status            char(1)         default '0'                comment '部门状态（0正常 1停用）',
  del_flag          char(1)         default '0'                comment '删除标志（0代表存在 2代表删除）',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time 	    datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  primary key (dept_id)
) engine=innodb auto_increment=200 comment = '部门表';

-- ----------------------------
-- 初始化-部门表数据
-- ----------------------------
insert into sys_dept values(100,  0,   '0',          '若依科技',   0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(101,  100, '0,100',      '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(102,  100, '0,100',      '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(103,  101, '0,100,101',  '研发部门',   1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(104,  101, '0,100,101',  '市场部门',   2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(105,  101, '0,100,101',  '测试部门',   3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(106,  101, '0,100,101',  '财务部门',   4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(107,  101, '0,100,101',  '运维部门',   5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(108,  102, '0,100,102',  '市场部门',   1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(109,  102, '0,100,102',  '财务部门',   2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);


-- ----------------------------
-- 2、用户信息表
-- ----------------------------
drop table if exists sys_user;
create table sys_user (
  user_id           bigint(20)      not null auto_increment    comment '用户ID',
  dept_id           bigint(20)      default null               comment '部门ID',
  user_name         varchar(30)     not null                   comment '用户账号',
  nick_name         varchar(30)     not null                   comment '用户昵称',
  user_type         varchar(2)      default '00'               comment '用户类型（00系统用户）',
  email             varchar(50)     default ''                 comment '用户邮箱',
  phonenumber       varchar(11)     default ''                 comment '手机号码',
  sex               char(1)         default '0'                comment '用户性别（0男 1女 2未知）',
  avatar            varchar(100)    default ''                 comment '头像地址',
  password          varchar(100)    default ''                 comment '密码',
  status            char(1)         default '0'                comment '账号状态（0正常 1停用）',
  del_flag          char(1)         default '0'                comment '删除标志（0代表存在 2代表删除）',
  login_ip          varchar(128)    default ''                 comment '最后登录IP',
  login_date        datetime                                   comment '最后登录时间',
  pwd_update_date   datetime                                   comment '密码最后更新时间',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time       datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(500)    default null               comment '备注',
  primary key (user_id)
) engine=innodb auto_increment=100 comment = '用户信息表';

-- ----------------------------
-- 初始化-用户信息表数据
-- ----------------------------
insert into sys_user values(1,  103, 'admin', 'admin', '00', 'admin@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', sysdate(), sysdate(), 'admin', sysdate(), '', null, '管理员');
insert into sys_user values(2,  105, 'ry',    'admin', '00', 'admin@qq.com',  '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', sysdate(), sysdate(), 'admin', sysdate(), '', null, '测试员');


-- ----------------------------
-- 3、岗位信息表
-- ----------------------------
drop table if exists sys_post;
create table sys_post
(
  post_id       bigint(20)      not null auto_increment    comment '岗位ID',
  post_code     varchar(64)     not null                   comment '岗位编码',
  post_name     varchar(50)     not null                   comment '岗位名称',
  post_sort     int(4)          not null                   comment '显示顺序',
  status        char(1)         not null                   comment '状态（0正常 1停用）',
  create_by     varchar(64)     default ''                 comment '创建者',
  create_time   datetime                                   comment '创建时间',
  update_by     varchar(64)     default ''			       comment '更新者',
  update_time   datetime                                   comment '更新时间',
  remark        varchar(500)    default null               comment '备注',
  primary key (post_id)
) engine=innodb comment = '岗位信息表';

-- ----------------------------
-- 初始化-岗位信息表数据
-- ----------------------------
insert into sys_post values(1, 'ceo',  '董事长',    1, '0', 'admin', sysdate(), '', null, '');
insert into sys_post values(2, 'se',   '项目经理',  2, '0', 'admin', sysdate(), '', null, '');
insert into sys_post values(3, 'hr',   '人力资源',  3, '0', 'admin', sysdate(), '', null, '');
insert into sys_post values(4, 'user', '普通员工',  4, '0', 'admin', sysdate(), '', null, '');


-- ----------------------------
-- 4、角色信息表
-- ----------------------------
drop table if exists sys_role;
create table sys_role (
  role_id              bigint(20)      not null auto_increment    comment '角色ID',
  role_name            varchar(30)     not null                   comment '角色名称',
  role_key             varchar(100)    not null                   comment '角色权限字符串',
  role_sort            int(4)          not null                   comment '显示顺序',
  data_scope           char(1)         default '1'                comment '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  menu_check_strictly  tinyint(1)      default 1                  comment '菜单树选择项是否关联显示',
  dept_check_strictly  tinyint(1)      default 1                  comment '部门树选择项是否关联显示',
  status               char(1)         not null                   comment '角色状态（0正常 1停用）',
  del_flag             char(1)         default '0'                comment '删除标志（0代表存在 2代表删除）',
  create_by            varchar(64)     default ''                 comment '创建者',
  create_time          datetime                                   comment '创建时间',
  update_by            varchar(64)     default ''                 comment '更新者',
  update_time          datetime                                   comment '更新时间',
  remark               varchar(500)    default null               comment '备注',
  primary key (role_id)
) engine=innodb auto_increment=100 comment = '角色信息表';

-- ----------------------------
-- 初始化-角色信息表数据
-- ----------------------------
insert into sys_role values('1', '超级管理员',  'admin',  1, 1, 1, 1, '0', '0', 'admin', sysdate(), '', null, '超级管理员');
insert into sys_role values('2', '普通角色',    'common', 2, 2, 1, 1, '0', '0', 'admin', sysdate(), '', null, '普通角色');


-- ----------------------------
-- 5、菜单权限表
-- ----------------------------
drop table if exists sys_menu;
create table sys_menu (
  menu_id           bigint(20)      not null auto_increment    comment '菜单ID',
  menu_name         varchar(50)     not null                   comment '菜单名称',
  parent_id         bigint(20)      default 0                  comment '父菜单ID',
  order_num         int(4)          default 0                  comment '显示顺序',
  path              varchar(200)    default ''                 comment '路由地址',
  component         varchar(255)    default null               comment '组件路径',
  query             varchar(255)    default null               comment '路由参数',
  route_name        varchar(50)     default ''                 comment '路由名称',
  is_frame          int(1)          default 1                  comment '是否为外链（0是 1否）',
  is_cache          int(1)          default 0                  comment '是否缓存（0缓存 1不缓存）',
  menu_type         char(1)         default ''                 comment '菜单类型（M目录 C菜单 F按钮）',
  visible           char(1)         default 0                  comment '菜单状态（0显示 1隐藏）',
  status            char(1)         default 0                  comment '菜单状态（0正常 1停用）',
  perms             varchar(100)    default null               comment '权限标识',
  icon              varchar(100)    default '#'                comment '菜单图标',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time       datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(500)    default ''                 comment '备注',
  primary key (menu_id)
) engine=innodb auto_increment=2000 comment = '菜单权限表';

-- ----------------------------
-- 初始化-菜单信息表数据
-- ----------------------------
-- 一级菜单
insert into sys_menu values('1', '系统管理', '0', '1', 'system',           null, '', '', 1, 0, 'M', '0', '0', '', 'system',   'admin', sysdate(), '', null, '系统管理目录');
insert into sys_menu values('2', '系统监控', '0', '2', 'monitor',          null, '', '', 1, 0, 'M', '0', '0', '', 'monitor',  'admin', sysdate(), '', null, '系统监控目录');
# insert into sys_menu values('3', '系统工具', '0', '3', 'tool',             null, '', '', 1, 0, 'M', '0', '0', '', 'tool',     'admin', sysdate(), '', null, '系统工具目录');
-- 二级菜单
insert into sys_menu values('100',  '用户管理', '1',   '1', 'user',       'system/user/index',        '', '', 1, 0, 'C', '0', '0', 'system:user:list',        'user',          'admin', sysdate(), '', null, '用户管理菜单');
insert into sys_menu values('101',  '角色管理', '1',   '2', 'role',       'system/role/index',        '', '', 1, 0, 'C', '0', '0', 'system:role:list',        'peoples',       'admin', sysdate(), '', null, '角色管理菜单');
insert into sys_menu values('102',  '菜单管理', '1',   '3', 'menu',       'system/menu/index',        '', '', 1, 0, 'C', '0', '0', 'system:menu:list',        'tree-table',    'admin', sysdate(), '', null, '菜单管理菜单');
# insert into sys_menu values('103',  '部门管理', '1',   '4', 'dept',       'system/dept/index',        '', '', 1, 0, 'C', '0', '0', 'system:dept:list',        'tree',          'admin', sysdate(), '', null, '部门管理菜单');
# insert into sys_menu values('104',  '岗位管理', '1',   '5', 'post',       'system/post/index',        '', '', 1, 0, 'C', '0', '0', 'system:post:list',        'post',          'admin', sysdate(), '', null, '岗位管理菜单');
insert into sys_menu values('105',  '字典管理', '1',   '6', 'dict',       'system/dict/index',        '', '', 1, 0, 'C', '0', '0', 'system:dict:list',        'dict',          'admin', sysdate(), '', null, '字典管理菜单');
insert into sys_menu values('106',  '参数设置', '1',   '7', 'config',     'system/config/index',      '', '', 1, 0, 'C', '0', '0', 'system:config:list',      'edit',          'admin', sysdate(), '', null, '参数设置菜单');
insert into sys_menu values('107',  '通知公告', '1',   '8', 'notice',     'system/notice/index',      '', '', 1, 0, 'C', '0', '0', 'system:notice:list',      'message',       'admin', sysdate(), '', null, '通知公告菜单');
insert into sys_menu values('108',  '日志管理', '1',   '9', 'log',        '',                         '', '', 1, 0, 'M', '0', '0', '',                        'log',           'admin', sysdate(), '', null, '日志管理菜单');
insert into sys_menu values('109',  '在线用户', '2',   '1', 'online',     'monitor/online/index',     '', '', 1, 0, 'C', '0', '0', 'monitor:online:list',     'online',        'admin', sysdate(), '', null, '在线用户菜单');
insert into sys_menu values('110',  '定时任务', '2',   '2', 'job',        'monitor/job/index',        '', '', 1, 0, 'C', '0', '0', 'monitor:job:list',        'job',           'admin', sysdate(), '', null, '定时任务菜单');
insert into sys_menu values('111',  '数据监控', '2',   '3', 'druid',      'monitor/druid/index',      '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list',      'druid',         'admin', sysdate(), '', null, '数据监控菜单');
insert into sys_menu values('112',  '服务监控', '2',   '4', 'server',     'monitor/server/index',     '', '', 1, 0, 'C', '0', '0', 'monitor:server:list',     'server',        'admin', sysdate(), '', null, '服务监控菜单');
insert into sys_menu values('113',  '缓存监控', '2',   '5', 'cache',      'monitor/cache/index',      '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list',      'redis',         'admin', sysdate(), '', null, '缓存监控菜单');
insert into sys_menu values('114',  '缓存列表', '2',   '6', 'cacheList',  'monitor/cache/list',       '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list',      'redis-list',    'admin', sysdate(), '', null, '缓存列表菜单');
insert into sys_menu values('115',  '表单构建', '3',   '1', 'build',      'tool/build/index',         '', '', 1, 0, 'C', '0', '0', 'tool:build:list',         'build',         'admin', sysdate(), '', null, '表单构建菜单');
insert into sys_menu values('116',  '代码生成', '3',   '2', 'gen',        'tool/gen/index',           '', '', 1, 0, 'C', '0', '0', 'tool:gen:list',           'code',          'admin', sysdate(), '', null, '代码生成菜单');
insert into sys_menu values('117',  '系统接口', '3',   '3', 'swagger',    'tool/swagger/index',       '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list',       'swagger',       'admin', sysdate(), '', null, '系统接口菜单');
-- 三级菜单
insert into sys_menu values('500',  '操作日志', '108', '1', 'operlog',    'monitor/operlog/index',    '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list',    'form',          'admin', sysdate(), '', null, '操作日志菜单');
insert into sys_menu values('501',  '登录日志', '108', '2', 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor',    'admin', sysdate(), '', null, '登录日志菜单');
-- 用户管理按钮
insert into sys_menu values('1000', '用户查询', '100', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1001', '用户新增', '100', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1002', '用户修改', '100', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1003', '用户删除', '100', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1004', '用户导出', '100', '5',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1005', '用户导入', '100', '6',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1006', '重置密码', '100', '7',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd',       '#', 'admin', sysdate(), '', null, '');
-- 角色管理按钮
insert into sys_menu values('1007', '角色查询', '101', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1008', '角色新增', '101', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1009', '角色修改', '101', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1010', '角色删除', '101', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1011', '角色导出', '101', '5',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export',         '#', 'admin', sysdate(), '', null, '');
-- 菜单管理按钮
insert into sys_menu values('1012', '菜单查询', '102', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1013', '菜单新增', '102', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1014', '菜单修改', '102', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1015', '菜单删除', '102', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove',         '#', 'admin', sysdate(), '', null, '');
-- 部门管理按钮
insert into sys_menu values('1016', '部门查询', '103', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1017', '部门新增', '103', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1018', '部门修改', '103', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1019', '部门删除', '103', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove',         '#', 'admin', sysdate(), '', null, '');
-- 岗位管理按钮
insert into sys_menu values('1020', '岗位查询', '104', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1021', '岗位新增', '104', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1022', '岗位修改', '104', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1023', '岗位删除', '104', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1024', '岗位导出', '104', '5',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export',         '#', 'admin', sysdate(), '', null, '');
-- 字典管理按钮
insert into sys_menu values('1025', '字典查询', '105', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1026', '字典新增', '105', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1027', '字典修改', '105', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1028', '字典删除', '105', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1029', '字典导出', '105', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export',         '#', 'admin', sysdate(), '', null, '');
-- 参数设置按钮
insert into sys_menu values('1030', '参数查询', '106', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query',        '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1031', '参数新增', '106', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1032', '参数修改', '106', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1033', '参数删除', '106', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove',       '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1034', '参数导出', '106', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export',       '#', 'admin', sysdate(), '', null, '');
-- 通知公告按钮
insert into sys_menu values('1035', '公告查询', '107', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query',        '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1036', '公告新增', '107', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1037', '公告修改', '107', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1038', '公告删除', '107', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove',       '#', 'admin', sysdate(), '', null, '');
-- 操作日志按钮
insert into sys_menu values('1039', '操作查询', '500', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query',      '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1040', '操作删除', '500', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove',     '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1041', '日志导出', '500', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export',     '#', 'admin', sysdate(), '', null, '');
-- 登录日志按钮
insert into sys_menu values('1042', '登录查询', '501', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query',   '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1043', '登录删除', '501', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove',  '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1044', '日志导出', '501', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export',  '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1045', '账户解锁', '501', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock',  '#', 'admin', sysdate(), '', null, '');
-- 在线用户按钮
insert into sys_menu values('1046', '在线查询', '109', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query',       '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1047', '批量强退', '109', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1048', '单条强退', '109', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', sysdate(), '', null, '');
-- 定时任务按钮
insert into sys_menu values('1049', '任务查询', '110', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1050', '任务新增', '110', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1051', '任务修改', '110', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1052', '任务删除', '110', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1053', '状态修改', '110', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus',   '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1054', '任务导出', '110', '6', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export',         '#', 'admin', sysdate(), '', null, '');
# -- 代码生成按钮
# insert into sys_menu values('1055', '生成查询', '116', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query',             '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1056', '生成修改', '116', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit',              '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1057', '生成删除', '116', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove',            '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1058', '导入代码', '116', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import',            '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1059', '预览代码', '116', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview',           '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1060', '生成代码', '116', '6', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code',              '#', 'admin', sysdate(), '', null, '');


-- ----------------------------
-- 6、用户和角色关联表  用户N-1角色
-- ----------------------------
drop table if exists sys_user_role;
create table sys_user_role (
  user_id   bigint(20) not null comment '用户ID',
  role_id   bigint(20) not null comment '角色ID',
  primary key(user_id, role_id)
) engine=innodb comment = '用户和角色关联表';

-- ----------------------------
-- 初始化-用户和角色关联表数据
-- ----------------------------
insert into sys_user_role values ('1', '1');
insert into sys_user_role values ('2', '2');


-- ----------------------------
-- 7、角色和菜单关联表  角色1-N菜单
-- ----------------------------
drop table if exists sys_role_menu;
create table sys_role_menu (
  role_id   bigint(20) not null comment '角色ID',
  menu_id   bigint(20) not null comment '菜单ID',
  primary key(role_id, menu_id)
) engine=innodb comment = '角色和菜单关联表';

-- ----------------------------
-- 初始化-角色和菜单关联表数据
-- ----------------------------
insert into sys_role_menu values ('2', '1');
insert into sys_role_menu values ('2', '2');
insert into sys_role_menu values ('2', '3');
insert into sys_role_menu values ('2', '4');
insert into sys_role_menu values ('2', '100');
insert into sys_role_menu values ('2', '101');
insert into sys_role_menu values ('2', '102');
insert into sys_role_menu values ('2', '103');
insert into sys_role_menu values ('2', '104');
insert into sys_role_menu values ('2', '105');
insert into sys_role_menu values ('2', '106');
insert into sys_role_menu values ('2', '107');
insert into sys_role_menu values ('2', '108');
insert into sys_role_menu values ('2', '109');
insert into sys_role_menu values ('2', '110');
insert into sys_role_menu values ('2', '111');
insert into sys_role_menu values ('2', '112');
insert into sys_role_menu values ('2', '113');
insert into sys_role_menu values ('2', '114');
insert into sys_role_menu values ('2', '115');
insert into sys_role_menu values ('2', '116');
insert into sys_role_menu values ('2', '117');
insert into sys_role_menu values ('2', '500');
insert into sys_role_menu values ('2', '501');
insert into sys_role_menu values ('2', '1000');
insert into sys_role_menu values ('2', '1001');
insert into sys_role_menu values ('2', '1002');
insert into sys_role_menu values ('2', '1003');
insert into sys_role_menu values ('2', '1004');
insert into sys_role_menu values ('2', '1005');
insert into sys_role_menu values ('2', '1006');
insert into sys_role_menu values ('2', '1007');
insert into sys_role_menu values ('2', '1008');
insert into sys_role_menu values ('2', '1009');
insert into sys_role_menu values ('2', '1010');
insert into sys_role_menu values ('2', '1011');
insert into sys_role_menu values ('2', '1012');
insert into sys_role_menu values ('2', '1013');
insert into sys_role_menu values ('2', '1014');
insert into sys_role_menu values ('2', '1015');
insert into sys_role_menu values ('2', '1016');
insert into sys_role_menu values ('2', '1017');
insert into sys_role_menu values ('2', '1018');
insert into sys_role_menu values ('2', '1019');
insert into sys_role_menu values ('2', '1020');
insert into sys_role_menu values ('2', '1021');
insert into sys_role_menu values ('2', '1022');
insert into sys_role_menu values ('2', '1023');
insert into sys_role_menu values ('2', '1024');
insert into sys_role_menu values ('2', '1025');
insert into sys_role_menu values ('2', '1026');
insert into sys_role_menu values ('2', '1027');
insert into sys_role_menu values ('2', '1028');
insert into sys_role_menu values ('2', '1029');
insert into sys_role_menu values ('2', '1030');
insert into sys_role_menu values ('2', '1031');
insert into sys_role_menu values ('2', '1032');
insert into sys_role_menu values ('2', '1033');
insert into sys_role_menu values ('2', '1034');
insert into sys_role_menu values ('2', '1035');
insert into sys_role_menu values ('2', '1036');
insert into sys_role_menu values ('2', '1037');
insert into sys_role_menu values ('2', '1038');
insert into sys_role_menu values ('2', '1039');
insert into sys_role_menu values ('2', '1040');
insert into sys_role_menu values ('2', '1041');
insert into sys_role_menu values ('2', '1042');
insert into sys_role_menu values ('2', '1043');
insert into sys_role_menu values ('2', '1044');
insert into sys_role_menu values ('2', '1045');
insert into sys_role_menu values ('2', '1046');
insert into sys_role_menu values ('2', '1047');
insert into sys_role_menu values ('2', '1048');
insert into sys_role_menu values ('2', '1049');
insert into sys_role_menu values ('2', '1050');
insert into sys_role_menu values ('2', '1051');
insert into sys_role_menu values ('2', '1052');
insert into sys_role_menu values ('2', '1053');
insert into sys_role_menu values ('2', '1054');
insert into sys_role_menu values ('2', '1055');
insert into sys_role_menu values ('2', '1056');
insert into sys_role_menu values ('2', '1057');
insert into sys_role_menu values ('2', '1058');
insert into sys_role_menu values ('2', '1059');
insert into sys_role_menu values ('2', '1060');

-- ----------------------------
-- 8、角色和部门关联表  角色1-N部门
-- ----------------------------
drop table if exists sys_role_dept;
create table sys_role_dept (
  role_id   bigint(20) not null comment '角色ID',
  dept_id   bigint(20) not null comment '部门ID',
  primary key(role_id, dept_id)
) engine=innodb comment = '角色和部门关联表';

-- ----------------------------
-- 初始化-角色和部门关联表数据
-- ----------------------------
insert into sys_role_dept values ('2', '100');
insert into sys_role_dept values ('2', '101');
insert into sys_role_dept values ('2', '105');


-- ----------------------------
-- 9、用户与岗位关联表  用户1-N岗位
-- ----------------------------
drop table if exists sys_user_post;
create table sys_user_post
(
  user_id   bigint(20) not null comment '用户ID',
  post_id   bigint(20) not null comment '岗位ID',
  primary key (user_id, post_id)
) engine=innodb comment = '用户与岗位关联表';

-- ----------------------------
-- 初始化-用户与岗位关联表数据
-- ----------------------------
insert into sys_user_post values ('1', '1');
insert into sys_user_post values ('2', '2');


-- ----------------------------
-- 10、操作日志记录
-- ----------------------------
drop table if exists sys_oper_log;
create table sys_oper_log (
  oper_id           bigint(20)      not null auto_increment    comment '日志主键',
  title             varchar(50)     default ''                 comment '模块标题',
  business_type     int(2)          default 0                  comment '业务类型（0其它 1新增 2修改 3删除）',
  method            varchar(200)    default ''                 comment '方法名称',
  request_method    varchar(10)     default ''                 comment '请求方式',
  operator_type     int(1)          default 0                  comment '操作类别（0其它 1后台用户 2手机端用户）',
  oper_name         varchar(50)     default ''                 comment '操作人员',
  dept_name         varchar(50)     default ''                 comment '部门名称',
  oper_url          varchar(255)    default ''                 comment '请求URL',
  oper_ip           varchar(128)    default ''                 comment '主机地址',
  oper_location     varchar(255)    default ''                 comment '操作地点',
  oper_param        varchar(2000)   default ''                 comment '请求参数',
  json_result       varchar(2000)   default ''                 comment '返回参数',
  status            int(1)          default 0                  comment '操作状态（0正常 1异常）',
  error_msg         varchar(2000)   default ''                 comment '错误消息',
  oper_time         datetime                                   comment '操作时间',
  cost_time         bigint(20)      default 0                  comment '消耗时间',
  primary key (oper_id),
  key idx_sys_oper_log_bt (business_type),
  key idx_sys_oper_log_s  (status),
  key idx_sys_oper_log_ot (oper_time)
) engine=innodb auto_increment=100 comment = '操作日志记录';


-- ----------------------------
-- 11、字典类型表
-- ----------------------------
drop table if exists sys_dict_type;
create table sys_dict_type
(
  dict_id          bigint(20)      not null auto_increment    comment '字典主键',
  dict_name        varchar(100)    default ''                 comment '字典名称',
  dict_type        varchar(100)    default ''                 comment '字典类型',
  status           char(1)         default '0'                comment '状态（0正常 1停用）',
  create_by        varchar(64)     default ''                 comment '创建者',
  create_time      datetime                                   comment '创建时间',
  update_by        varchar(64)     default ''                 comment '更新者',
  update_time      datetime                                   comment '更新时间',
  remark           varchar(500)    default null               comment '备注',
  primary key (dict_id),
  unique (dict_type)
) engine=innodb auto_increment=100 comment = '字典类型表';

insert into sys_dict_type values(1,  '用户性别', 'sys_user_sex',        '0', 'admin', sysdate(), '', null, '用户性别列表');
insert into sys_dict_type values(2,  '菜单状态', 'sys_show_hide',       '0', 'admin', sysdate(), '', null, '菜单状态列表');
insert into sys_dict_type values(3,  '系统开关', 'sys_normal_disable',  '0', 'admin', sysdate(), '', null, '系统开关列表');
insert into sys_dict_type values(4,  '任务状态', 'sys_job_status',      '0', 'admin', sysdate(), '', null, '任务状态列表');
insert into sys_dict_type values(5,  '任务分组', 'sys_job_group',       '0', 'admin', sysdate(), '', null, '任务分组列表');
insert into sys_dict_type values(6,  '系统是否', 'sys_yes_no',          '0', 'admin', sysdate(), '', null, '系统是否列表');
insert into sys_dict_type values(7,  '通知类型', 'sys_notice_type',     '0', 'admin', sysdate(), '', null, '通知类型列表');
insert into sys_dict_type values(8,  '通知状态', 'sys_notice_status',   '0', 'admin', sysdate(), '', null, '通知状态列表');
insert into sys_dict_type values(9,  '操作类型', 'sys_oper_type',       '0', 'admin', sysdate(), '', null, '操作类型列表');
insert into sys_dict_type values(10, '系统状态', 'sys_common_status',   '0', 'admin', sysdate(), '', null, '登录状态列表');


-- ----------------------------
-- 12、字典数据表
-- ----------------------------
drop table if exists sys_dict_data;
create table sys_dict_data
(
  dict_code        bigint(20)      not null auto_increment    comment '字典编码',
  dict_sort        int(4)          default 0                  comment '字典排序',
  dict_label       varchar(100)    default ''                 comment '字典标签',
  dict_value       varchar(100)    default ''                 comment '字典键值',
  dict_type        varchar(100)    default ''                 comment '字典类型',
  css_class        varchar(100)    default null               comment '样式属性（其他样式扩展）',
  list_class       varchar(100)    default null               comment '表格回显样式',
  is_default       char(1)         default 'N'                comment '是否默认（Y是 N否）',
  status           char(1)         default '0'                comment '状态（0正常 1停用）',
  create_by        varchar(64)     default ''                 comment '创建者',
  create_time      datetime                                   comment '创建时间',
  update_by        varchar(64)     default ''                 comment '更新者',
  update_time      datetime                                   comment '更新时间',
  remark           varchar(500)    default null               comment '备注',
  primary key (dict_code)
) engine=innodb auto_increment=100 comment = '字典数据表';

insert into sys_dict_data values(1,  1,  '男',       '0',       'sys_user_sex',        '',   '',        'Y', '0', 'admin', sysdate(), '', null, '性别男');
insert into sys_dict_data values(2,  2,  '女',       '1',       'sys_user_sex',        '',   '',        'N', '0', 'admin', sysdate(), '', null, '性别女');
insert into sys_dict_data values(3,  3,  '未知',     '2',       'sys_user_sex',        '',   '',        'N', '0', 'admin', sysdate(), '', null, '性别未知');
insert into sys_dict_data values(4,  1,  '显示',     '0',       'sys_show_hide',       '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '显示菜单');
insert into sys_dict_data values(5,  2,  '隐藏',     '1',       'sys_show_hide',       '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '隐藏菜单');
insert into sys_dict_data values(6,  1,  '正常',     '0',       'sys_normal_disable',  '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '正常状态');
insert into sys_dict_data values(7,  2,  '停用',     '1',       'sys_normal_disable',  '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '停用状态');
insert into sys_dict_data values(8,  1,  '正常',     '0',       'sys_job_status',      '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '正常状态');
insert into sys_dict_data values(9,  2,  '暂停',     '1',       'sys_job_status',      '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '停用状态');
insert into sys_dict_data values(10, 1,  '默认',     'DEFAULT', 'sys_job_group',       '',   '',        'Y', '0', 'admin', sysdate(), '', null, '默认分组');
insert into sys_dict_data values(11, 2,  '系统',     'SYSTEM',  'sys_job_group',       '',   '',        'N', '0', 'admin', sysdate(), '', null, '系统分组');
insert into sys_dict_data values(12, 1,  '是',       'Y',       'sys_yes_no',          '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '系统默认是');
insert into sys_dict_data values(13, 2,  '否',       'N',       'sys_yes_no',          '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '系统默认否');
insert into sys_dict_data values(14, 1,  '通知',     '1',       'sys_notice_type',     '',   'warning', 'Y', '0', 'admin', sysdate(), '', null, '通知');
insert into sys_dict_data values(15, 2,  '公告',     '2',       'sys_notice_type',     '',   'success', 'N', '0', 'admin', sysdate(), '', null, '公告');
insert into sys_dict_data values(16, 1,  '正常',     '0',       'sys_notice_status',   '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '正常状态');
insert into sys_dict_data values(17, 2,  '关闭',     '1',       'sys_notice_status',   '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '关闭状态');
insert into sys_dict_data values(18, 99, '其他',     '0',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', sysdate(), '', null, '其他操作');
insert into sys_dict_data values(19, 1,  '新增',     '1',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', sysdate(), '', null, '新增操作');
insert into sys_dict_data values(20, 2,  '修改',     '2',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', sysdate(), '', null, '修改操作');
insert into sys_dict_data values(21, 3,  '删除',     '3',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '删除操作');
insert into sys_dict_data values(22, 4,  '授权',     '4',       'sys_oper_type',       '',   'primary', 'N', '0', 'admin', sysdate(), '', null, '授权操作');
insert into sys_dict_data values(23, 5,  '导出',     '5',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', sysdate(), '', null, '导出操作');
insert into sys_dict_data values(24, 6,  '导入',     '6',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', sysdate(), '', null, '导入操作');
insert into sys_dict_data values(25, 7,  '强退',     '7',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '强退操作');
insert into sys_dict_data values(26, 8,  '生成代码', '8',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', sysdate(), '', null, '生成操作');
insert into sys_dict_data values(27, 9,  '清空数据', '9',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '清空操作');
insert into sys_dict_data values(28, 1,  '成功',     '0',       'sys_common_status',   '',   'primary', 'N', '0', 'admin', sysdate(), '', null, '正常状态');
insert into sys_dict_data values(29, 2,  '失败',     '1',       'sys_common_status',   '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '停用状态');


-- ----------------------------
-- 13、参数配置表
-- ----------------------------
drop table if exists sys_config;
create table sys_config (
  config_id         int(5)          not null auto_increment    comment '参数主键',
  config_name       varchar(100)    default ''                 comment '参数名称',
  config_key        varchar(100)    default ''                 comment '参数键名',
  config_value      varchar(500)    default ''                 comment '参数键值',
  config_type       char(1)         default 'N'                comment '系统内置（Y是 N否）',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time       datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(500)    default null               comment '备注',
  primary key (config_id)
) engine=innodb auto_increment=100 comment = '参数配置表';

insert into sys_config values(1, '主框架页-默认皮肤样式名称',     'sys.index.skinName',               'skin-blue',     'Y', 'admin', sysdate(), '', null, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow' );
insert into sys_config values(2, '用户管理-账号初始密码',         'sys.user.initPassword',            '123456',        'Y', 'admin', sysdate(), '', null, '初始化密码 123456' );
insert into sys_config values(3, '主框架页-侧边栏主题',           'sys.index.sideTheme',              'theme-dark',    'Y', 'admin', sysdate(), '', null, '深色主题theme-dark，浅色主题theme-light' );
insert into sys_config values(4, '账号自助-验证码开关',           'sys.account.captchaEnabled',       'true',          'Y', 'admin', sysdate(), '', null, '是否开启验证码功能（true开启，false关闭）');
insert into sys_config values(5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser',         'true',         'Y', 'admin', sysdate(), '', null, '是否开启注册用户功能（true开启，false关闭）');
insert into sys_config values(6, '用户登录-黑名单列表',           'sys.login.blackIPList',            '',              'Y', 'admin', sysdate(), '', null, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
insert into sys_config values(7, '用户管理-初始密码修改策略',     'sys.account.initPasswordModify',   '1',             'Y', 'admin', sysdate(), '', null, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
insert into sys_config values(8, '用户管理-账号密码更新周期',     'sys.account.passwordValidateDays', '0',             'Y', 'admin', sysdate(), '', null, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');


-- ----------------------------
-- 14、系统访问记录
-- ----------------------------
drop table if exists sys_logininfor;
create table sys_logininfor (
  info_id        bigint(20)     not null auto_increment   comment '访问ID',
  user_name      varchar(50)    default ''                comment '用户账号',
  ipaddr         varchar(128)   default ''                comment '登录IP地址',
  login_location varchar(255)   default ''                comment '登录地点',
  browser        varchar(50)    default ''                comment '浏览器类型',
  os             varchar(50)    default ''                comment '操作系统',
  status         char(1)        default '0'               comment '登录状态（0成功 1失败）',
  msg            varchar(255)   default ''                comment '提示消息',
  login_time     datetime                                 comment '访问时间',
  primary key (info_id),
  key idx_sys_logininfor_s  (status),
  key idx_sys_logininfor_lt (login_time)
) engine=innodb auto_increment=100 comment = '系统访问记录';


-- ----------------------------
-- 15、定时任务调度表
-- ----------------------------
drop table if exists sys_job;
create table sys_job (
  job_id              bigint(20)    not null auto_increment    comment '任务ID',
  job_name            varchar(64)   default ''                 comment '任务名称',
  job_group           varchar(64)   default 'DEFAULT'          comment '任务组名',
  invoke_target       varchar(500)  not null                   comment '调用目标字符串',
  cron_expression     varchar(255)  default ''                 comment 'cron执行表达式',
  misfire_policy      varchar(20)   default '3'                comment '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  concurrent          char(1)       default '1'                comment '是否并发执行（0允许 1禁止）',
  status              char(1)       default '0'                comment '状态（0正常 1暂停）',
  create_by           varchar(64)   default ''                 comment '创建者',
  create_time         datetime                                 comment '创建时间',
  update_by           varchar(64)   default ''                 comment '更新者',
  update_time         datetime                                 comment '更新时间',
  remark              varchar(500)  default ''                 comment '备注信息',
  primary key (job_id, job_name, job_group)
) engine=innodb auto_increment=100 comment = '定时任务调度表';

insert into sys_job values(1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams',        '0/10 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', null, '');
insert into sys_job values(2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')',  '0/15 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', null, '');
insert into sys_job values(3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)',  '0/20 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', null, '');


-- ----------------------------
-- 16、定时任务调度日志表
-- ----------------------------
drop table if exists sys_job_log;
create table sys_job_log (
  job_log_id          bigint(20)     not null auto_increment    comment '任务日志ID',
  job_name            varchar(64)    not null                   comment '任务名称',
  job_group           varchar(64)    not null                   comment '任务组名',
  invoke_target       varchar(500)   not null                   comment '调用目标字符串',
  job_message         varchar(500)                              comment '日志信息',
  status              char(1)        default '0'                comment '执行状态（0正常 1失败）',
  exception_info      varchar(2000)  default ''                 comment '异常信息',
  create_time         datetime                                  comment '创建时间',
  primary key (job_log_id)
) engine=innodb comment = '定时任务调度日志表';


-- ----------------------------
-- 17、通知公告表
-- ----------------------------
drop table if exists sys_notice;
create table sys_notice (
  notice_id         int(4)          not null auto_increment    comment '公告ID',
  notice_title      varchar(50)     not null                   comment '公告标题',
  notice_type       char(1)         not null                   comment '公告类型（1通知 2公告）',
  notice_content    longblob        default null               comment '公告内容',
  status            char(1)         default '0'                comment '公告状态（0正常 1关闭）',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time       datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(255)    default null               comment '备注',
  primary key (notice_id)
) engine=innodb auto_increment=10 comment = '通知公告表';

-- ----------------------------
-- 初始化-公告信息表数据
-- ----------------------------
insert into sys_notice values('1', '温馨提醒：新版本发布啦', '2', '新版本内容', '0', 'admin', sysdate(), '', null, '管理员');
insert into sys_notice values('2', '维护通知：系统凌晨维护', '1', '维护内容',   '0', 'admin', sysdate(), '', null, '管理员');


-- ----------------------------
-- 18、代码生成业务表
-- ----------------------------
drop table if exists gen_table;
create table gen_table (
  table_id          bigint(20)      not null auto_increment    comment '编号',
  table_name        varchar(200)    default ''                 comment '表名称',
  table_comment     varchar(500)    default ''                 comment '表描述',
  sub_table_name    varchar(64)     default null               comment '关联子表的表名',
  sub_table_fk_name varchar(64)     default null               comment '子表关联的外键名',
  class_name        varchar(100)    default ''                 comment '实体类名称',
  tpl_category      varchar(200)    default 'crud'             comment '使用的模板（crud单表操作 tree树表操作）',
  tpl_web_type      varchar(30)     default ''                 comment '前端模板类型（element-ui模版 element-plus模版）',
  package_name      varchar(100)                               comment '生成包路径',
  module_name       varchar(30)                                comment '生成模块名',
  business_name     varchar(30)                                comment '生成业务名',
  function_name     varchar(50)                                comment '生成功能名',
  function_author   varchar(50)                                comment '生成功能作者',
  gen_type          char(1)         default '0'                comment '生成代码方式（0zip压缩包 1自定义路径）',
  gen_path          varchar(200)    default '/'                comment '生成路径（不填默认项目路径）',
  options           varchar(1000)                              comment '其它生成选项',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time 	    datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(500)    default null               comment '备注',
  primary key (table_id)
) engine=innodb auto_increment=1 comment = '代码生成业务表';


-- ----------------------------
-- 19、代码生成业务表字段
-- ----------------------------
drop table if exists gen_table_column;
create table gen_table_column (
  column_id         bigint(20)      not null auto_increment    comment '编号',
  table_id          bigint(20)                                 comment '归属表编号',
  column_name       varchar(200)                               comment '列名称',
  column_comment    varchar(500)                               comment '列描述',
  column_type       varchar(100)                               comment '列类型',
  java_type         varchar(500)                               comment 'JAVA类型',
  java_field        varchar(200)                               comment 'JAVA字段名',
  is_pk             char(1)                                    comment '是否主键（1是）',
  is_increment      char(1)                                    comment '是否自增（1是）',
  is_required       char(1)                                    comment '是否必填（1是）',
  is_insert         char(1)                                    comment '是否为插入字段（1是）',
  is_edit           char(1)                                    comment '是否编辑字段（1是）',
  is_list           char(1)                                    comment '是否列表字段（1是）',
  is_query          char(1)                                    comment '是否查询字段（1是）',
  query_type        varchar(200)    default 'EQ'               comment '查询方式（等于、不等于、大于、小于、范围）',
  html_type         varchar(200)                               comment '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  dict_type         varchar(200)    default ''                 comment '字典类型',
  sort              int                                        comment '排序',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time 	    datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  primary key (column_id)
) engine=innodb auto_increment=1 comment = '代码生成业务表字段';


-- ----------------------------
-- Tournament System Tables
-- ----------------------------

-- 1. Front User Table (b_front_user)
drop table if exists b_front_user;
create table b_front_user (
                              user_id           bigint(20)      not null auto_increment    comment 'User ID',
                              username          varchar(30)     not null                   comment 'Username',
                              password          varchar(100)    default ''                 comment 'Password',
                              real_name         varchar(50)     default ''                 comment 'Real Name',
                              steam_id          varchar(50)     default ''                 comment 'Steam ID',
                              team_id           bigint(20)      default null               comment 'Team ID',
                              is_captain        char(1)         default '0'                comment 'Is Captain (0:No 1:Yes)',
                              email             varchar(50)     default ''                 comment 'Email',
                              phonenumber       varchar(11)     default ''                 comment 'Phone',
                              avatar            varchar(100)    default ''                 comment 'Avatar',
                              status            char(1)         default '0'                comment 'Status (0:Normal 1:Ban)',
                              del_flag          char(1)         default '0'                comment 'Delete Flag',
                              create_by         varchar(64)     default ''                 comment 'Created By',
                              create_time       datetime                                   comment 'Created Time',
                              update_by         varchar(64)     default ''                 comment 'Updated By',
                              update_time       datetime                                   comment 'Updated Time',
                              remark            varchar(500)    default null               comment 'Remark',
                              primary key (user_id)
) engine=innodb auto_increment=100 comment = 'Front User Table';

-- 2. Team Table (b_team)
drop table if exists b_team;
create table b_team (
                        team_id           bigint(20)      not null auto_increment    comment 'Team ID',
                        team_name         varchar(50)     not null                   comment 'Team Name',
                        captain_id        bigint(20)      not null                   comment 'Captain User ID',
                        invite_code       varchar(20)     default ''                 comment 'Invite Code',
                        logo_url          varchar(200)    default ''                 comment 'Logo URL',
                        description       varchar(500)    default ''                 comment 'Description',
                        status            char(1)         default '0'                comment 'Status (0:Pending 1:Approved 2:Rejected)',
                        max_players       int(11)         default 5                  comment 'Max Players',
                        del_flag          char(1)         default '0'                comment 'Delete Flag',
                        create_by         varchar(64)     default ''                 comment 'Created By',
                        create_time       datetime                                   comment 'Created Time',
                        update_by         varchar(64)     default ''                 comment 'Updated By',
                        update_time       datetime                                   comment 'Updated Time',
                        primary key (team_id)
) engine=innodb auto_increment=100 comment = 'Team Table';

-- 3. Tournament Table (b_tournament)
drop table if exists b_tournament;
create table b_tournament (
                              tournament_id     bigint(20)      not null auto_increment    comment 'Tournament ID',
                              name              varchar(100)    not null                   comment 'Tournament Name',
                              description       text                                       comment 'Description',
                              rules             text                                       comment 'Rules',
                              prize_pool        varchar(200)    default ''                 comment 'Prize Pool',
                              start_time        datetime                                   comment 'Start Time',
                              end_time          datetime                                   comment 'End Time',
                              status            char(1)         default '0'                comment 'Status (0:Draft 1:Registration 2:Ongoing 3:Finished)',
                              max_teams         int(4)          default 16                 comment 'Max Teams',
                              map_pool          varchar(500)    default ''                 comment 'Map Pool (JSON or Comma separated)',
                              create_by         varchar(64)     default ''                 comment 'Created By',
                              create_time       datetime                                   comment 'Created Time',
                              update_by         varchar(64)     default ''                 comment 'Updated By',
                              update_time       datetime                                   comment 'Updated Time',
                              primary key (tournament_id)
) engine=innodb auto_increment=100 comment = 'Tournament Table';

-- 4. Enrollment Table (b_enrollment)
drop table if exists b_enrollment;
create table b_enrollment (
                              enrollment_id     bigint(20)      not null auto_increment    comment 'Enrollment ID',
                              tournament_id     bigint(20)      not null                   comment 'Tournament ID',
                              team_id           bigint(20)      not null                   comment 'Team ID',
                              status            char(1)         default '0'                comment 'Status (0:Pending 1:Approved 2:Rejected)',
                              enrollment_time   datetime                                   comment 'Enrollment Time',
                              player_ids        varchar(500)    default ''                 comment 'Player IDs',
                              remark            varchar(200)    default ''                 comment 'Remark',
                              primary key (enrollment_id)
) engine=innodb auto_increment=100 comment = 'Enrollment Table';

-- 5. Match Table (b_match)
drop table if exists b_match;
create table b_match (
                         match_id          bigint(20)      not null auto_increment    comment 'Match ID',
                         tournament_id     bigint(20)      not null                   comment 'Tournament ID',
                         team_a_id         bigint(20)      default null               comment 'Team A ID',
                         team_b_id         bigint(20)      default null               comment 'Team B ID',
                         score_a           int(4)          default 0                  comment 'Score A',
                         score_b           int(4)          default 0                  comment 'Score B',
                         winner_id         bigint(20)      default null               comment 'Winner Team ID',
                         match_time        datetime                                   comment 'Match Time',
                         status            char(1)         default '0'                comment 'Status (0:Scheduled 1:InProgress 2:Finished 3:Dispute)',
                         round_name        varchar(50)     default ''                 comment 'Round Name',
                         map_name          varchar(50)     default ''                 comment 'Map Name',
                         proof_url         varchar(500)    default ''                 comment 'Proof URL',
                         create_by         varchar(64)     default ''                 comment 'Created By',
                         create_time       datetime                                   comment 'Created Time',
                         update_by         varchar(64)     default ''                 comment 'Updated By',
                         update_time       datetime                                   comment 'Updated Time',
                         primary key (match_id)
) engine=innodb auto_increment=100 comment = 'Match Table';

-- 6. Map BP Record (b_map_bp)
drop table if exists b_map_bp;
create table b_map_bp (
                          bp_id             bigint(20)      not null auto_increment    comment 'BP ID',
                          match_id          bigint(20)      not null                   comment 'Match ID',
                          team_id           bigint(20)      not null                   comment 'Team ID',
                          map_name          varchar(50)     not null                   comment 'Map Name',
                          action_type       char(1)         not null                   comment 'Action (0:Ban 1:Pick)',
                          action_order      int(4)          not null                   comment 'Order',
                          create_time       datetime                                   comment 'Created Time',
                          primary key (bp_id)
) engine=innodb auto_increment=100 comment = 'Map BP Record Table';


-- ----------------------------
-- Insert Sys Menus
-- ----------------------------
-- Tournament Management Directory
insert into sys_menu values('2000', '赛事管理', '0', '4', 'tournament', null, '', '', 1, 0, 'M', '0', '0', '', 'peoples', 'admin', sysdate(), '', null, '赛事管理目录');

-- Tournaments
insert into sys_menu values('2001', '赛事列表', '2000', '1', 'list', 'tournament/list/index', '', '', 1, 0, 'C', '0', '0', 'b:tournament:list', 'list', 'admin', sysdate(), '', null, '赛事列表');
-- Teams (Audit)
insert into sys_menu values('2002', '战队审核', '2000', '2', 'team', 'tournament/team/index', '', '', 1, 0, 'C', '0', '0', 'b:team:list', 'peoples', 'admin', sysdate(), '', null, '战队审核');
-- Matches
insert into sys_menu values('2003', '赛程管理', '2000', '3', 'match', 'tournament/match/index', '', '', 1, 0, 'C', '0', '0', 'b:match:list', 'component', 'admin', sysdate(), '', null, '赛程管理');
-- Front Users
insert into sys_menu values('2004', '注册用户', '2000', '4', 'frontuser', 'tournament/frontuser/index', '', '', 1, 0, 'C', '0', '0', 'b:frontuser:list', 'user', 'admin', sysdate(), '', null, '注册用户管理');


-- ----------------------------
-- Insert Sys Dict Data
-- ----------------------------
-- Tournament Status
insert into sys_dict_type values(100, '赛事状态', 'b_tournament_status', '0', 'admin', sysdate(), '', null, '赛事状态');
insert into sys_dict_data values(null, 1, '草稿',     '0', 'b_tournament_status', '', 'info',    'Y', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 2, '报名中',   '1', 'b_tournament_status', '', 'primary', 'N', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 3, '进行中',   '2', 'b_tournament_status', '', 'success', 'N', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 4, '已结束',   '3', 'b_tournament_status', '', 'danger',  'N', '0', 'admin', sysdate(), '', null, '');

-- Team Status
insert into sys_dict_type values(101, '战队状态', 'b_team_status', '0', 'admin', sysdate(), '', null, '战队状态');
insert into sys_dict_data values(null, 1, '审核中',   '0', 'b_team_status', '', 'warning', 'Y', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 2, '已认证',   '1', 'b_team_status', '', 'success', 'N', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 3, '驳回',     '2', 'b_team_status', '', 'danger',  'N', '0', 'admin', sysdate(), '', null, '');

-- Match Status
insert into sys_dict_type values(102, '比赛状态', 'b_match_status', '0', 'admin', sysdate(), '', null, '比赛状态');
insert into sys_dict_data values(null, 1, '未开始',   '0', 'b_match_status', '', 'info',    'Y', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 2, '进行中',   '1', 'b_match_status', '', 'primary', 'N', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 3, '已结束',   '2', 'b_match_status', '', 'success', 'N', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 4, '争议中',   '3', 'b_match_status', '', 'danger',  'N', '0', 'admin', sysdate(), '', null, '');

-- Front User Is Captain
insert into sys_dict_type values(103, '是否队长', 'b_is_captain', '0', 'admin', sysdate(), '', null, '是否队长');
insert into sys_dict_data values(null, 1, '队员',   '0', 'b_is_captain', '', 'info',    'Y', '0', 'admin', sysdate(), '', null, '');
insert into sys_dict_data values(null, 2, '队长',   '1', 'b_is_captain', '', 'primary', 'N', '0', 'admin', sysdate(), '', null, '');



-- ----------------------------
-- Carousel Table
-- ----------------------------
DROP TABLE IF EXISTS b_carousel;
CREATE TABLE b_carousel (
                            carousel_id     bigint(20)      NOT NULL AUTO_INCREMENT    COMMENT 'ID',
                            title           varchar(100)    DEFAULT ''                 COMMENT '标题',
                            image_url       varchar(500)    NOT NULL                   COMMENT '图片地址',
                            target_url      varchar(500)    DEFAULT ''                 COMMENT '跳转链接',
                            sort_order      int(4)          DEFAULT 0                  COMMENT '排序',
                            status          char(1)         DEFAULT '0'                COMMENT '状态（0正常 1停用）',
                            create_by       varchar(64)     DEFAULT ''                 COMMENT '创建者',
                            create_time     datetime                                   COMMENT '创建时间',
                            update_by       varchar(64)     DEFAULT ''                 COMMENT '更新者',
                            update_time     datetime                                   COMMENT '更新时间',
                            remark          varchar(500)    DEFAULT NULL               COMMENT '备注',
                            PRIMARY KEY (carousel_id)
) ENGINE=InnoDB AUTO_INCREMENT=1 COMMENT = '轮播图表';

-- ----------------------------
-- Menu for Carousel Management
-- ----------------------------
-- Parent menu is 'Tournament Management' (assume ID 2000, need to check)
-- Let's just find the parent ID first


-- Carousel Menu
insert into sys_menu values('2005', '轮播图管理', '2000', '5', 'carousel', 'tournament/carousel/index', '', '', 1, 0, 'C', '0', '0', 'b:carousel:list', 'build', 'admin', sysdate(), '', null, '轮播图管理菜单');
-- Carousel Buttons
insert into sys_menu values('2006', '轮播图查询', '2005', '1',  '#', '', '', '', 1, 0, 'F', '0', '0', 'b:carousel:query',        '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2007', '轮播图新增', '2005', '2',  '#', '', '', '', 1, 0, 'F', '0', '0', 'b:carousel:add',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2008', '轮播图修改', '2005', '3',  '#', '', '', '', 1, 0, 'F', '0', '0', 'b:carousel:edit',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2009', '轮播图删除', '2005', '4',  '#', '', '', '', 1, 0, 'F', '0', '0', 'b:carousel:remove',       '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2010', '轮播图导出', '2005', '5',  '#', '', '', '', 1, 0, 'F', '0', '0', 'b:carousel:export',       '#', 'admin', sysdate(), '', null, '');



-- 插入赛事数据
INSERT INTO b_tournament (name, description, rules, prize_pool, start_time, end_time, status, max_teams, map_pool, create_by, create_time)
VALUES
    ('2026 全球精英巅峰赛', '顶级竞技赛事，汇聚全球最强战队。', '1. 禁止使用任何作弊插件；2. 迟到15分钟视为弃权。', '¥ 1,000,000', '2026-03-01 10:00:00', '2026-03-20 22:00:00', '1', 32, 'de_dust2,de_inferno,de_mirage,de_nuke,de_overpass,de_vertigo,de_ancient', 'admin', NOW()),

    ('高校联赛-春季赛', '面向全国高校学生的电子竞技联赛。', '1. 参赛选手必须为在校大学生；2. 每人仅限代表一支战队。', '¥ 50,000', '2026-04-10 09:00:00', '2026-05-10 18:00:00', '1', 64, 'de_dust2,de_inferno,de_mirage', 'admin', NOW()),

    ('社区周末挑战赛', '轻松有趣的社区娱乐赛事。', '1. 友谊第一，比赛第二。', '5,000 点券', '2026-01-25 14:00:00', '2026-01-25 20:00:00', '2', 8, 'de_dust2,de_mirage', 'admin', NOW()),

    ('传奇老兵邀请赛', '邀请昔日职业选手重返战场。', '1. 仅限受邀选手参加。', '¥ 200,000', '2026-06-01 15:00:00', '2026-06-05 23:00:00', '0', 16, 'de_dust2,de_inferno,de_train,de_mirage,de_cache', 'admin', NOW()),

    ('2025 年终总决赛 (已结束)', '回顾辉煌，决战巅峰。', '最终解释权归主办方所有。', '¥ 500,000', '2025-12-20 10:00:00', '2025-12-30 22:00:00', '3', 16, 'de_dust2,de_inferno,de_mirage', 'admin', '2025-12-01 10:00:00');


# ALTER TABLE b_enrollment ADD COLUMN player_ids VARCHAR(500) DEFAULT '' COMMENT 'Player IDs (JSON/Comma)';


-- Reset data (optional, be careful)
-- DELETE FROM b_front_user WHERE username LIKE 'user%';
-- DELETE FROM b_team WHERE team_name LIKE 'Team%';

-- Insert 20 Users
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 1', 'STEAM_0:1:500001', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 2', 'STEAM_0:1:500002', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 3', 'STEAM_0:1:500003', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 4', 'STEAM_0:1:500004', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user5', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 5', 'STEAM_0:1:500005', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user6', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 6', 'STEAM_0:1:500006', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user7', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 7', 'STEAM_0:1:500007', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user8', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 8', 'STEAM_0:1:500008', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user9', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 9', 'STEAM_0:1:500009', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user10', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 10', 'STEAM_0:1:500010', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user11', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 11', 'STEAM_0:1:500011', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user12', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 12', 'STEAM_0:1:500012', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user13', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 13', 'STEAM_0:1:500013', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user14', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 14', 'STEAM_0:1:500014', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user15', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 15', 'STEAM_0:1:500015', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user16', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 16', 'STEAM_0:1:500016', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user17', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 17', 'STEAM_0:1:500017', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user18', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 18', 'STEAM_0:1:500018', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user19', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 19', 'STEAM_0:1:500019', '0', 'admin', NOW());
INSERT INTO b_front_user (username, password, real_name, steam_id, status, create_by, create_time) VALUES ('user20', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Player 20', 'STEAM_0:1:500020', '0', 'admin', NOW());

-- Insert 4 Teams and Assign Members
INSERT INTO b_team (team_name, captain_id, description, logo_url, status, max_players, create_by, create_time, invite_code) VALUES ('Team Alpha', (SELECT user_id FROM b_front_user WHERE username = 'user1' LIMIT 1), 'Alpha 战队', 'https://api.dicebear.com/7.x/identicon/svg?seed=Alpha', '1', 5, 'admin', NOW(), '1000000001');
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Alpha' LIMIT 1), is_captain = '1' WHERE username = 'user1';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Alpha' LIMIT 1), is_captain = '0' WHERE username = 'user2';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Alpha' LIMIT 1), is_captain = '0' WHERE username = 'user3';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Alpha' LIMIT 1), is_captain = '0' WHERE username = 'user4';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Alpha' LIMIT 1), is_captain = '0' WHERE username = 'user5';

INSERT INTO b_team (team_name, captain_id, description, logo_url, status, max_players, create_by, create_time, invite_code) VALUES ('Team Bravo', (SELECT user_id FROM b_front_user WHERE username = 'user6' LIMIT 1), 'Bravo 战队', 'https://api.dicebear.com/7.x/identicon/svg?seed=Bravo', '1', 5, 'admin', NOW(), '1000000002');
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Bravo' LIMIT 1), is_captain = '1' WHERE username = 'user6';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Bravo' LIMIT 1), is_captain = '0' WHERE username = 'user7';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Bravo' LIMIT 1), is_captain = '0' WHERE username = 'user8';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Bravo' LIMIT 1), is_captain = '0' WHERE username = 'user9';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Bravo' LIMIT 1), is_captain = '0' WHERE username = 'user10';

INSERT INTO b_team (team_name, captain_id, description, logo_url, status, max_players, create_by, create_time, invite_code) VALUES ('Team Charlie', (SELECT user_id FROM b_front_user WHERE username = 'user11' LIMIT 1), 'Charlie 战队', 'https://api.dicebear.com/7.x/identicon/svg?seed=Charlie', '1', 5, 'admin', NOW(), '1000000003');
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Charlie' LIMIT 1), is_captain = '1' WHERE username = 'user11';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Charlie' LIMIT 1), is_captain = '0' WHERE username = 'user12';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Charlie' LIMIT 1), is_captain = '0' WHERE username = 'user13';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Charlie' LIMIT 1), is_captain = '0' WHERE username = 'user14';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Charlie' LIMIT 1), is_captain = '0' WHERE username = 'user15';

INSERT INTO b_team (team_name, captain_id, description, logo_url, status, max_players, create_by, create_time, invite_code) VALUES ('Team Delta', (SELECT user_id FROM b_front_user WHERE username = 'user16' LIMIT 1), 'Delta 战队', 'https://api.dicebear.com/7.x/identicon/svg?seed=Delta', '1', 5, 'admin', NOW(), '1000000004');
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Delta' LIMIT 1), is_captain = '1' WHERE username = 'user16';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Delta' LIMIT 1), is_captain = '0' WHERE username = 'user17';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Delta' LIMIT 1), is_captain = '0' WHERE username = 'user18';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Delta' LIMIT 1), is_captain = '0' WHERE username = 'user19';
UPDATE b_front_user SET team_id = (SELECT team_id FROM b_team WHERE team_name = 'Team Delta' LIMIT 1), is_captain = '0' WHERE username = 'user20';


-- Menu SQL
insert into sys_menu values('2011', '对阵管理', '2000', '6', 'bracket', 'tournament/bracket/index', '', '', 1, 0, 'C', '0', '0', 'b:match:list', 'tree-table', 'admin', sysdate(), '', null, '对阵图管理');


-- 自动生成的数据脚本
SET @tour_id = (SELECT tournament_id FROM b_tournament WHERE name = '2026 全球精英巅峰赛' LIMIT 1);
INSERT INTO b_front_user (username, password, real_name, steam_id, is_captain, status, create_time) VALUES ('captain_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Captain 1', 'STEAM_C_1', '1', '0', NOW());
SET @capt_id_1 = LAST_INSERT_ID();
INSERT INTO b_team (team_name, captain_id, status, create_time) VALUES ('Team Alpha 1', @capt_id_1, '1', NOW());
SET @team_id_1 = LAST_INSERT_ID();
UPDATE b_front_user SET team_id = @team_id_1 WHERE user_id = @capt_id_1;
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_1_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 1-1', 'STEAM_M_1_1', @team_id_1, '0', '0', NOW());
SET @mem_id_1_1 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_1_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 1-2', 'STEAM_M_1_2', @team_id_1, '0', '0', NOW());
SET @mem_id_1_2 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_1_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 1-3', 'STEAM_M_1_3', @team_id_1, '0', '0', NOW());
SET @mem_id_1_3 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_1_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 1-4', 'STEAM_M_1_4', @team_id_1, '0', '0', NOW());
SET @mem_id_1_4 = LAST_INSERT_ID();
INSERT INTO b_enrollment (tournament_id, team_id, status, enrollment_time, player_ids) VALUES (@tour_id, @team_id_1, '1', NOW(), CONCAT(@capt_id_1,', ',@mem_id_1_1,', ',@mem_id_1_2,', ',@mem_id_1_3,', ',@mem_id_1_4));

INSERT INTO b_front_user (username, password, real_name, steam_id, is_captain, status, create_time) VALUES ('captain_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Captain 2', 'STEAM_C_2', '1', '0', NOW());
SET @capt_id_2 = LAST_INSERT_ID();
INSERT INTO b_team (team_name, captain_id, status, create_time) VALUES ('Team Alpha 2', @capt_id_2, '1', NOW());
SET @team_id_2 = LAST_INSERT_ID();
UPDATE b_front_user SET team_id = @team_id_2 WHERE user_id = @capt_id_2;
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_2_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 2-1', 'STEAM_M_2_1', @team_id_2, '0', '0', NOW());
SET @mem_id_2_1 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_2_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 2-2', 'STEAM_M_2_2', @team_id_2, '0', '0', NOW());
SET @mem_id_2_2 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_2_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 2-3', 'STEAM_M_2_3', @team_id_2, '0', '0', NOW());
SET @mem_id_2_3 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_2_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 2-4', 'STEAM_M_2_4', @team_id_2, '0', '0', NOW());
SET @mem_id_2_4 = LAST_INSERT_ID();
INSERT INTO b_enrollment (tournament_id, team_id, status, enrollment_time, player_ids) VALUES (@tour_id, @team_id_2, '1', NOW(), CONCAT(@capt_id_2,', ',@mem_id_2_1,', ',@mem_id_2_2,', ',@mem_id_2_3,', ',@mem_id_2_4));

INSERT INTO b_front_user (username, password, real_name, steam_id, is_captain, status, create_time) VALUES ('captain_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Captain 3', 'STEAM_C_3', '1', '0', NOW());
SET @capt_id_3 = LAST_INSERT_ID();
INSERT INTO b_team (team_name, captain_id, status, create_time) VALUES ('Team Alpha 3', @capt_id_3, '1', NOW());
SET @team_id_3 = LAST_INSERT_ID();
UPDATE b_front_user SET team_id = @team_id_3 WHERE user_id = @capt_id_3;
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_3_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 3-1', 'STEAM_M_3_1', @team_id_3, '0', '0', NOW());
SET @mem_id_3_1 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_3_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 3-2', 'STEAM_M_3_2', @team_id_3, '0', '0', NOW());
SET @mem_id_3_2 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_3_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 3-3', 'STEAM_M_3_3', @team_id_3, '0', '0', NOW());
SET @mem_id_3_3 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_3_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 3-4', 'STEAM_M_3_4', @team_id_3, '0', '0', NOW());
SET @mem_id_3_4 = LAST_INSERT_ID();
INSERT INTO b_enrollment (tournament_id, team_id, status, enrollment_time, player_ids) VALUES (@tour_id, @team_id_3, '1', NOW(), CONCAT(@capt_id_3,', ',@mem_id_3_1,', ',@mem_id_3_2,', ',@mem_id_3_3,', ',@mem_id_3_4));

INSERT INTO b_front_user (username, password, real_name, steam_id, is_captain, status, create_time) VALUES ('captain_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Captain 4', 'STEAM_C_4', '1', '0', NOW());
SET @capt_id_4 = LAST_INSERT_ID();
INSERT INTO b_team (team_name, captain_id, status, create_time) VALUES ('Team Alpha 4', @capt_id_4, '1', NOW());
SET @team_id_4 = LAST_INSERT_ID();
UPDATE b_front_user SET team_id = @team_id_4 WHERE user_id = @capt_id_4;
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_4_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 4-1', 'STEAM_M_4_1', @team_id_4, '0', '0', NOW());
SET @mem_id_4_1 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_4_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 4-2', 'STEAM_M_4_2', @team_id_4, '0', '0', NOW());
SET @mem_id_4_2 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_4_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 4-3', 'STEAM_M_4_3', @team_id_4, '0', '0', NOW());
SET @mem_id_4_3 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_4_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 4-4', 'STEAM_M_4_4', @team_id_4, '0', '0', NOW());
SET @mem_id_4_4 = LAST_INSERT_ID();
INSERT INTO b_enrollment (tournament_id, team_id, status, enrollment_time, player_ids) VALUES (@tour_id, @team_id_4, '1', NOW(), CONCAT(@capt_id_4,', ',@mem_id_4_1,', ',@mem_id_4_2,', ',@mem_id_4_3,', ',@mem_id_4_4));

INSERT INTO b_front_user (username, password, real_name, steam_id, is_captain, status, create_time) VALUES ('captain_5', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Captain 5', 'STEAM_C_5', '1', '0', NOW());
SET @capt_id_5 = LAST_INSERT_ID();
INSERT INTO b_team (team_name, captain_id, status, create_time) VALUES ('Team Alpha 5', @capt_id_5, '1', NOW());
SET @team_id_5 = LAST_INSERT_ID();
UPDATE b_front_user SET team_id = @team_id_5 WHERE user_id = @capt_id_5;
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_5_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 5-1', 'STEAM_M_5_1', @team_id_5, '0', '0', NOW());
SET @mem_id_5_1 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_5_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 5-2', 'STEAM_M_5_2', @team_id_5, '0', '0', NOW());
SET @mem_id_5_2 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_5_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 5-3', 'STEAM_M_5_3', @team_id_5, '0', '0', NOW());
SET @mem_id_5_3 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_5_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 5-4', 'STEAM_M_5_4', @team_id_5, '0', '0', NOW());
SET @mem_id_5_4 = LAST_INSERT_ID();
INSERT INTO b_enrollment (tournament_id, team_id, status, enrollment_time, player_ids) VALUES (@tour_id, @team_id_5, '1', NOW(), CONCAT(@capt_id_5,', ',@mem_id_5_1,', ',@mem_id_5_2,', ',@mem_id_5_3,', ',@mem_id_5_4));

INSERT INTO b_front_user (username, password, real_name, steam_id, is_captain, status, create_time) VALUES ('captain_6', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Captain 6', 'STEAM_C_6', '1', '0', NOW());
SET @capt_id_6 = LAST_INSERT_ID();
INSERT INTO b_team (team_name, captain_id, status, create_time) VALUES ('Team Alpha 6', @capt_id_6, '1', NOW());
SET @team_id_6 = LAST_INSERT_ID();
UPDATE b_front_user SET team_id = @team_id_6 WHERE user_id = @capt_id_6;
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_6_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 6-1', 'STEAM_M_6_1', @team_id_6, '0', '0', NOW());
SET @mem_id_6_1 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_6_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 6-2', 'STEAM_M_6_2', @team_id_6, '0', '0', NOW());
SET @mem_id_6_2 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_6_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 6-3', 'STEAM_M_6_3', @team_id_6, '0', '0', NOW());
SET @mem_id_6_3 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_6_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 6-4', 'STEAM_M_6_4', @team_id_6, '0', '0', NOW());
SET @mem_id_6_4 = LAST_INSERT_ID();
INSERT INTO b_enrollment (tournament_id, team_id, status, enrollment_time, player_ids) VALUES (@tour_id, @team_id_6, '1', NOW(), CONCAT(@capt_id_6,', ',@mem_id_6_1,', ',@mem_id_6_2,', ',@mem_id_6_3,', ',@mem_id_6_4));

INSERT INTO b_front_user (username, password, real_name, steam_id, is_captain, status, create_time) VALUES ('captain_7', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Captain 7', 'STEAM_C_7', '1', '0', NOW());
SET @capt_id_7 = LAST_INSERT_ID();
INSERT INTO b_team (team_name, captain_id, status, create_time) VALUES ('Team Alpha 7', @capt_id_7, '1', NOW());
SET @team_id_7 = LAST_INSERT_ID();
UPDATE b_front_user SET team_id = @team_id_7 WHERE user_id = @capt_id_7;
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_7_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 7-1', 'STEAM_M_7_1', @team_id_7, '0', '0', NOW());
SET @mem_id_7_1 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_7_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 7-2', 'STEAM_M_7_2', @team_id_7, '0', '0', NOW());
SET @mem_id_7_2 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_7_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 7-3', 'STEAM_M_7_3', @team_id_7, '0', '0', NOW());
SET @mem_id_7_3 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_7_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 7-4', 'STEAM_M_7_4', @team_id_7, '0', '0', NOW());
SET @mem_id_7_4 = LAST_INSERT_ID();
INSERT INTO b_enrollment (tournament_id, team_id, status, enrollment_time, player_ids) VALUES (@tour_id, @team_id_7, '1', NOW(), CONCAT(@capt_id_7,', ',@mem_id_7_1,', ',@mem_id_7_2,', ',@mem_id_7_3,', ',@mem_id_7_4));

INSERT INTO b_front_user (username, password, real_name, steam_id, is_captain, status, create_time) VALUES ('captain_8', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Captain 8', 'STEAM_C_8', '1', '0', NOW());
SET @capt_id_8 = LAST_INSERT_ID();
INSERT INTO b_team (team_name, captain_id, status, create_time) VALUES ('Team Alpha 8', @capt_id_8, '1', NOW());
SET @team_id_8 = LAST_INSERT_ID();
UPDATE b_front_user SET team_id = @team_id_8 WHERE user_id = @capt_id_8;
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_8_1', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 8-1', 'STEAM_M_8_1', @team_id_8, '0', '0', NOW());
SET @mem_id_8_1 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_8_2', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 8-2', 'STEAM_M_8_2', @team_id_8, '0', '0', NOW());
SET @mem_id_8_2 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_8_3', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 8-3', 'STEAM_M_8_3', @team_id_8, '0', '0', NOW());
SET @mem_id_8_3 = LAST_INSERT_ID();
INSERT INTO b_front_user (username, password, real_name, steam_id, team_id, is_captain, status, create_time) VALUES ('member_8_4', '$2a$10$3AZ2hujcqiahz8DKALx8wu0EcyxHn1IaK9qhw8wwWRiVKf88LZq4u', 'Member 8-4', 'STEAM_M_8_4', @team_id_8, '0', '0', NOW());
SET @mem_id_8_4 = LAST_INSERT_ID();
INSERT INTO b_enrollment (tournament_id, team_id, status, enrollment_time, player_ids) VALUES (@tour_id, @team_id_8, '1', NOW(), CONCAT(@capt_id_8,', ',@mem_id_8_1,', ',@mem_id_8_2,', ',@mem_id_8_3,', ',@mem_id_8_4));

-- ----------------------------
-- Match System Updates (Idempotent Script)
-- ----------------------------

DROP PROCEDURE IF EXISTS `add_match_columns`;

DELIMITER $$

CREATE PROCEDURE `add_match_columns`()
BEGIN
    -- Check and add map_name
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = 'b_match' AND column_name = 'map_name') THEN
        ALTER TABLE `b_match` ADD COLUMN `map_name` varchar(64) DEFAULT NULL COMMENT '比赛地图';
    END IF;

    -- Check and add proof_url
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = 'b_match' AND column_name = 'proof_url') THEN
        ALTER TABLE `b_match` ADD COLUMN `proof_url` varchar(512) DEFAULT NULL COMMENT '比赛凭证URL';
    END IF;

    -- Check and add winner_id
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = 'b_match' AND column_name = 'winner_id') THEN
        ALTER TABLE `b_match` ADD COLUMN `winner_id` bigint(20) DEFAULT NULL COMMENT '获胜队伍ID';
    END IF;

    -- Check and add round_name
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = 'b_match' AND column_name = 'round_name') THEN
        ALTER TABLE `b_match` ADD COLUMN `round_name` varchar(64) DEFAULT NULL COMMENT '轮次名称';
    END IF;

END $$

DELIMITER ;

CALL `add_match_columns`();

DROP PROCEDURE IF EXISTS `add_match_columns`;

-- ----------------------------
-- Logic notes for Backend Developer
-- ----------------------------
-- 1. Match Entry Check:
--    In `getMatchDetail` API or similar, check `System.currentTimeMillis()` vs `match.matchTime`.
--    If `matchTime - now > 10 * 60 * 1000`, restrict sensitive data or return error code if strict mode.
--
-- 2. Map BP Logic:
--    Ensure `updateMatchMap` API verifies that the user is the captain of Team A or Team B.
--    This SQL file adds `map_name` to store the result.
--
-- 3. Result Submission:
--    Ensure `submitMatchResult` API verifies the user is the captain of the WINNING team (or allow both to submit and require admin approval if mismatch).
--    This SQL adds `proof_url` and `winner_id`.
-- Add bp_state column to store JSON data for Ban/Pick process
DROP PROCEDURE IF EXISTS `add_bp_state_column`;

DELIMITER $$

CREATE PROCEDURE `add_bp_state_column`()
BEGIN
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = 'b_match' AND column_name = 'bp_state') THEN
        ALTER TABLE `b_match` ADD COLUMN `bp_state` text DEFAULT NULL COMMENT 'BP状态JSON';
    END IF;
END $$

DELIMITER ;

CALL `add_bp_state_column`();

DROP PROCEDURE IF EXISTS `add_bp_state_column`;


-- ----------------------------
-- Map Pool Dictionary
-- ----------------------------
-- Insert Dictionary Type
INSERT INTO sys_dict_type (dict_name, dict_type, status, create_by, create_time)
VALUES ('地图池', 'b_map_pool', '0', 'admin', NOW());

-- Insert Dictionary Data (CS2 Active Duty + others)
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, status, create_by, create_time, list_class)
VALUES
    (1, 'Mirage', 'Mirage', 'b_map_pool', '0', 'admin', NOW(), 'default'),
    (2, 'Inferno', 'Inferno', 'b_map_pool', '0', 'admin', NOW(), 'default'),
    (3, 'Overpass', 'Overpass', 'b_map_pool', '0', 'admin', NOW(), 'default'),
    (4, 'Nuke', 'Nuke', 'b_map_pool', '0', 'admin', NOW(), 'default'),
    (5, 'Vertigo', 'Vertigo', 'b_map_pool', '0', 'admin', NOW(), 'default'),
    (6, 'Ancient', 'Ancient', 'b_map_pool', '0', 'admin', NOW(), 'default'),
    (7, 'Dust2', 'Dust2', 'b_map_pool', '0', 'admin', NOW(), 'default'),
    (8, 'Anubis', 'Anubis', 'b_map_pool', '0', 'admin', NOW(), 'default'),
    (9, 'Train', 'Train', 'b_map_pool', '0', 'admin', NOW(), 'default');


-- Fix Map Names to match Dictionary (Case Sensitive replacements if binary, but usually CI)

UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_dust2', 'Dust2');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_inferno', 'Inferno');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_mirage', 'Mirage');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_nuke', 'Nuke');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_overpass', 'Overpass');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_vertigo', 'Vertigo');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_ancient', 'Ancient');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_train', 'Train');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_anubis', 'Anubis');
UPDATE b_tournament SET map_pool = REPLACE(map_pool, 'de_cache', 'Cache');

-- Also clean up potential spaces
UPDATE b_tournament SET map_pool = REPLACE(map_pool, ' ', '');


-- Procedure to migrate map names to dict_codes
DROP PROCEDURE IF EXISTS migrate_map_pool;

DELIMITER $$

CREATE PROCEDURE migrate_map_pool()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE d_code BIGINT;
    DECLARE d_value VARCHAR(100);
    DECLARE d_label VARCHAR(100);

    -- Cursor for map dictionary
    DECLARE cur CURSOR FOR
        SELECT dict_code, dict_value, dict_label
        FROM sys_dict_data
        WHERE dict_type = 'b_map_pool';

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO d_code, d_value, d_label;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Replace Name with Code (e.g. 'Dust2' -> '119')
        -- We add word boundaries or exact matches to avoid partial replacements if possible,
        -- but since map names are unique enough, direct replace is okay.
        -- We handle both 'Dust2' (Value) and potentially label if different.

        -- Replace exact matches in the comma-separated list
        -- Note: This is a simple replace. It might be fragile if 'Dust2' is part of 'Dust2000'.
        -- But for CS maps it's safe.

        -- Replace "Dust2" with "119"
        UPDATE b_tournament
        SET map_pool = REPLACE(map_pool, d_value, CAST(d_code AS CHAR))
        WHERE map_pool LIKE CONCAT('%', d_value, '%');

        -- Also try Label if different (e.g. "荒漠迷城" vs "Mirage")
        IF d_value != d_label THEN
            UPDATE b_tournament
            SET map_pool = REPLACE(map_pool, d_label, CAST(d_code AS CHAR))
            WHERE map_pool LIKE CONCAT('%', d_label, '%');
        END IF;

    END LOOP;

    CLOSE cur;
END $$

DELIMITER ;

CALL migrate_map_pool();

DROP PROCEDURE IF EXISTS migrate_map_pool;


-- Delete old match data for tournament 100
DELETE FROM b_match WHERE tournament_id = 100;

-- Insert 4 sample matches for "2026 全球精英巅峰赛" (Tournament ID: 100)
-- Quarter Finals (Assuming Team IDs 110, 111, 112, 113, 114, 115, 116, 117 are generated/exist)
INSERT INTO b_match (tournament_id, team_a_id, team_b_id, score_a, score_b, status, round_name, match_time, create_time)
VALUES
    (100, 110, 111, 2, 1, '2', '四分之一决赛', '2026-01-24 10:00:00', NOW()),
    (100, 112, 113, 0, 2, '2', '四分之一决赛', '2026-01-24 11:30:00', NOW()),
    (100, 114, 115, 2, 0, '2', '四分之一决赛', '2026-01-24 13:00:00', NOW()),
    (100, 116, 117, 1, 2, '2', '四分之一决赛', '2026-01-24 14:30:00', NOW());

-- Semi Finals based on above winners (110, 113, 114, 117)
INSERT INTO b_match (tournament_id, team_a_id, team_b_id, score_a, score_b, status, round_name, match_time, create_time)
VALUES
    (100, 110, 113, 0, 0, '1', '半决赛', '2026-01-25 10:00:00', NOW()),
    (100, 114, 117, 0, 0, '0', '半决赛', '2026-01-25 13:00:00', NOW());
