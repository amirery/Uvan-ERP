import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface GysListItem {
  供应商id: string
  供应商编号: string | null
  填表日期: string | null
  供应商名称: string | null
  供应商地址: string | null
  联系人: string | null
  联系电话: string | null
  供应商类型: string | null
  业务员名称: string | null
  签审状态: string | null
}

export interface GysDetailDto {
  供应商id: string
  供应商编号: string | null
  填表日期: string | null
  供应商名称: string | null
  供应商地址: string | null
  法人名称: string | null
  联系电话: string | null
  联系人: string | null
  注册资本额: string | null
  建厂登记日期: string | null
  占地面积: string | null
  开户银行: string | null
  银行账户: string | null
  质量认证体系: string | null
  企业固定资产: string | null
  员工人数: string | null
  年销售总额: string | null
  供应商类型: string | null
  首单采购产品: string | null
  质量把控流程: string | null
  提交: boolean | null
  签审状态: string | null
  部门名称: string | null
  业务员名称: string | null
}

export interface SaveGysRequest {
  供应商编号?: string
  填表日期?: string
  供应商名称?: string
  供应商地址?: string
  法人名称?: string
  联系电话?: string
  联系人?: string
  注册资本额?: string
  建厂登记日期?: string
  占地面积?: string
  开户银行?: string
  银行账户?: string
  质量认证体系?: string
  企业固定资产?: string
  员工人数?: string
  年销售总额?: string
  供应商类型?: string
  首单采购产品?: string
  质量把控流程?: string
  部门名称?: string
  业务员名称?: string
}

export const gysApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<GysListItem>>('/gys', { params }).then(r => r.data),
  get: (id: string) =>
    apiClient.get<GysDetailDto>(`/gys/${encodeURIComponent(id)}`).then(r => r.data),
  create: (data: SaveGysRequest) =>
    apiClient.post<GysDetailDto>('/gys', data).then(r => r.data),
  update: (id: string, data: SaveGysRequest) =>
    apiClient.put<GysDetailDto>(`/gys/${encodeURIComponent(id)}`, data).then(r => r.data),
  delete: (id: string) =>
    apiClient.delete(`/gys/${encodeURIComponent(id)}`),
}
