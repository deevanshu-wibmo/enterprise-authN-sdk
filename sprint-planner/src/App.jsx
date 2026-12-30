import React, { useState, useEffect, useMemo } from 'react';
import { Tabs, Input, Select, Statistic, Row, Col, message, Button, Modal } from 'antd';
import { fetchData } from './utils/api';
import { useAutoSave } from './hooks/useAutoSave';
import { STATUSES, PRODUCTS, SPRINTS } from './components/Editable';
import SprintTable from './components/SprintTable';
import BankTable from './components/BankTable';

const { TabPane } = Tabs;

function isOverdue(dateStr) {
  if (!dateStr) return false;
  return new Date(dateStr) < new Date();
}

export default function App() {
  const [sprintData, setSprintData] = useState([]);
  const [banksData, setBanksData] = useState([]);
  const [activeTab, setActiveTab] = useState('sprint');
  const [search, setSearch] = useState('');
  const [filterProduct, setFilterProduct] = useState('');
  const [filterStatus, setFilterStatus] = useState('');
  const [filterSprint, setFilterSprint] = useState('');

  useEffect(() => {
    fetchData()
      .then((data) => { setSprintData(data.sprint || []); setBanksData(data.banks || []); })
      .catch((err) => message.error(err.message));
  }, []);

  useAutoSave({ sprint: sprintData, banks: banksData }, 500);

  const stats = useMemo(() => {
    let total = 0, blocked = 0, overdue = 0, inProgress = 0, done = 0;
    const count = (i) => {
      total++;
      if (i.status === 'Blocked') blocked++;
      if (isOverdue(i.targetDate)) overdue++;
      if (i.status === 'In Progress') inProgress++;
      if (i.status === 'Done') done++;
    };
    sprintData.forEach((p) => { count(p); (p.children || []).forEach(count); });
    return { total, blocked, overdue, inProgress, done };
  }, [sprintData]);

  const resetData = () => {
    Modal.confirm({
      title: 'Reset to default data?',
      content: 'This will replace your current data with the seeded template.',
      okText: 'Reset', okType: 'danger',
      onOk: () => { localStorage.clear(); window.location.reload(); },
    });
  };

  const exportJSON = () => {
    const ts = new Date().toISOString().split('T')[0].replace(/-/g, '');
    const blob = new Blob([JSON.stringify({ sprint: sprintData, banks: banksData }, null, 2)], { type: 'application/json' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url; a.download = `sprint-${ts}.json`; a.click();
    URL.revokeObjectURL(url);
  };

  return (
    <div style={{ padding: 24, maxWidth: 1700, margin: '0 auto' }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 20 }}>
        <h1 style={{ fontSize: 24, fontWeight: 600, margin: 0 }}>Jan 2027 Sprint Planner</h1>
        <div>
          <Button onClick={resetData} danger style={{ marginRight: 8 }}>Reset Data</Button>
          <Button onClick={exportJSON} type="primary">Export JSON</Button>
        </div>
      </div>

      <Row gutter={32} style={{ marginBottom: 20 }}>
        <Col><Statistic title="Total" value={stats.total} /></Col>
        <Col><Statistic title="Blocked" value={stats.blocked} valueStyle={{ color: '#a8071a' }} /></Col>
        <Col><Statistic title="Overdue" value={stats.overdue} valueStyle={{ color: '#f5222d' }} /></Col>
        <Col><Statistic title="In Progress" value={stats.inProgress} valueStyle={{ color: '#faad14' }} /></Col>
        <Col><Statistic title="Done" value={stats.done} valueStyle={{ color: '#52c41a' }} /></Col>
      </Row>

      <Tabs activeKey={activeTab} onChange={setActiveTab}>
        <TabPane tab="Sprint Items" key="sprint">
          <div style={{ display: 'flex', gap: 8, marginBottom: 14, flexWrap: 'wrap' }}>
            <Input placeholder="Search items..." value={search} onChange={(e) => setSearch(e.target.value)} style={{ width: 280 }} allowClear />
            <Select placeholder="All Products" value={filterProduct || undefined} onChange={setFilterProduct} allowClear options={PRODUCTS.map((p) => ({ label: p, value: p }))} style={{ width: 150 }} />
            <Select placeholder="All Status" value={filterStatus || undefined} onChange={setFilterStatus} allowClear options={STATUSES.map((s) => ({ label: s, value: s }))} style={{ width: 150 }} />
            <Select placeholder="All Sprints" value={filterSprint || undefined} onChange={setFilterSprint} allowClear options={SPRINTS.map((s) => ({ label: s, value: s }))} style={{ width: 140 }} />
          </div>
          <SprintTable data={sprintData} onChange={setSprintData} filter={{ search, product: filterProduct, status: filterStatus, sprint: filterSprint }} />
        </TabPane>
        <TabPane tab="Banks & Onboarding" key="banks">
          <BankTable data={banksData} onChange={setBanksData} />
        </TabPane>
      </Tabs>
    </div>
  );
}
