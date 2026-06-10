# 🧰 learning-templates

에이전트에게 주는 **학습 템플릿 모음**. 저장소 하나를 clone하면 모든 템플릿을 쓸 수 있다.

> 인프런 AI 챌린지 실습용. 디스코드 헤르메스 에이전트(또는 Claude Code)에게
> 이 저장소와 함께 요청하면, 에이전트가 알맞은 템플릿을 골라 데이터를 채우고 배포·스크린샷까지 해준다.

---

## 🤖 헤르메스 에이전트에게 요청하기

저장소 이름과 함께 **하고 싶은 것**만 말하면 된다. 에이전트가 [AGENT.md](AGENT.md)의 라우팅을 따라 템플릿을 고른다.

| 하고 싶은 것 | 요청 예시 | 선택되는 템플릿 |
|---|---|---|
| 내 학습 활동 분석 | "imakerjun/learning-templates 템플릿으로 **내 학습 리포트** 만들어서 배포하고 스크린샷 보여줘" | [learning-report/](learning-report/) |
| 문서를 공부하기 좋게 | "imakerjun/learning-templates 템플릿으로 **이 페이지(URL) 공부하기 좋게** 만들어서 배포하고 스크린샷 보여줘" | [doc-lenses/](doc-lenses/) |

에이전트 공통 흐름:

```
1. git clone https://github.com/imakerjun/learning-templates.git
2. 요청 의도에 맞는 템플릿 선택 (AGENT.md 라우팅)
3. 해당 디렉터리의 AGENT.md를 따라 data/ 채우기
4. 루트에서 python3 -m http.server 8080      # 두 템플릿 모두 서빙됨
5. cloudflared tunnel --url http://localhost:8080
6. https://….trycloudflare.com/{템플릿}/ 스크린샷 → URL과 함께 전달
```

---

## 템플릿

| 템플릿 | 무엇을 하나 | 핵심 장치 |
|---|---|---|
| **[learning-report](learning-report/)** | 내 학습 **활동**을 분석해 한 장으로 | 변화량(drift) 차트 · 예측 퀴즈 게이트 · 에릭슨/비요크 렌즈 해석+다음 한 걸음 |
| **[doc-lenses](doc-lenses/)** | **문서** 하나를 여러 렌즈로 변형해 학습 | 어원 가추 · 해리포터/포켓몬 비유 · 미니게임 · 셀프 퀴즈 · 원문 검증 |

---

## 직접 실행

```bash
git clone https://github.com/imakerjun/learning-templates.git
cd learning-templates
./serve.sh            # = python3 -m http.server 8080
# http://localhost:8080            ← 랜딩 (템플릿 선택)
# http://localhost:8080/learning-report/
# http://localhost:8080/doc-lenses/
```

---

## 공통 하네스 패턴 (새 템플릿을 추가하려면)

모든 템플릿은 같은 패턴을 따른다. 디렉터리 하나 추가하면 새 템플릿이 된다.

1. **단일 HTML** — 빌드·설치 없음. CDN은 폰트(Pretendard) 하나만, 실패해도 시스템 폰트 fallback.
2. **`data/sample.json`이 곧 스펙** — 데모이자 에이전트가 채울 데이터 계약. 참여자 데이터는 `data/{report|doc}.json`(gitignore).
3. **AGENT.md = 에이전트 계약서** — 절차(데이터 추출→JSON→serve→tunnel→스크린샷) + 작성 규칙(원문 근거·합성 금지·길이 상한).
4. **머리 쓰게 하는 장치 1개 이상** — 예측 퀴즈·미니게임·셀프 퀴즈. 떠먹여주기로 끝나지 않게.
5. **노션 스타일 + 라이트/다크** — 시스템 테마 추종 + 우상단 토글.
6. **`?reveal=1`** — 게이트 우회(에이전트 스크린샷·공유용).

---

## 라이선스
자유롭게 fork·수정·재사용.
