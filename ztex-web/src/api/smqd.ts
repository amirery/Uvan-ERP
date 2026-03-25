import apiClient from './client'

export interface SmqdItem {
  id: number
  gunId: string | null
  scanDate: string | null
  uuid: string | null
  qrcode: string | null
  scm: string | null
  empFac: string | null
  facRoom: string | null
  depart: string | null
  empXm: string | null
  gxMc: string | null
  orderNo: string | null
}

export const smqdApi = {
  list: (params: { search?: string; page?: number; pageSize?: number }) =>
    apiClient.get<{ items: SmqdItem[]; total: number }>('/smqd', { params }).then(r => r.data),
}
