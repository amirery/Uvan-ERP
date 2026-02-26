import apiClient from './client';

export interface UserListItem {
  userId: string;
  userName: string;
  job?: string;
  deptCode?: string;
  deptName?: string;
  status?: string;
  seqNo?: number;
}

export interface UserDetail {
  userId: string;
  userName: string;
  englishName?: string;
  gender?: boolean;
  deptCode?: string;
  deptName?: string;
  email?: string;
  phone?: string;
  job?: string;
  manType?: string;
  menuRights?: string;
  btnRights?: string;
  status?: string;
  bindFactory?: string;
  companyCode?: string;
  khJcList?: string;
  approvalManager?: string;
  seqNo?: number;
}

export interface CreateUserRequest extends Omit<UserDetail, 'userId' | 'seqNo'> {
  userId: string;
  password: string;
}

export type UpdateUserRequest = Omit<UserDetail, 'userId' | 'seqNo'>;

export interface UserListParams {
  page?: number;
  pageSize?: number;
  search?: string;
  deptCode?: string;
  status?: string;
}

export interface PageResult<T> {
  items: T[];
  total: number;
}

export interface DeptOption {
  code: string;
  name: string;
}

export const userApi = {
  list: (params: UserListParams) =>
    apiClient.get<PageResult<UserListItem>>('/users', { params }).then(r => r.data),

  get: (id: string) =>
    apiClient.get<UserDetail>(`/users/${id}`).then(r => r.data),

  create: (data: CreateUserRequest) =>
    apiClient.post<UserDetail>('/users', data).then(r => r.data),

  update: (id: string, data: UpdateUserRequest) =>
    apiClient.put<UserDetail>(`/users/${id}`, data).then(r => r.data),

  delete: (id: string) =>
    apiClient.delete(`/users/${id}`).then(r => r.data),

  resetPassword: (id: string, newPassword: string) =>
    apiClient.post(`/users/${id}/reset-password`, { newPassword }).then(r => r.data),
};

export const deptApi = {
  list: () => apiClient.get<DeptOption[]>('/depts').then(r => r.data),
};
