// 对应 Delphi Values.pas 中的全局变量
export interface UserInfo {
  userId: string        // PUserId
  userName: string      // PuserName
  deptCode: string      // PbmBh
  deptName: string      // Pbmmc
  job: string           // PJob: A=超级管理员 B=总经理 C=销售经理 D=业务员 E=采购 ...
  manType: number       // ManType: 0=内部员工 1=供应商 3=客户
  menuRights: string    // PMenu: 分号分隔的菜单权限列表
  bindFactory: string   // PBindFac: 绑定工厂编号
  khJcList: string      // PKHJCStrs: 允许访问的客户简称列表（分号分隔）
  companyCode: string   // PGSDM: 公司代码
}

// 对应 Delphi TBllState
export type BillState = 'new' | 'edit' | 'readonly' | 'examine'

export interface LoginRequest {
  username: string
  password: string
}

export interface LoginResponse {
  accessToken: string
  user: UserInfo
}
