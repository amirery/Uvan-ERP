import apiClient from './client'

export interface DashboardStats {
  wxhtCount: number
  fhdCount: number
  rkCount: number
  ckCount: number
}

export interface MonthlyTrendItem {
  month: string
  wxht: number
  fhd: number
  rk: number
}

export const dashboardApi = {
  stats: () =>
    apiClient.get<DashboardStats>('/dashboard/stats').then(r => r.data),
  monthlyTrend: () =>
    apiClient.get<MonthlyTrendItem[]>('/dashboard/monthly-trend').then(r => r.data),
}
