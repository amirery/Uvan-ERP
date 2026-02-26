// 通用单据类型
export interface PageResult<T> {
  items: T[]
  total: number
  page: number
  pageSize: number
}

export interface ApiResponse<T = void> {
  success: boolean
  data?: T
  message?: string
  code?: number
}

// 签核记录（对应 签核记录表）
export interface ApprovalRecord {
  id: number
  billType: string
  billNo: string
  level: number         // 签核级别
  approverCode: string
  approverName: string
  result: 'pending' | 'approved' | 'rejected'
  comment: string
  approvedAt?: string
}

// 附件
export interface Attachment {
  id: number
  fileName: string
  fileSize: number
  uploadedAt: string
  url: string
}
