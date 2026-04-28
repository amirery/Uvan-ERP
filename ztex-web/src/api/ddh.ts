import apiClient from './client'

export interface DdhListItem {
  id: number
  订单号: string
  日期: string | null
  订单来源: string | null
  客户订单号: string | null
  客户简称: string | null
  产品名称: string | null
  数量: string | null
  订单状态: string | null
  工厂交期: string | null
  船期: string | null
  操作人: string | null
  理单人员: string | null
  工厂已完成: boolean | null
  面料情况: string | null
  辅料情况: string | null
  产品类别: string | null
  已完成数量: number | null
  订单备注: string | null
}

export interface DdhDetailDto {
  id: number
  订单号: string
  号码类型: string | null
  日期: string | null
  订单来源: string | null
  客户订单号: string | null
  客户编号: string | null
  客户简称: string | null
  客户名称: string | null
  产品编号: string | null
  产品名称: string | null
  数量: string | null
  目的港: string | null
  下单日期: string | null
  工厂交期: string | null
  船期: string | null
  加工单位: string | null
  操作人: string | null
  部门编号: string | null
  部门名称: string | null
  业务员编号: string | null
  业务员名称: string | null
  理单人员: string | null
  工厂: string | null
  订单状态: string | null
  签审状态: string | null
  完成: boolean | null
  工厂已完成: boolean | null
  面料情况: string | null
  辅料情况: string | null
  订单备注: string | null
  备注: string | null
  产品类别: string | null
  产品款式: string | null
  所属公司: string | null
  销售金额: number | null
}

export interface SaveDdhRequest {
  号码类型?: string
  日期?: string
  订单来源?: string
  客户订单号?: string
  客户编号?: string
  客户简称?: string
  客户名称?: string
  产品编号?: string
  产品名称?: string
  数量?: string
  目的港?: string
  下单日期?: string
  工厂交期?: string
  船期?: string
  加工单位?: string
  操作人?: string
  部门编号?: string
  部门名称?: string
  业务员编号?: string
  业务员名称?: string
  理单人员?: string
  工厂?: string
  订单状态?: string
  签审状态?: string
  完成?: boolean
  工厂已完成?: boolean
  面料情况?: string
  辅料情况?: string
  订单备注?: string
  备注?: string
  产品类别?: string
  产品款式?: string
  所属公司?: string
  销售金额?: number
}

export const ddhApi = {
  list: (params: { search?: string; dateFrom?: string; dateTo?: string; page?: number; pageSize?: number; [key: string]: unknown }) =>
    apiClient.get<{ items: DdhListItem[]; total: number }>('/ddh', { params }).then(r => r.data),
  get: (id: number) =>
    apiClient.get<DdhDetailDto>(`/ddh/${id}`).then(r => r.data),
  create: (data: SaveDdhRequest) =>
    apiClient.post<DdhDetailDto>('/ddh', data).then(r => r.data),
  update: (id: number, data: SaveDdhRequest) =>
    apiClient.put<DdhDetailDto>(`/ddh/${id}`, data).then(r => r.data),
  delete: (id: number) =>
    apiClient.delete(`/ddh/${id}`),
}
