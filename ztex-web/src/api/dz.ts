import apiClient from './client'

export interface PageResult<T> {
  items: T[]
  total: number
}

export interface DzListItem {
  发票号: string
  合同号: string | null
  总金额: number | null
  总数量: number | null
  结汇日期: string | null
  结汇金额: number | null
  换汇率: number | null
  财务审核: boolean | null
  审核人: string | null
}

export interface DzDetail {
  发票号: string
  合同号: string | null
  折扣金额: number | null
  预付款金额: number | null
  余额: number | null
  总数量: number | null
  总件数: number | null
  总体积: number | null
  总金额: number | null
  总毛重: number | null
  总净重: number | null
  Fob价: number | null
  换汇率: number | null
  当天汇率: number | null
  结汇日期: string | null
  结汇金额: number | null
  划汇日期: string | null
  划汇金额: number | null
  预计回款日期: string | null
  预计收汇金额: number | null
  运费金额: number | null
  运费条款: string | null
  人民币运费: number | null
  保险金额: number | null
  保费: number | null
  费率: number | null
  佣金百分比: number | null
  佣金: number | null
  出口退税率: number | null
  退税金额: number | null
  银行费用: number | null
  销售成本: number | null
  提单: boolean | null
  发票: boolean | null
  装箱单: boolean | null
  保险单: boolean | null
  质检单: boolean | null
  Forma: boolean | null
  一般产地证: boolean | null
  其他单据: string | null
  单据特殊要求: string | null
  财务审核: boolean | null
  审核人: string | null
  录入员: string | null
  备注1: string | null
  备注2: string | null
  总备注: string | null
}

export interface SaveDzRequest {
  合同号?: string
  折扣金额?: number
  预付款金额?: number
  总数量?: number
  总件数?: number
  总体积?: number
  总金额?: number
  总毛重?: number
  总净重?: number
  Fob价?: number
  换汇率?: number
  当天汇率?: number
  结汇日期?: string
  结汇金额?: number
  划汇日期?: string
  划汇金额?: number
  预计回款日期?: string
  预计收汇金额?: number
  运费金额?: number
  运费条款?: string
  人民币运费?: number
  保险金额?: number
  保费?: number
  费率?: number
  佣金百分比?: number
  佣金?: number
  出口退税率?: number
  退税金额?: number
  银行费用?: number
  销售成本?: number
  提单?: boolean
  发票?: boolean
  装箱单?: boolean
  保险单?: boolean
  质检单?: boolean
  Forma?: boolean
  一般产地证?: boolean
  其他单据?: string
  单据特殊要求?: string
  录入员?: string
  备注1?: string
  备注2?: string
  总备注?: string
}

export const dzApi = {
  list: (params: { page?: number; pageSize?: number; search?: string }) =>
    apiClient.get<PageResult<DzListItem>>('/dz', { params }).then((r) => r.data),
  get: (no: string) =>
    apiClient.get<DzDetail>(`/dz/${encodeURIComponent(no)}`).then((r) => r.data),
  nextNo: () =>
    apiClient.get<{ no: string }>('/dz/next-no').then((r) => r.data.no),
  create: (data: SaveDzRequest) =>
    apiClient.post<DzDetail>('/dz', data).then((r) => r.data),
  update: (no: string, data: SaveDzRequest) =>
    apiClient.put<DzDetail>(`/dz/${encodeURIComponent(no)}`, data).then((r) => r.data),
  delete: (no: string) =>
    apiClient.delete(`/dz/${encodeURIComponent(no)}`),
}
