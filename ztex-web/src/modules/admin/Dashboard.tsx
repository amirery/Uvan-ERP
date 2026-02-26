import { useEffect, useRef } from 'react'
import { Card, Row, Col, Statistic, Typography, Spin } from 'antd'
import {
  FileTextOutlined,
  CarOutlined,
  InboxOutlined,
  ExportOutlined,
} from '@ant-design/icons'
import { useQuery } from '@tanstack/react-query'
import * as echarts from 'echarts'
import { useAuthStore } from '@/store/authStore'
import { dashboardApi } from '@/api/dashboard'

export default function Dashboard() {
  const user = useAuthStore((s) => s.user)
  const chartRef = useRef<HTMLDivElement>(null)

  const { data: stats, isLoading: statsLoading } = useQuery({
    queryKey: ['dashboard-stats'],
    queryFn: dashboardApi.stats,
  })

  const { data: trend } = useQuery({
    queryKey: ['dashboard-trend'],
    queryFn: dashboardApi.monthlyTrend,
  })

  useEffect(() => {
    if (!chartRef.current || !trend) return
    const chart = echarts.init(chartRef.current)
    chart.setOption({
      tooltip: { trigger: 'axis' },
      legend: { data: ['外销合同', '发货单', '入库单'] },
      grid: { left: 40, right: 20, top: 40, bottom: 30 },
      xAxis: {
        type: 'category',
        data: trend.map(t => t.month),
        axisLabel: { fontSize: 12 },
      },
      yAxis: { type: 'value', minInterval: 1 },
      series: [
        {
          name: '外销合同',
          type: 'bar',
          data: trend.map(t => t.wxht),
          itemStyle: { color: '#4096ff' },
        },
        {
          name: '发货单',
          type: 'bar',
          data: trend.map(t => t.fhd),
          itemStyle: { color: '#52c41a' },
        },
        {
          name: '入库单',
          type: 'line',
          data: trend.map(t => t.rk),
          smooth: true,
          itemStyle: { color: '#fa8c16' },
        },
      ],
    })
    const handleResize = () => chart.resize()
    window.addEventListener('resize', handleResize)
    return () => {
      window.removeEventListener('resize', handleResize)
      chart.dispose()
    }
  }, [trend])

  return (
    <div>
      <Typography.Title level={4} style={{ marginTop: 0 }}>
        工作台
      </Typography.Title>
      <Typography.Text type="secondary" style={{ display: 'block', marginBottom: 24 }}>
        欢迎回来，{user?.userName}（{user?.deptName}）— {new Date().toLocaleDateString('zh-CN')}
      </Typography.Text>

      <Spin spinning={statsLoading}>
        <Row gutter={[16, 16]}>
          <Col xs={24} sm={12} lg={6}>
            <Card>
              <Statistic
                title="本月外销合同"
                value={stats?.wxhtCount ?? 0}
                prefix={<FileTextOutlined style={{ color: '#4096ff' }} />}
                valueStyle={{ color: '#4096ff' }}
              />
            </Card>
          </Col>
          <Col xs={24} sm={12} lg={6}>
            <Card>
              <Statistic
                title="本月发货单"
                value={stats?.fhdCount ?? 0}
                prefix={<CarOutlined style={{ color: '#52c41a' }} />}
                valueStyle={{ color: '#52c41a' }}
              />
            </Card>
          </Col>
          <Col xs={24} sm={12} lg={6}>
            <Card>
              <Statistic
                title="本月入库单"
                value={stats?.rkCount ?? 0}
                prefix={<InboxOutlined style={{ color: '#fa8c16' }} />}
                valueStyle={{ color: '#fa8c16' }}
              />
            </Card>
          </Col>
          <Col xs={24} sm={12} lg={6}>
            <Card>
              <Statistic
                title="本月出库单"
                value={stats?.ckCount ?? 0}
                prefix={<ExportOutlined style={{ color: '#722ed1' }} />}
                valueStyle={{ color: '#722ed1' }}
              />
            </Card>
          </Col>
        </Row>
      </Spin>

      <Card title="近6个月业务趋势" style={{ marginTop: 16 }}>
        <div ref={chartRef} style={{ height: 300 }} />
      </Card>
    </div>
  )
}
