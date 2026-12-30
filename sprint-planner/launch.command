#!/bin/bash
cd "$(dirname "$0")"
if [ ! -d "node_modules" ]; then echo "Installing..."; npm install; fi
lsof -ti:3001 | xargs kill -9 2>/dev/null
lsof -ti:5173 | xargs kill -9 2>/dev/null
node server.js > /tmp/sprint-planner-api.log 2>&1 &
API_PID=$!
sleep 1
trap 'kill $API_PID 2>/dev/null' EXIT
echo ""
echo "=================================================="
echo "  Sprint Planner — DEV MODE (HMR)"
echo "=================================================="
echo "  UI:  http://localhost:5173 (auto-opens)"
echo "  API: http://localhost:3001 (proxied)"
echo "  Edit files in src/ → browser updates live"
echo "  Ctrl+C to stop"
echo "=================================================="
echo ""
npm run dev -- --open
