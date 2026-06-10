#!/usr/bin/env bash
# learning-templates 정적 서버 — 루트에서 한 번만 띄우면 모든 템플릿 서빙
set -e
PORT="${1:-8080}"
echo "🧰 learning-templates → http://localhost:${PORT}"
echo "   📊 http://localhost:${PORT}/learning-report/"
echo "   🔍 http://localhost:${PORT}/doc-lenses/"
echo "   (종료: Ctrl+C)"
python3 -m http.server "${PORT}"
