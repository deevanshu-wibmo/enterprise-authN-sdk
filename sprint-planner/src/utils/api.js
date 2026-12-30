export async function fetchData() {
  const res = await fetch('/api/data');
  if (!res.ok) throw new Error('Failed to fetch data');
  return res.json();
}

export async function saveData(payload) {
  const res = await fetch('/api/data', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload),
  });
  if (!res.ok) throw new Error('Failed to save data');
  return res.json();
}
