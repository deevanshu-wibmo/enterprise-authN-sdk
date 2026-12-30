import React, { useState, useEffect } from 'react';
import { Input, Select, DatePicker, Dropdown, Tag } from 'antd';
import dayjs from 'dayjs';

export const STATUSES = ['Not Picked', 'Blocked', 'In Progress', 'On Hold', 'Done', 'Delayed', 'In Solutioning', 'Integration'];
export const PRODUCTS = ['Issuer MFA', 'FlashPay', 'Both', 'ACS'];
export const USERS = ['Dev Team', 'Sourav', 'Shah Faizal', 'Lilesh', 'Riti', 'QA Team', 'Deevanshu', 'Abhishek', 'Rajvinder', 'Nagraj', 'Infra Team', 'SDK Team', 'PayU Team', 'Anand', 'Shubham'];
export const SPRINTS = ['Sprint 1', 'Sprint 2'];

const STATUS_STYLE = {
  'Not Picked':   { bg: '#44546f', fg: '#ffffff' },
  'Blocked':      { bg: '#a8071a', fg: '#ffffff' },
  'In Progress':  { bg: '#faad14', fg: '#1f1f1f' },
  'On Hold':      { bg: '#8590a2', fg: '#ffffff' },
  'Done':         { bg: '#52c41a', fg: '#ffffff' },
  'Delayed':      { bg: '#ffccc7', fg: '#a8071a' },
  'In Solutioning': { bg: '#722ed1', fg: '#ffffff' },
  'Integration':    { bg: '#13c2c2', fg: '#ffffff' },
};

export function EditableText({ value, onChange, placeholder = '', multiline = false, bold = false }) {
  const [local, setLocal] = useState(value || '');
  useEffect(() => setLocal(value || ''), [value]);
  const handleBlur = () => { if (local !== value) onChange(local); };
  const style = { padding: 0, fontSize: 13.5, fontWeight: bold ? 600 : 400 };
  return multiline ? (
    <Input.TextArea
      autoSize={{ minRows: 1, maxRows: 5 }}
      variant="borderless"
      value={local}
      onChange={(e) => setLocal(e.target.value)}
      onBlur={handleBlur}
      placeholder={placeholder}
      style={style}
    />
  ) : (
    <Input
      variant="borderless"
      value={local}
      onChange={(e) => setLocal(e.target.value)}
      onBlur={handleBlur}
      placeholder={placeholder}
      style={style}
    />
  );
}

export function EditableSelect({ value, options, onChange, style = {} }) {
  return (
    <Select
      variant="borderless"
      value={value}
      options={options.map((o) => ({ label: o, value: o }))}
      onChange={onChange}
      style={{ width: '100%', ...style }}
      popupMatchSelectWidth={false}
      size="small"
    />
  );
}

export function EditableDate({ value, onChange }) {
  return (
    <DatePicker
      variant="borderless"
      format="YYYY-MM-DD"
      value={value ? dayjs(value) : null}
      onChange={(date) => onChange(date ? date.format('YYYY-MM-DD') : '')}
      style={{ width: '100%', padding: 0 }}
      allowClear
      size="small"
    />
  );
}

export function StatusChip({ value, onChange }) {
  const items = STATUSES.map((s) => ({ key: s, label: s }));
  const s = STATUS_STYLE[value] || STATUS_STYLE['Not Picked'];
  return (
    <Dropdown menu={{ items, onClick: ({ key }) => onChange(key) }}>
      <Tag
        style={{
          backgroundColor: s.bg,
          color: s.fg,
          border: 'none',
          margin: 0,
          display: 'inline-flex',
          alignItems: 'center',
          padding: '4px 10px',
          borderRadius: 6,
          fontSize: 11,
          fontWeight: 600,
          textTransform: 'uppercase',
          letterSpacing: '0.02em',
          lineHeight: 1.4,
          cursor: 'pointer',
        }}
      >
        {value}
      </Tag>
    </Dropdown>
  );
}
