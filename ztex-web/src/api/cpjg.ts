import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface CpjgListItem {
  合同号: string
  日期: string | null
  订单号: string | null
  供方简称: string | null
  品名简述: string | null
  总数量: number | null
  总金额: number | null
  交货日期: string | null
  部门名称: string | null
  业务员名称: string | null
  审批状态: string | null
  审批ok: boolean | null
}

export interface CpjgLineDto {
  序号: string
  产品编号: string | null
  产品名称: string | null
  产品规格: string | null
  颜色: string | null
  花型编号: string | null
  外型尺寸: string | null
  门幅: string | null
  克重: string | null
  数量: number | null
  数量单位: string | null
  计价方式: string | null
  含税单价: number | null
  含税金额: number | null
  坯布需用量: number | null
  坯布数量: number | null
  入库数量: number | null
  交货时间: string | null
  工序: string | null
  加工类型: string | null
  备注: string | null
}

export interface CpjgDetail {
  合同号: string
  日期: string | null
  订单号: string | null
  交货日期: string | null
  品名简述: string | null
  签订地址: string | null
  合同条款: string | null
  供方编号: string | null
  供方简称: string | null
  供方名称: string | null
  供方代表人: string | null
  供方电话: string | null
  需方简称: string | null
  需方名称: string | null
  需方代表人: string | null
  部门名称: string | null
  业务员名称: string | null
  制单员名称: string | null
  合计数量: number | null
  合计金额: number | null
  损耗率: number | null
  签审状态: string | null
  审批ok: boolean | null
  备注: string | null
  lines: CpjgLineDto[]
}

export type SaveCpjgLineRequest = Partial<Omit<CpjgLineDto, '序号'>> & { 序号?: string }

export interface SaveCpjgRequest {
  订单号?: string
  日期?: string
  交货日期?: string
  品名简述?: string
  签订地址?: string
  合同条款?: string
  供方编号?: string
  供方简称?: string
  供方名称?: string
  供方代表人?: string
  供方电话?: string
  需方简称?: string
  需方名称?: string
  需方代表人?: string
  部门名称?: string
  业务员名称?: string
  制单员名称?: string
  合计数量?: number
  合计金额?: number
  损耗率?: number
  备注?: string
  lines: SaveCpjgLineRequest[]
}

export const cpjgApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<CpjgListItem>>('/cpjg', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<CpjgDetail>(`/cpjg/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/cpjg/next-no').then((r) => r.data.no),
  create: (data: SaveCpjgRequest) =>
    apiClient.post<CpjgDetail>('/cpjg', data).then((r) => r.data),
  update: (no: string, data: SaveCpjgRequest) =>
    apiClient.put<CpjgDetail>(`/cpjg/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/cpjg/${encodeURIComponent(no)}`),
}
