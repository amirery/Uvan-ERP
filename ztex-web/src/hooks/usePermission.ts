import { useAuthStore } from '@/store/authStore'

/**
 * 权限 Hook，对应 Delphi Values.pas 中的权限判断函数
 * PJob 角色说明：
 *   A = 超级管理员
 *   B = 总经理
 *   C = 销售经理
 *   D = 业务员
 *   E = 采购
 *   F = 财务
 *   G = 仓库
 *   H = 生产
 *   I = 质检
 *   J = 客服
 *   K = 只读
 */
export function usePermission() {
  const user = useAuthStore((s) => s.user)

  const job = user?.job ?? ''
  const menuRights = user?.menuRights ?? ''
  const manType = user?.manType ?? 0
  const khJcList = user?.khJcList ?? ''

  // 对应 Values.IsAdmin()
  const isAdmin = () => job === 'A'

  // 对应 Values.IsManager()
  const isManager = () => ['A', 'B', 'C'].includes(job)

  // 对应 Values.HasRight(rightKey)
  const hasRight = (rightKey: string): boolean => {
    if (isAdmin()) return true
    return menuRights.includes(`;${rightKey};`)
  }

  // 判断是否能访问某个菜单模块
  const canAccess = (formName: string): boolean => {
    if (isAdmin()) return true
    return menuRights.includes(formName)
  }

  const canCreate = (formName: string) => hasRight(`${formName}:新建`)
  const canEdit = (formName: string) => hasRight(`${formName}:编辑`)
  const canDelete = (formName: string) => hasRight(`${formName}:删除`)
  const canPrint = (formName: string) => hasRight(`${formName}:打印`)
  const canExport = (formName: string) => hasRight(`${formName}:导出`)
  const canApprove = (formName: string) => hasRight(`${formName}:审核`)

  // 客户范围限制（对应 AllowAccessBill 中的 PKHJCStrs 检查）
  const isCustomerAllowed = (khJc: string): boolean => {
    if (isAdmin() || isManager()) return true
    if (!khJcList) return true
    return khJcList.split(';').includes(khJc)
  }

  return {
    job,
    manType,
    isAdmin,
    isManager,
    hasRight,
    canAccess,
    canCreate,
    canEdit,
    canDelete,
    canPrint,
    canExport,
    canApprove,
    isCustomerAllowed,
  }
}
