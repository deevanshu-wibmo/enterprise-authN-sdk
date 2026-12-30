import React, { useMemo, useState, useEffect, useRef, useCallback, createContext, useContext } from 'react';
import { Table, Button, Space, Popconfirm } from 'antd';
import { HolderOutlined, PlusOutlined, DeleteOutlined, LinkOutlined, RightOutlined, DownOutlined } from '@ant-design/icons';
import { DndContext, closestCenter, PointerSensor, useSensor, useSensors } from '@dnd-kit/core';
import { SortableContext, verticalListSortingStrategy, useSortable } from '@dnd-kit/sortable';
import { CSS } from '@dnd-kit/utilities';
import { EditableText, EditableSelect, EditableDate, StatusChip, PRODUCTS, USERS, SPRINTS } from './Editable';

const DragCtx = createContext(null);

function DragRow({ 'data-row-key': rowKey, ...props }) {
  const { attributes, listeners, setNodeRef, setActivatorNodeRef, transform, transition, isDragging } = useSortable({ id: rowKey });
  const style = {
    ...props.style,
    transform: CSS.Translate.toString(transform),
    transition,
    opacity: isDragging ? 0.5 : 1,
  };
  return (
    <DragCtx.Provider value={{ attributes, listeners, setActivatorNodeRef }}>
      <tr ref={setNodeRef} style={style} {...props} />
    </DragCtx.Provider>
  );
}

function DragHandle() {
  const ctx = useContext(DragCtx);
  const base = { color: '#8c8c8c', display: 'inline-flex', alignItems: 'center', cursor: 'move', padding: 2 };
  if (!ctx) return <span style={base}><HolderOutlined /></span>;
  return (
    <span ref={ctx.setActivatorNodeRef} {...ctx.attributes} {...ctx.listeners} style={base}>
      <HolderOutlined />
    </span>
  );
}

function renderJira(str) {
  if (!str) return null;
  return str.split(',').map((t) => t.trim()).filter(Boolean).map((t) => (
    <a key={t} href={`https://wibmo-collaboration.atlassian.net/browse/${t}`} target="_blank" rel="noreferrer" className="jira-pill">
      <LinkOutlined style={{ marginRight: 4 }} />{t}
    </a>
  ));
}

