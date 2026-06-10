# AGENT.md — learning-templates 라우팅 계약서

이 문서는 **에이전트가 따르는 최상위 절차서**다. 참여자가 이 저장소와 함께 무언가를 요청하면,
에이전트는 ① 요청 의도로 템플릿을 고르고 ② 해당 템플릿의 AGENT.md를 따른다.

---

## 1. 템플릿 라우팅

| 요청 의도 (예시 표현) | 템플릿 | 따라야 할 계약서 |
|---|---|---|
| "내 학습 분석/리포트", "이번주 나 뭐 했어", "관심사 변화 보여줘" | `learning-report/` | [learning-report/AGENT.md](learning-report/AGENT.md) |
| "이 문서/페이지/뉴스레터 공부하기 좋게", "이 URL 변형해서", "읽기 좋게 만들어줘" | `doc-lenses/` | [doc-lenses/AGENT.md](doc-lenses/AGENT.md) |

- 의도가 모호하면 **한 문장으로 물어본다**: "본인 학습 활동 분석(learning-report)인가요, 특정 문서 학습(doc-lenses)인가요?"
- 두 가지를 다 원하면 순서대로 둘 다 만들면 된다 — 서버 하나로 동시에 서빙된다.

## 2. 공통 절차 (모든 템플릿 동일)

```bash
git clone https://github.com/imakerjun/learning-templates.git
cd learning-templates
# → 선택한 템플릿의 AGENT.md대로 data/ 채우기
python3 -m http.server 8080            # 루트에서 한 번만 — 모든 템플릿 서빙
cloudflared tunnel --url http://localhost:8080
# 공유 URL: https://<random>.trycloudflare.com/learning-report/  또는  /doc-lenses/
```

- 스크린샷: 게이트(퀴즈)가 있는 템플릿은 `?reveal=1`을 붙여 캡쳐한다. 참여자에겐 **일반 URL + 스크린샷** 둘 다 전달.
- `cloudflared`가 없으면: `brew install cloudflared`

## 3. 공통 작성 규칙 (모든 템플릿 공통 — 하위 계약서보다 우선하지 않음, 겹치면 하위가 우선)

1. **원문/실데이터에 근거한다.** 합성 점수·가짜 인용·없는 사실 금지.
2. **짧게.** 길면 안 읽힌다. 각 템플릿 AGENT.md의 길이 상한을 지킨다.
3. **머리 쓰게 하는 장치를 빼지 않는다.** 예측 퀴즈·셀프 퀴즈·미니게임은 이 템플릿들의 본체다.
4. **에이전트는 답을 대신 내리지 않는다.** 데이터와 질문을 깔고, 해석의 마지막은 사람 몫.

## 4. 새 템플릿 추가 시

README의 "공통 하네스 패턴" 6가지를 따르는 디렉터리를 추가하고,
이 파일의 라우팅 표에 한 줄을 더한다.
