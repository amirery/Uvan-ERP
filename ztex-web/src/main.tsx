import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { RouterProvider } from 'react-router-dom'
import { QueryClient, QueryClientProvider } from '@tanstack/react-query'
import { ConfigProvider } from 'antd'
import zhCN from 'antd/locale/zh_CN'
import dayjs from 'dayjs'
import 'dayjs/locale/zh-cn'
import { router } from './router'
import { AllCommunityModule, ModuleRegistry } from 'ag-grid-community'
import 'ag-grid-community/styles/ag-grid.css'
import './index.css'

ModuleRegistry.registerModules([AllCommunityModule])

dayjs.locale('zh-cn')

const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      retry: 1,
      staleTime: 1000 * 60 * 5,
    },
  },
})

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <QueryClientProvider client={queryClient}>
      <ConfigProvider
        locale={zhCN}
        theme={{
          token: {
            colorPrimary: '#4f46e5',
            borderRadius: 8,
            fontFamily: "'Inter', 'Noto Sans SC', 'PingFang SC', 'Microsoft YaHei', sans-serif",
          },
          components: {
            Button: {
              fontWeight: 500,
              primaryShadow: '0 2px 6px rgba(79,70,229,0.25)',
              defaultShadow: 'none',
              dangerShadow: '0 2px 4px rgba(239,68,68,0.15)',
            },
            Card: {
              borderRadiusLG: 12,
            },
            Modal: {
              borderRadiusLG: 12,
              titleFontSize: 16,
            },
            Drawer: {
              colorBgElevated: '#ffffff',
            },
            Table: {
              headerBg: '#f8fafc',
              headerColor: '#6b7280',
              headerSortHoverBg: '#f1f5f9',
              cellPaddingBlock: 10,
              cellPaddingInline: 12,
              borderRadius: 8,
              borderRadiusOuter: 8,
            },
            Form: {
              labelColor: '#374151',
              labelFontSize: 13,
            },
            Tag: {
              borderRadiusSM: 6,
            },
            Menu: {
              itemBorderRadius: 6,
            },
          },
        }}
      >
        <RouterProvider router={router} />
      </ConfigProvider>
    </QueryClientProvider>
  </StrictMode>
)
