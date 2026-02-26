import apiClient from './client';

export interface ProductItem {
  productNo: string;
  productName?: string;
  chineseName?: string;
  spec?: string;
  unit?: string;
  category?: string;
  customerShortName?: string;
  itemNo?: string;
  englishName?: string;
  barcode?: string;
  remark?: string;
}

export const productApi = {
  list: (params: {
    page?: number; pageSize?: number;
    search?: string; category?: string; customerShortName?: string;
  }) => apiClient.get<{ items: ProductItem[]; total: number }>('/products', { params }).then(r => r.data),

  search: (q: string, customerShortName?: string, limit = 30) =>
    apiClient.get<ProductItem[]>('/products/search', {
      params: { q, customerShortName, limit },
    }).then(r => r.data),

  get: (id: string) =>
    apiClient.get<ProductItem>(`/products/${id}`).then(r => r.data),
};

export interface EmployeeItem {
  sysId: string;
  empNo?: string;
  name?: string;
  dept?: string;
  gender?: string;
  active?: boolean;
}

export const employeeApi = {
  list: (params: { page?: number; pageSize?: number; search?: string; dept?: string }) =>
    apiClient.get<{ items: EmployeeItem[]; total: number }>('/employees', { params }).then(r => r.data),

  search: (q: string, limit = 30) =>
    apiClient.get<EmployeeItem[]>('/employees/search', { params: { q, limit } }).then(r => r.data),
};
