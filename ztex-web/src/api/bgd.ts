import apiClient from './client'

export interface BgdListItem {
  报工单号: string
  日期: string | null
  生产部门: string | null
  关联订单号: string | null
  报工总产量: number | null
  报工产品名称: string | null
  生产人员: string | null
  制单人员: string | null
  签审状态: string | null
  完成: boolean | null
}

export interface BgdLineItem {
  id: number
  订单号: string | null
  生产传递单号: string | null
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  日期: string | null
  员工姓名: string | null
  工序: string | null
  产量: number | null
}

export interface BgdDetailDto {
  报工单号: string
  日期: string | null
  生产部门: string | null
  关联订单号: string | null
  报工总产量: number | null
  报工产品名称: string | null
  生产人员: string | null
  制单人员: string | null
  制单部门: string | null
  提交: boolean | null
  经理审核: boolean | null
  总经理审核: boolean | null
  签审状态: string | null
  完成: boolean | null
  明细: BgdLineItem[]
}

export interface SaveBgdRequest {
  日期?: string
  生产部门?: string
  关联订单号?: string
  报工总产量?: number
  报工产品名称?: string
  生产人员?: string
  制单人员?: string
  制单部门?: string
}

export const bgdApi = {
  list: (params: { search?: string; page?: number; pageSize?: number }) =>
    apiClient.get<{ items: BgdListItem[]; total: number }>('/bgd', { params }).then(r => r.data),
  get: (no: string) =>
    apiClient.get<BgdDetailDto>(`/bgd/${encodeURIComponent(no)}`).then(r => r.data),
  create: (data: SaveBgdRequest) =>
    apiClient.post<BgdDetailDto>('/bgd', data).then(r => r.data),
  update: (no: string, data: SaveBgdRequest) =>
    apiClient.put<BgdDetailDto>(`/bgd/${encodeURIComponent(no)}`, data).then(r => r.data),
  delete: (no: string) =>
    apiClient.delete(`/bgd/${encodeURIComponent(no)}`),
}
