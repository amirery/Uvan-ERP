import apiClient from './client';

export interface CustomerListItem {
  customerNo: string;
  shortName?: string;
  fullName?: string;
  englishName?: string;
  type?: string;
  country?: string;
  contact?: string;
  phone?: string;
  disabled?: boolean;
}

export interface CustomerDetail {
  customerNo: string;
  shortName?: string;
  fullName?: string;
  englishName?: string;
  phone?: string;
  fax?: string;
  mobile?: string;
  email?: string;
  website?: string;
  address?: string;
  englishAddress?: string;
  country?: string;
  province?: string;
  city?: string;
  postCode?: string;
  type?: string;
  contact?: string;
  legalRep?: string;
  bank?: string;
  bankAccount?: string;
  remark?: string;
  disabled?: boolean;
  createdDate?: string;
}

export type SaveCustomerRequest = Omit<CustomerDetail, 'disabled' | 'createdDate'> & {
  customerNo: string;
};

export const customerApi = {
  list: (params: {
    page?: number; pageSize?: number;
    search?: string; type?: string; disabled?: boolean;
  }) => apiClient.get<{ items: CustomerListItem[]; total: number }>('/customers', { params }).then(r => r.data),

  search: (q: string, limit = 30) =>
    apiClient.get<CustomerListItem[]>('/customers/search', { params: { q, limit } }).then(r => r.data),

  get: (id: string) =>
    apiClient.get<CustomerDetail>(`/customers/${id}`).then(r => r.data),

  create: (data: SaveCustomerRequest) =>
    apiClient.post<CustomerDetail>('/customers', data).then(r => r.data),

  update: (id: string, data: SaveCustomerRequest) =>
    apiClient.put<CustomerDetail>(`/customers/${id}`, data).then(r => r.data),

  toggleDisabled: (id: string, disabled: boolean) =>
    apiClient.post(`/customers/${id}/toggle-disabled`, { disabled }).then(r => r.data),
};
