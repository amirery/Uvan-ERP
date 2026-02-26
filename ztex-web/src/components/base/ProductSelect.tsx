import { useState } from 'react';
import { Select, Spin } from 'antd';
import { useDebouncedCallback } from 'use-debounce';
import { productApi, type ProductItem } from '@/api/products';

interface Props {
  value?: string;
  onChange?: (value: string, item?: ProductItem) => void;
  placeholder?: string;
  style?: React.CSSProperties;
  allowClear?: boolean;
  disabled?: boolean;
  /** 限定客户简称，用于过滤该客户的产品 */
  customerShortName?: string;
}

export default function ProductSelect({
  value, onChange, placeholder = '请选择产品', style, allowClear = true,
  disabled, customerShortName,
}: Props) {
  const [options, setOptions] = useState<ProductItem[]>([]);
  const [loading, setLoading] = useState(false);

  const fetchOptions = useDebouncedCallback(async (keyword: string) => {
    setLoading(true);
    try {
      const result = await productApi.search(keyword, customerShortName);
      setOptions(result);
    } finally {
      setLoading(false);
    }
  }, 300);

  return (
    <Select
      showSearch
      filterOption={false}
      value={value}
      disabled={disabled}
      allowClear={allowClear}
      placeholder={placeholder}
      style={style}
      notFoundContent={loading ? <Spin size="small" /> : '未找到产品'}
      onSearch={fetchOptions}
      onFocus={() => { if (!options.length) fetchOptions(''); }}
      onChange={(val) => {
        const item = options.find(o => o.productNo === val);
        onChange?.(val, item);
      }}
      options={options.map(p => ({
        value: p.productNo,
        label: `${p.productNo}${p.productName ? ` - ${p.productName}` : ''}${p.itemNo ? ` [${p.itemNo}]` : ''}`,
      }))}
    />
  );
}
