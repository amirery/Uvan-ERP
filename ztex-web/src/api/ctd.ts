import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface CtdListItem {
  生产传递单号: string
  日期: string | null
  订单号: string | null
  客户订单号: string | null
  产品名称: string | null
  总数量: string | null
  交货日期: string | null
  业务员名称: string | null
  部门名称: string | null
  审批ok: boolean | null
  签审状态: string | null
  完成: boolean | null
}

export interface CtdLineDto {
  序号: string
  产品编号: string
  产品名称: string | null
  颜色: string | null
  产品规格: string | null
  数量: number | null
  数量单位: string | null
  裁剪数: number | null
  缝纫数: number | null
  检验数: number | null
  包装数: number | null
  箱数: number | null
  装箱数量: number | null
  备注: string | null
}

export interface CtdDetail {
  生产传递单号: string
  日期: string | null
  订单号: string | null
  客户订单号: string | null
  产品名称: string | null
  总数量: string | null
  下单日期: string | null
  交货日期: string | null
  胚布日期: string | null
  色胚日期: string | null
  辅料日期: string | null
  面料要求: string | null
  面布: string | null
  辅料明细: string | null
  包装要求: string | null
  做工要求: string | null
  备注: string | null
  业务员名称: string | null
  部门名称: string | null
  生产工厂: string | null
  审批ok: boolean | null
  签审状态: string | null
  完成: boolean | null
  lines: CtdLineDto[]
}

export type SaveCtdLineRequest = Partial<Omit<CtdLineDto, '序号'>> & { 序号?: string }

export interface SaveCtdRequest {
  日期?: string
  订单号?: string
  客户订单号?: string
  产品名称?: string
  总数量?: string
  下单日期?: string
  交货日期?: string
  胚布日期?: string
  色胚日期?: string
  辅料日期?: string
  面料要求?: string
  面布?: string
  辅料明细?: string
  包装要求?: string
  做工要求?: string
  备注?: string
  业务员名称?: string
  部门名称?: string
  生产工厂?: string
  lines: SaveCtdLineRequest[]
}

export const ctdApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<CtdListItem>>('/ctd', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<CtdDetail>(`/ctd/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/ctd/next-no').then((r) => r.data.no),
  create: (data: SaveCtdRequest) =>
    apiClient.post<CtdDetail>('/ctd', data).then((r) => r.data),
  update: (no: string, data: SaveCtdRequest) =>
    apiClient.put<CtdDetail>(`/ctd/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/ctd/${encodeURIComponent(no)}`),
}
