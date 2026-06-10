# CLAUDE.md — learning-templates

학습 템플릿 모음 모노레포. 사용자가 "학습 리포트 만들어줘" 또는 "이 문서 공부하기 좋게 만들어줘"라고 하면
**[AGENT.md](AGENT.md)의 라우팅을 따라** 템플릿을 고르고, 해당 디렉터리의 AGENT.md를 그대로 따른다.

- 내 학습 활동 분석 → [learning-report/](learning-report/AGENT.md)
- 문서를 렌즈로 변형 학습 → [doc-lenses/](doc-lenses/AGENT.md)

로컬 확인: 루트에서 `./serve.sh` → `http://localhost:8080/{템플릿}/`

## 절대 규칙 (요약)
- 원문/실데이터 근거. 합성 점수·가짜 인용 금지.
- 짧게 — 각 템플릿의 길이 상한 준수.
- 퀴즈·미니게임 등 머리 쓰는 장치는 빼지 않는다.
- 자세한 규칙은 각 템플릿의 AGENT.md가 단일 진실 출처.

## 구조
- 단일 HTML 템플릿들. 빌드 없음. `data/sample.json`이 곧 스펙.
- 참여자 데이터(`data/report.json`, `data/doc.json`)는 gitignore — 로컬에만.
