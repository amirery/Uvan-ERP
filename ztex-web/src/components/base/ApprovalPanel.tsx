import { useState } from 'react'
import { Timeline, Button, Modal, Input, Tag, Space, Typography, Spin } from 'antd'
import { CheckCircleOutlined, CloseCircleOutlined, ClockCircleOutlined } from '@ant-design/icons'
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query'
import apiClient from '@/api/client'
import { usePermission } from '@/hooks/usePermission'
import type { ApprovalRecord } from '@/types/bill'

interface ApprovalPanelProps {
  billType: string   // 单据类型，如 'wxht'
  billNo: string     // 单据号
  readonly?: boolean
}

const statusConfig = {
  pending: { color: 'processing', icon: <ClockCircleOutlined />, label: '待审核' },
  approved: { color: 'success', icon: <CheckCircleOutlined />, label: '已通过' },
  rejected: { color: 'error', icon: <CloseCircleOutlined />, label: '已拒绝' },
} as const

export default function ApprovalPanel({ billType, billNo, readonly }: ApprovalPanelProps) {
  const { canApprove } = usePermission()
  const queryClient = useQueryClient()
  const [rejectVisible, setRejectVisible] = useState(false)
  const [rejectReason, setRejectReason] = useState('')

  const { data: records, isLoading } = useQuery<ApprovalRecord[]>({
    queryKey: ['approval', billType, billNo],
    queryFn: () =>
      apiClient.get(`/bills/${billType}/${billNo}/approvals`).then((r) => r.data),
    enabled: !!billNo,
  })

  const approveMutation = useMutation({
    mutationFn: (comment: string) =>
      apiClient.post(`/bills/${billType}/${billNo}/approve`, { comment }),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['approval', billType, billNo] })
    },
  })

  const rejectMutation = useMutation({
    mutationFn: (comment: string) =>
      apiClient.post(`/bills/${billType}/${billNo}/reject`, { comment }),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['approval', billType, billNo] })
      setRejectVisible(false)
      setRejectReason('')
    },
  })

  if (isLoading) return <Spin />

  const pendingRecord = records?.find((r) => r.result === 'pending')
  const showActions = !readonly && canApprove(billType) && !!pendingRecord

  return (
    <div>
      <Typography.Text strong style={{ display: 'block', marginBottom: 12 }}>
        签核记录
      </Typography.Text>

      <Timeline
        items={records?.map((r) => ({
          dot: statusConfig[r.result].icon,
          color: statusConfig[r.result].color,
          children: (
            <div>
              <Space>
                <Typography.Text strong>{r.approverName}</Typography.Text>
                <Tag color={statusConfig[r.result].color}>
                  {statusConfig[r.result].label}
                </Tag>
                <Typography.Text type="secondary" style={{ fontSize: 12 }}>
                  {r.approvedAt ? new Date(r.approvedAt).toLocaleString('zh-CN') : '待处理'}
                </Typography.Text>
              </Space>
              {r.comment && (
                <Typography.Paragraph
                  style={{ margin: '4px 0 0', fontSize: 12, color: '#666' }}
                >
                  {r.comment}
                </Typography.Paragraph>
              )}
            </div>
          ),
        })) ?? []}
      />

      {showActions && (
        <Space style={{ marginTop: 12 }}>
          <Button
            type="primary"
            size="small"
            loading={approveMutation.isPending}
            onClick={() => approveMutation.mutate('')}
          >
            通过
          </Button>
          <Button
            danger
            size="small"
            onClick={() => setRejectVisible(true)}
          >
            拒绝
          </Button>
        </Space>
      )}

      <Modal
        title="拒绝原因"
        open={rejectVisible}
        onCancel={() => setRejectVisible(false)}
        onOk={() => rejectMutation.mutate(rejectReason)}
        confirmLoading={rejectMutation.isPending}
        okText="确认拒绝"
        okButtonProps={{ danger: true }}
      >
        <Input.TextArea
          rows={3}
          placeholder="请输入拒绝原因..."
          value={rejectReason}
          onChange={(e) => setRejectReason(e.target.value)}
        />
      </Modal>
    </div>
  )
}
