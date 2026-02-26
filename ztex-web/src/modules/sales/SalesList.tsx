import { Typography } from 'antd'
import { useParams } from 'react-router-dom'

const moduleNames: Record<string, string> = {
  wxht: '外销合同',
  cgjght: '购销合同',
  xsht: '销售合同',
  xjd: '客户询价单',
}

export default function SalesList() {
  const { module } = useParams()
  const name = module ? moduleNames[module] ?? module : '销售模块'

  return (
    <div>
      <Typography.Title level={4} style={{ marginTop: 0 }}>{name}</Typography.Title>
      <Typography.Text type="secondary">待实现（Phase 3）</Typography.Text>
    </div>
  )
}
