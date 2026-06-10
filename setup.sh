#!/usr/bin/env bash
# learning-templates 모노레포 셋업 — 1회 실행용 (완료 후 삭제됨)
set -euo pipefail
cd "$(dirname "$0")"

echo "── 1. 루트 커밋"
git init -q 2>/dev/null || true
git add -A
git -c commit.gpgsign=false commit --no-verify -q -m "init learning-templates — 라우팅 AGENT.md·랜딩·공통 하네스 패턴" || echo "   (이미 커밋됨)"

echo "── 2. 템플릿 히스토리 병합 (git subtree)"
[ -d learning-report ] || git subtree add --prefix=learning-report https://github.com/imakerjun/learning-report.git main
[ -d doc-lenses ]      || git subtree add --prefix=doc-lenses https://github.com/imakerjun/doc-lenses.git main

echo "── 3. 하위 문서의 clone 경로를 모노레포 기준으로 패치"
for f in learning-report/AGENT.md learning-report/README.md doc-lenses/AGENT.md doc-lenses/README.md; do
  sed -i '' \
    -e 's|git clone https://github.com/imakerjun/learning-report.git|git clone https://github.com/imakerjun/learning-templates.git|' \
    -e 's|git clone https://github.com/imakerjun/doc-lenses.git|git clone https://github.com/imakerjun/learning-templates.git|' \
    -e 's|^cd learning-report$|cd learning-templates/learning-report|' \
    -e 's|^cd doc-lenses$|cd learning-templates/doc-lenses|' \
    "$f"
done
# setup.sh 자신은 저장소에 남기지 않는다
git rm -q --cached setup.sh 2>/dev/null || true
echo "setup.sh" >> .gitignore
git add -A
git -c commit.gpgsign=false commit --no-verify -q -m "update 하위 AGENT/README clone 경로 — 모노레포 기준" || true

echo "── 4. GitHub 게시 (imakerjun/learning-templates, public)"
gh repo create imakerjun/learning-templates --public --source=. --remote=origin --push \
  --description "에이전트에게 주는 학습 템플릿 모음 — learning-report(학습 분석)·doc-lenses(문서 변형 학습)" \
  || git push -u origin main

echo "── 5. 기존 저장소 이전 안내 커밋 + 아카이브"
for r in learning-report doc-lenses; do
  d="$HOME/git/$r"
  if [ -d "$d/.git" ]; then
    ( cd "$d"
      git pull -q --ff-only 2>/dev/null || true
      { printf '> [!IMPORTANT]\n> 이 저장소는 [learning-templates](https://github.com/imakerjun/learning-templates) 모노레포로 이전되었습니다.\n> 최신 버전: `learning-templates/%s/`\n\n' "$r"; cat README.md; } > README.md.new
      mv README.md.new README.md
      git add README.md
      git -c commit.gpgsign=false commit --no-verify -q -m "docs: learning-templates 모노레포로 이전 안내" || true
      git push -q )
    gh repo archive "imakerjun/$r" --yes
    echo "   archived: imakerjun/$r"
  fi
done

echo ""
echo "✅ 완료 — https://github.com/imakerjun/learning-templates"
echo "   로컬 확인: ./serve.sh → http://localhost:8080"
