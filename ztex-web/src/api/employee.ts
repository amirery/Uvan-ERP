import apiClient from './client'

export interface EmployeeListItem {
  SysId: string
  编号?: string
  姓名?: string
  所属公司?: string
  所属部门?: string
  性别?: string
  入职日期?: string
  岗位级别?: string
  启用?: boolean
}

export interface EmployeeDetail {
  SysId: string
  编号?: string
  姓名?: string
  所属公司?: string
  所属部门?: string
  性别?: string
  出生年月?: string
  身份证号?: string
  联系电话?: string
  电子邮箱?: string
  入职日期?: string
  合同到期日期?: string
  基本工资?: number
  月工资?: number
  岗位级别?: string
  启用?: boolean
}

export interface SaveEmployeeRequest {
  编号?: string
  姓名?: string
  所属公司?: string
  所属部门?: string
  性别?: string
  出生年月?: string
  身份证号?: string
  联系电话?: string
  电子邮箱?: string
  入职日期?: string
  合同到期日期?: string
  基本工资?: number
  月工资?: number
  岗位级别?: string
  启用?: boolean
}

export interface PageResult<T> {
  total: number
  items: T[]
}

export const employeeApi = {
  list: (params: {
    page: number
    pageSize: number
    search?: string
  }) => apiClient.get<PageResult<EmployeeListItem>>('/employee', { params }).then(r => r.data),

  get: (id: string) =>
    apiClient.get<EmployeeDetail>(`/employee/${id}`).then(r => r.data),

  create: (data: SaveEmployeeRequest) =>
    apiClient.post<EmployeeDetail>('/employee', data).then(r => r.data),

  update: (id: string, data: SaveEmployeeRequest) =>
    apiClient.put<EmployeeDetail>(`/employee/${id}`, data).then(r => r.data),

  delete: (id: string) =>
    apiClient.delete(`/employee/${id}`),
}
