import apiClient from './client'

export interface PageResult<T> { items: T[]; total: number }

export interface QcListItem {
  uuid: string
  日期?: string
  检验员?: string
  订单号?: string
  半成品?: string
  部门名称?: string
  业务员名称?: string
  签审状态?: string
}

export interface QcLineDto {
  序号: string
  检验日期?: string
  订单号?: string
  工序?: string
  产品名称?: string
  产品尺寸?: string
  订单数量?: number
  抽检数?: number
  次品数?: number
  问题点?: string
  备注?: string
}

export interface QcDetailDto extends QcListItem {
  lines: QcLineDto[]
}

export interface SaveQcLineRequest {
  序号?: string
  检验日期?: string
  订单号?: string
  工序?: string
  产品名称?: string
  产品尺寸?: string
  订单数量?: number
  抽检数?: number
  次品数?: number
  问题点?: string
  备注?: string
}

export interface SaveQcRequest {
  日期?: string
  检验员?: string
  订单号?: string
  半成品?: string
  部门名称?: string
  业务员名称?: string
  lines: SaveQcLineRequest[]
}

export const qcApi = {
  list: (p: { page: number; pageSize: number; search?: string }) =>
    apiClient.get<PageResult<QcListItem>>('/qc', { params: p }).then(r => r.data),
  get: (uuid: string) =>
    apiClient.get<QcDetailDto>(`/qc/${uuid}`).then(r => r.data),
  create: (req: SaveQcRequest) =>
    apiClient.post<{ uuid: string }>('/qc', req).then(r => r.data),
  update: (uuid: string, req: SaveQcRequest) =>
    apiClient.put(`/qc/${uuid}`, req),
  delete: (uuid: string) =>
    apiClient.delete(`/qc/${uuid}`),
}