export default function SprintTable({ data, onChange, filter }) {
  const [expandedRowKeys, setExpandedRowKeys] = useState([]);
  const didAutoExpand = useRef(false);

  const displayData = useMemo(() => {
    const s = (filter?.search || '').toLowerCase();
    return data.filter((item) => {
      const ms = !s || item.item.toLowerCase().includes(s) || (item.comments || '').toLowerCase().includes(s);
      const mp = !filter?.product || item.product === filter.product;
      const mst = !filter?.status || item.status === filter.status;
      const msp = !filter?.sprint || item.sprint === filter.sprint;
      return ms && mp && mst && msp;
    });
  }, [data, filter]);

  useEffect(() => {
    if (didAutoExpand.current || displayData.length === 0) return;
    didAutoExpand.current = true;
    const withChildren = displayData.filter((d) => d.children && d.children.length > 0).map((d) => d.id);
    if (withChildren.length > 0) setExpandedRowKeys(withChildren);
  }, [displayData]);

  const flatData = useMemo(() => {
    const rows = [];
    displayData.forEach((parent, pIdx) => {
      const isExpanded = expandedRowKeys.includes(parent.id);
      const { children, ...rest } = parent;
      rows.push({
        ...rest,
        _depth: 0,
        _parentId: null,
        _parentProduct: null,
        _parentSprint: null,
        _displayIndex: String(pIdx + 1),
        _hasChildren: !!(children && children.length),
        _isExpanded: isExpanded,
      });
      if (isExpanded && children) {
        children.forEach((child, cIdx) => {
          rows.push({
            ...child,
            _depth: 1,
            _parentId: parent.id,
            _parentProduct: parent.product,
            _parentSprint: parent.sprint,
            _displayIndex: `${pIdx + 1}.${cIdx + 1}`,
            _hasChildren: false,
            _isExpanded: false,
          });
        });
      }
    });
    for (let i = 0; i < rows.length; i++) {
      const isLast = i === rows.length - 1 || rows[i + 1]._depth === 0;
      rows[i]._groupEnd = isLast;
    }
    return rows;
  }, [displayData, expandedRowKeys]);

  const sensors = useSensors(useSensor(PointerSensor, { activationConstraint: { distance: 5 } }));

  const collisionDetection = useCallback((args) => {
    const activeRow = flatData.find((r) => r.id === args.active.id);
    if (!activeRow) return [];
    const valid = args.droppableContainers.filter((c) => {
      const r = flatData.find((x) => x.id === c.id);
      return r && r._depth === activeRow._depth && r._parentId === activeRow._parentId;
    });
    return closestCenter({ ...args, droppableContainers: valid });
  }, [flatData]);

  const handleDragEnd = (event) => {
    const { active, over } = event;
    if (!over || active.id === over.id) return;
    const activeRow = flatData.find((r) => r.id === active.id);
    const overRow = flatData.find((r) => r.id === over.id);
    if (!activeRow || !overRow) return;
    if (activeRow._parentId !== overRow._parentId) return;
    if (activeRow._parentId === null) {
      const oldIdx = data.findIndex((d) => d.id === active.id);
      const newIdx = data.findIndex((d) => d.id === over.id);
      if (oldIdx === -1 || newIdx === -1) return;
      const newData = [...data];
      const [moved] = newData.splice(oldIdx, 1);
      newData.splice(newIdx, 0, moved);
      onChange(newData);
    } else {
      const pid = activeRow._parentId;
      const parent = data.find((d) => d.id === pid);
      if (!parent || !parent.children) return;
      const oldIdx = parent.children.findIndex((c) => c.id === active.id);
      const newIdx = parent.children.findIndex((c) => c.id === over.id);
      if (oldIdx === -1 || newIdx === -1) return;
      const newChildren = [...parent.children];
      const [moved] = newChildren.splice(oldIdx, 1);
      newChildren.splice(newIdx, 0, moved);
      onChange(data.map((d) => (d.id === pid ? { ...d, children: newChildren } : d)));
    }
  };

  const updateField = (record, field, value) => {
    if (record._depth === 0) {
      onChange(data.map((d) => (d.id === record.id ? { ...d, [field]: value } : d)));
    } else {
      onChange(data.map((d) => {
        if (d.id !== record._parentId) return d;
        return { ...d, children: (d.children || []).map((c) => (c.id === record.id ? { ...c, [field]: value } : c)) };
      }));
    }
  };

  const deleteRecord = (record) => {
    if (record._depth === 0) {
      onChange(data.filter((d) => d.id !== record.id));
      setExpandedRowKeys((prev) => prev.filter((k) => k !== record.id));
    } else {
      onChange(data.map((d) => {
        if (d.id !== record._parentId) return d;
        return { ...d, children: (d.children || []).filter((c) => c.id !== record.id) };
      }));
    }
  };

  const toggleExpand = (id) => {
    setExpandedRowKeys((prev) => (prev.includes(id) ? prev.filter((k) => k !== id) : [...prev, id]));
  };

  const addChild = (parentId) => {
    onChange(data.map((d) => {
      if (d.id !== parentId) return d;
      const children = d.children || [];
      return {
        ...d,
        children: [...children, { id: Date.now(), item: 'New Sub-Item', status: 'Not Picked', owner: d.owner, targetDate: d.targetDate, comments: '' }],
      };
    }));
    setExpandedRowKeys((prev) => (prev.includes(parentId) ? prev : [...prev, parentId]));
  };

  const columns = useMemo(() => [
    { title: '', width: 32, render: () => <DragHandle /> },
    {
      title: '#', width: 54,
      render: (_, r) => r._depth === 1
        ? <span style={{ color: '#8c8c8c', fontSize: 11 }}>{r._displayIndex}</span>
        : <span className="order-num">{r._displayIndex}</span>,
    },
    {
      title: 'Item', dataIndex: 'item', width: 320,
      render: (val, r) => (
        <div style={{ display: 'flex', alignItems: 'flex-start', gap: 6, paddingLeft: r._depth === 1 ? 28 : 0 }}>
          {r._depth === 0 && r._hasChildren ? (
            <Button
              type="text" size="small"
              onPointerDown={(e) => e.stopPropagation()}
              onClick={(e) => { e.stopPropagation(); toggleExpand(r.id); }}
              icon={r._isExpanded ? <DownOutlined style={{ fontSize: 11 }} /> : <RightOutlined style={{ fontSize: 11 }} />}
              style={{ color: r._isExpanded ? '#1677ff' : '#8c8c8c', flexShrink: 0, padding: 0, width: 24, height: 24 }}
            />
          ) : <span style={{ width: 24, flexShrink: 0 }} />}
          <div style={{ flex: 1, minWidth: 0 }}>
            <EditableText value={val} onChange={(v) => updateField(r, 'item', v)} placeholder="Item name" multiline bold />
          </div>
        </div>
      ),
    },
    {
      title: 'Product', dataIndex: 'product', width: 130,
      render: (val, r) => r._depth === 1
        ? <span style={{ color: '#8c8c8c', fontSize: 12 }}>{r._parentProduct}</span>
        : <EditableSelect value={val} options={PRODUCTS} onChange={(v) => updateField(r, 'product', v)} />,
    },
    {
      title: 'Status', dataIndex: 'status', width: 125,
      render: (val, r) => <StatusChip value={val} onChange={(v) => updateField(r, 'status', v)} />,
    },
    {
      title: 'Owner', dataIndex: 'owner', width: 150,
      render: (val, r) => <EditableSelect value={val} options={USERS} onChange={(v) => updateField(r, 'owner', v)} />,
    },
    {
      title: 'JIRA', dataIndex: 'jira', width: 155,
      render: (val, r) => (
        <div style={{ display: 'flex', flexDirection: 'column', gap: 4 }}>
          <div>{renderJira(val)}</div>
          <EditableText value={val} onChange={(v) => updateField(r, 'jira', v)} placeholder={r._depth === 0 ? 'TDY-XXX' : ''} />
        </div>
      ),
    },
    {
      title: 'Sprint', dataIndex: 'sprint', width: 110,
      render: (val, r) => r._depth === 1
        ? <span style={{ color: '#8c8c8c', fontSize: 12 }}>{r._parentSprint}</span>
        : <EditableSelect value={val} options={SPRINTS} onChange={(v) => updateField(r, 'sprint', v)} />,
    },
    {
      title: 'Target', dataIndex: 'targetDate', width: 138,
      render: (val, r) => <EditableDate value={val} onChange={(v) => updateField(r, 'targetDate', v)} />,
    },
    {
      title: 'Comments / Blocker', dataIndex: 'comments',
      render: (val, r) => <EditableText value={val} onChange={(v) => updateField(r, 'comments', v)} multiline placeholder="Comments / blocker" />,
    },
    {
      title: 'Actions', width: 84,
      render: (_, r) => (
        <Space size="small">
          {r._depth === 0 && (
            <Button type="text" icon={<PlusOutlined />} onClick={() => addChild(r.id)} style={{ color: '#52c41a' }} title="Add sub-item" />
          )}
          <Popconfirm title="Delete?" onConfirm={() => deleteRecord(r)}>
            <Button type="text" icon={<DeleteOutlined />} style={{ color: '#f87462' }} />
          </Popconfirm>
        </Space>
      ),
    },
  ], [data, expandedRowKeys, flatData]);

  const components = useMemo(() => ({ body: { row: DragRow } }), []);

  return (
    <DndContext sensors={sensors} collisionDetection={collisionDetection} onDragEnd={handleDragEnd}>
      <SortableContext items={flatData.map((r) => r.id)} strategy={verticalListSortingStrategy}>
        <Table
          rowKey="id"
          columns={columns}
          dataSource={flatData}
          components={components}
          pagination={false}
          size="small"
          childrenColumnName="__none__"
          rowClassName={(r) => [(r._depth === 1 ? 'child-row' : 'parent-row'), (r._groupEnd ? 'group-end' : '')].filter(Boolean).join(' ')}
        />
      </SortableContext>
    </DndContext>
  );
}
