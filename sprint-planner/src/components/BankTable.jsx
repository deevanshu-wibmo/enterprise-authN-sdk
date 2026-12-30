import React from 'react';
import { Table, Button, Popconfirm } from 'antd';
import { DeleteOutlined } from '@ant-design/icons';
import { EditableText, EditableSelect, EditableDate, PRODUCTS, USERS } from './Editable';

const STAGES = ['Integration', 'UAT', 'Prod', 'Blocked'];

export default function BankTable({ data, onChange }) {
  const updateBank = (id, field, value) => {
    onChange(data.map((b) => (b.id === id ? { ...b, [field]: value } : b)));
  };

  const deleteBank = (id) => {
    onChange(data.filter((b) => b.id !== id));
  };

  const addBank = () => {
    onChange([
      ...data,
      {
        id: Date.now(),
        bank: 'New Bank',
        product: 'Issuer MFA',
        stage: 'Integration',
        owner: 'Dev Team',
        goLive: '',
        notes: '',
      },
    ]);
  };

  const columns = [
    {
      title: 'Bank / Merchant',
      dataIndex: 'bank',
      width: 200,
      render: (val, record) => (
        <EditableText value={val} onChange={(v) => updateBank(record.id, 'bank', v)} />
      ),
    },
    {
      title: 'Product',
      dataIndex: 'product',
      width: 110,
      render: (val, record) => (
        <EditableSelect
          value={val}
          options={PRODUCTS}
          onChange={(v) => updateBank(record.id, 'product', v)}
        />
      ),
    },
    {
      title: 'Stage',
      dataIndex: 'stage',
      width: 110,
      render: (val, record) => (
        <EditableSelect
          value={val}
          options={STAGES}
          onChange={(v) => updateBank(record.id, 'stage', v)}
        />
      ),
    },
    {
      title: 'Owner',
      dataIndex: 'owner',
      width: 130,
      render: (val, record) => (
        <EditableSelect
          value={val}
          options={USERS}
          onChange={(v) => updateBank(record.id, 'owner', v)}
        />
      ),
    },
    {
      title: 'Go-Live',
      dataIndex: 'goLive',
      width: 120,
      render: (val, record) => (
        <EditableDate value={val} onChange={(v) => updateBank(record.id, 'goLive', v)} />
      ),
    },
    {
      title: 'Notes',
      dataIndex: 'notes',
      render: (val, record) => (
        <EditableText
          value={val}
          onChange={(v) => updateBank(record.id, 'notes', v)}
          multiline
        />
      ),
    },
    {
      title: '',
      width: 50,
      render: (_, record) => (
        <Popconfirm title="Delete this bank?" onConfirm={() => deleteBank(record.id)}>
          <Button type="text" icon={<DeleteOutlined />} style={{ color: '#f87462' }} />
        </Popconfirm>
      ),
    },
  ];

  return (
    <div>
      <Button onClick={addBank} type="primary" style={{ marginBottom: 12 }}>
        + Add Bank
      </Button>
      <Table
        rowKey="id"
        columns={columns}
        dataSource={data}
        pagination={false}
        size="small"
      />
    </div>
  );
}
