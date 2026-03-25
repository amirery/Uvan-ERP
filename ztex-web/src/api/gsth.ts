import apiClient from './client'

export interface GsthListItem {
  id: number
  简码: string | null
  简称: string | null
  中文名称: string
  英文名称: string | null
  默认: boolean | null
}

export interface GsthDetailDto {
  id: number
  简码: string | null
  简称: string | null
  中文名称: string | null
  英文名称: string | null
  英文全称: string | null
  中文地址: string | null
  英文地址: string | null
  公司代码: string | null
  海关代码: string | null
  法人代表: string | null
  委托代理人: string | null
  总经理: string | null
  电话: string | null
  传真: string | null
  邮编: string | null
  公司网址: string | null
  电子邮件: string | null
  开户银行: string | null
  国外开户银行: string | null
  开户行地址: string | null
  swifbic: string | null
  税号: string | null
  国内帐号: string | null
  国外帐号: string | null
  受益人资料: string | null
  受益人2: string | null
  默认: boolean | null
  类型: string | null
}

export interface SaveGsthRequest {
  简码?: string
  简称?: string
  中文名称?: string
  英文名称?: string
  英文全称?: string
  中文地址?: string
  英文地址?: string
  公司代码?: string
  海关代码?: string
  法人代表?: string
  委托代理人?: string
  总经理?: string
  电话?: string
  传真?: string
  邮编?: string
  公司网址?: string
  电子邮件?: string
  开户银行?: string
  国外开户银行?: string
  开户行地址?: string
  swifbic?: string
  税号?: string
  国内帐号?: string
  国外帐号?: string
  受益人资料?: string
  受益人2?: string
  默认?: boolean
  类型?: string
}

export const gsthApi = {
  list: () =>
    apiClient.get<GsthListItem[]>('/gsth').then(r => r.data),
  get: (id: number) =>
    apiClient.get<GsthDetailDto>(`/gsth/${id}`).then(r => r.data),
  create: (data: SaveGsthRequest) =>
    apiClient.post<GsthDetailDto>('/gsth', data).then(r => r.data),
  update: (id: number, data: SaveGsthRequest) =>
    apiClient.put<GsthDetailDto>(`/gsth/${id}`, data).then(r => r.data),
  delete: (id: number) =>
    apiClient.delete(`/gsth/${id}`),
}
