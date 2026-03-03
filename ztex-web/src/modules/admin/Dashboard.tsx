import { useEffect, useRef } from 'react'
import { Card, Row, Col, Typography, Spin } from 'antd'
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

const statCards = [
  {
    key: 'wxhtCount',
    title: '本月外销合同',
    subtitle: '单',
    icon: <FileTextOutlined style={{ color: 'white', fontSize: 18 }} />,
    color: '#4f46e5',
    gradient: 'linear-gradient(135deg, #4f46e5 0%, #6366f1 100%)',
  },
  {
    key: 'fhdCount',
    title: '本月发货单',
    subtitle: '票',
    icon: <CarOutlined style={{ color: 'white', fontSize: 18 }} />,
    color: '#10b981',
    gradient: 'linear-gradient(135deg, #10b981 0%, #34d399 100%)',
  },
  {
    key: 'rkCount',
    title: '本月入库单',
    subtitle: '单',
    icon: <InboxOutlined style={{ color: 'white', fontSize: 18 }} />,
    color: '#f59e0b',
    gradient: 'linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%)',
  },
  {
    key: 'ckCount',
    title: '本月出库单',
    subtitle: '单',
    icon: <ExportOutlined style={{ color: 'white', fontSize: 18 }} />,
    color: '#8b5cf6',
    gradient: 'linear-gradient(135deg, #8b5cf6 0%, #a78bfa 100%)',
  },
]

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
      tooltip: {
        trigger: 'axis',
        backgroundColor: 'rgba(255,255,255,0.95)',
        borderColor: '#e5e7eb',
        borderWidth: 1,
        textStyle: { color: '#374151' },
        extraCssText: 'box-shadow: 0 4px 12px rgba(0,0,0,0.1); border-radius: 8px;',
      },
      legend: {
        data: ['外销合同', '发货单', '入库单'],
        top: 0,
        right: 0,
        textStyle: { color: '#6b7280', fontSize: 12 },
      },
      grid: { left: 40, right: 20, top: 36, bottom: 30 },
      xAxis: {
        type: 'category',
        data: trend.map(t => t.month),
        axisLabel: { fontSize: 12, color: '#9ca3af' },
        axisLine: { lineStyle: { color: '#e5e7eb' } },
        axisTick: { show: false },
      },
      yAxis: {
        type: 'value',
        minInterval: 1,
        axisLabel: { color: '#9ca3af', fontSize: 12 },
        splitLine: { lineStyle: { color: '#f3f4f6', type: 'dashed' } },
      },
      series: [
        {
          name: '外销合同',
          type: 'bar',
          data: trend.map(t => t.wxht),
          barMaxWidth: 32,
          itemStyle: { color: '#4f46e5', borderRadius: [4, 4, 0, 0] },
        },
        {
          name: '发货单',
          type: 'bar',
          data: trend.map(t => t.fhd),
          barMaxWidth: 32,
          itemStyle: { color: '#10b981', borderRadius: [4, 4, 0, 0] },
        },
        {
          name: '入库单',
          type: 'line',
          data: trend.map(t => t.rk),
          smooth: true,
          symbol: 'circle',
          symbolSize: 6,
          lineStyle: { color: '#f59e0b', width: 2 },
          itemStyle: { color: '#f59e0b', borderColor: 'white', borderWidth: 2 },
          areaStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: 'rgba(245,158,11,0.15)' },
              { offset: 1, color: 'rgba(245,158,11,0)' },
            ]),
          },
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

  const today = new Date().toLocaleDateString('zh-CN', { year: 'numeric', month: 'long', day: 'numeric' })

  return (
    <div>
      {/* 页面标题区 */}
      <div style={{ marginBottom: 24 }}>
        <Typography.Title level={4} style={{ margin: 0, color: '#111827' }}>
          工作台
        </Typography.Title>
        <Typography.Text style={{ color: '#9ca3af', fontSize: 13 }}>
          欢迎回来，{user?.userName}（{user?.deptName}）— {today}
        </Typography.Text>
      </div>

      {/* 统计卡片 */}
      <Spin spinning={statsLoading}>
        <Row gutter={[16, 16]}>
          {statCards.map(card => {
            const value = stats?.[card.key as keyof typeof stats] ?? 0
            return (
              <Col key={card.key} xs={24} sm={12} lg={6}>
                <Card
                  bordered={false}
                  style={{
                    borderRadius: 12,
                    boxShadow: '0 1px 4px rgba(0,0,0,0.08)',
                    overflow: 'hidden',
                  }}
                  styles={{ body: { padding: '20px 24px' } }}
                >
                  <div style={{ display: 'flex', alignItems: 'flex-start', justifyContent: 'space-between' }}>
                    <div>
                      <Typography.Text style={{ fontSize: 13, color: '#9ca3af', display: 'block', marginBottom: 8 }}>
                        {card.title}
                      </Typography.Text>
                      <div style={{ display: 'flex', alignItems: 'baseline', gap: 4 }}>
                        <span style={{ fontSize: 32, fontWeight: 700, color: '#111827', lineHeight: 1 }}>
                          {value}
                        </span>
                        <span style={{ fontSize: 13, color: '#9ca3af' }}>{card.subtitle}</span>
                      </div>
                    </div>
                    <div style={{
                      width: 44,
                      height: 44,
                      borderRadius: 10,
                      background: card.gradient,
                      display: 'flex',
                      alignItems: 'center',
                      justifyContent: 'center',
                      flexShrink: 0,
                      boxShadow: `0 4px 10px ${card.color}40`,
                    }}>
                      {card.icon}
                    </div>
                  </div>
                </Card>
              </Col>
            )
          })}
        </Row>
      </Spin>

      {/* 趋势图表 */}
      <Card
        bordered={false}
        title={
          <Typography.Text strong style={{ fontSize: 14, color: '#374151' }}>
            近6个月业务趋势
          </Typography.Text>
        }
        style={{
          marginTop: 16,
          borderRadius: 12,
          boxShadow: '0 1px 4px rgba(0,0,0,0.08)',
        }}
      >
        <div ref={chartRef} style={{ height: 300 }} />
      </Card>
    </div>
  )
}
