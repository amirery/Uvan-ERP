import { useEffect, useState } from 'react';
import { Select, Spin } from 'antd';
import { useDebouncedCallback } from 'use-debounce';
import { customerApi, type CustomerListItem } from '@/api/customers';

interface Props {
  value?: string;
  onChange?: (value: string, item?: CustomerListItem) => void;
  placeholder?: string;
  style?: React.CSSProperties;
  allowClear?: boolean;
  disabled?: boolean;
}

export default function CustomerSelect({
  value, onChange, placeholder = '请选择客户', style, allowClear = true, disabled,
}: Props) {
  const [options, setOptions] = useState<CustomerListItem[]>([]);
  const [loading, setLoading] = useState(false);

  // In edit mode, preload selected customer so Select can show label instead of raw code.
  useEffect(() => {
    if (!value) return;
    if (options.some(o => o.customerNo === value)) return;

    let active = true;
    customerApi.get(value).then(item => {
      if (!active) return;
      setOptions(prev => (prev.some(o => o.customerNo === item.customerNo) ? prev : [item, ...prev]));
    }).catch(() => {});

    return () => {
      active = false;
    };
  }, [value, options]);

  const fetchOptions = useDebouncedCallback(async (keyword: string) => {
    setLoading(true);
    try {
      const result = await customerApi.search(keyword);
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
      notFoundContent={loading ? <Spin size="small" /> : '未找到客户'}
      onSearch={fetchOptions}
      onFocus={() => { if (!options.length) fetchOptions(''); }}
      onChange={(val) => {
        const item = options.find(o => o.customerNo === val);
        onChange?.(val, item);
      }}
      options={options.map(c => ({
        value: c.customerNo,
        label: `${c.shortName ?? c.customerNo}${c.fullName ? ` (${c.fullName})` : ''}`,
      }))}
    />
  );
}
