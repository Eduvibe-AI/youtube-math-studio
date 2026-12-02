# 🤝 Claude Code 인수인계서 — 명품수학 중1(상) Math Green Story 전 4단원 32편 리얼리티 AR 스튜디오 V2

> 본 문서는 `D:\수학세미나-v3\AGENTS.md` 규칙(보고 형식: **한 일 / 확인한 것 / 확인 못 한 것 / 알아 둘 점**, 커밋·푸시 사용자 확인 후 실행, 기존 파일 무단 수정 금지)에 맞추어 작성되었습니다.

---

## 1. 한 일 (Completed Work)

### A. 전 4단원 32편(480 MP3) 이식형 정적 배포 번들 2종 구축 ($0 무료 스택)
1. **독립 배포용 번들 (Cloudflare Pages / Netlify / Vercel 즉시 업로드용)**:
   - 경로: `D:\math_shorts\deploy_reality_32\`
   - 로컬 서브패스 미리보기: `http://127.0.0.1:8788/deploy_reality_32/index.html`
2. **GitHub 저장소 내부 번들 (`d:\수학세미나-v3` = `youtube-math-studio` 저장소용)**:
   - 경로: `d:\수학세미나-v3\reality-mgs-32\`
   - 배포 시 예정 URL 예시: `https://<org-or-user>.github.io/youtube-math-studio/reality-mgs-32/`

### B. 번들 구성 파일 (`deploy_reality_32/` 및 `reality-mgs-32/` 동일)
- `index.html`: 32편 통합 마스터 스튜디오 (상대경로 `./` 100% 변환, Web Audio `MediaStreamDestination` + `decodeAudioData` 영상+성우+효과음 동시 `.webm` 녹화 탑재, `../shorts-studio-hub.html` 상대 링크 연결)
- `reality_set_sample.html`: EP.01 집합의 이해 단독 3모드 × 3레벨 샘플 (`./index.html` 상대 링크 연결)
- `reality_unit1_data.js` ~ `reality_unit4_data.js`:
  - Unit 1 (`EP.01`~`11`, 11편) / Unit 2 (`EP.12`~`17`, 6편) / Unit 3 (`EP.18`~`25`, 8편) / Unit 4 (`EP.26`~`32`, 7편)
  - 모든 `"audioUrl"` 을 `./audio/...` 상대경로로 변환 완료 (서브패스 호환 100%)
- `assets/reality-instructor-studio.jpg`: 강사 스튜디오 배경 이미지
- `audio/` (총 **480개 MP3**, 약 `27.2 MB` 이내):
  - `audio/reality_set_lv{1..3}_b{0..4}.mp3` (15개, EP.01)
  - `audio/u1/` (150개, EP.02~11)
  - `audio/u2/` (90개, EP.12~17)
  - `audio/u3/` (120개, EP.18~25)
  - `audio/u4/` (105개, EP.26~32)
- 정적 호스팅 설정:
  - `.nojekyll` (GitHub Pages 점 파일/폴더 처리)
  - `_headers` (Cloudflare Pages / Netlify용 MP3 `Accept-Ranges: bytes` · `Content-Type: audio/mpeg` 헤더)
  - `vercel.json` (Vercel용 `/audio/*.mp3` 헤더)
- 유튜브 운영 키트: `youtube_upload_kit_all_32.md`, `youtube_upload_kit_all_32.csv` (UTF-8 BOM)

### C. Claude Code 직접 연동 (네이티브 런처 + 슬래시 명령어 + 다중 배포 스크립트)
- **프리뷰 런처 추가**: `D:\수학세미나-v3\.claude\launch.json` 에 `"reality-mgs-32"` (`python -m http.server 8789 --directory reality-mgs-32`, 포트 `8789`) 등록 완료
- **슬래시 명령어 등록**: `D:\수학세미나-v3\.claude\commands\deploy-reality-32.md` (`/deploy-reality-32`)
- **안전 배포 스크립트**: `D:\수학세미나-v3\deploy-reality-32.ps1` (`-Target github|firebase|cloudflare|vercel|netlify`, `-DryRun` 지원, `git add -A` 원천 차단)

### D. 원본 작업물 및 로컬 변환 도구 (`D:\math_shorts\`)
- 생성 스크립트: `build_unit1_reality.py` ~ `build_unit4_reality.py`
- FFmpeg 쇼츠 MP4 자동 변환기: `D:\math_shorts\convert_webm_to_mp4.ps1`, `D:\math_shorts\변환_유튜브쇼츠_MP4.bat` (`1080×1920`, 60fps H.264 + AAC 192k → `D:\math_shorts\mp4_ready\`)
- 로컬 테스트 서버: `node D:\math_shorts\serve.js` (`http://127.0.0.1:8788/`)

---

## 2. 확인한 것 (Verified)
- 번들 내 480개 MP3 전수 존재 확인 및 루트 절대경로(`"/audio/"`, `"/assets/"`, `"/reality_unit"`, `href="/?sample="`) **0건** 확인
- `reality_unit1..4_data.js` 및 `index.html` / `reality_set_sample.html` 인라인 `<script>` 구문 `node --check` exit `0`
- `http://127.0.0.1:8788/deploy_reality_32/` 서브패스 경로에서 HTML, JS, JPG, 단원별 샘플 MP3 HTTP `200 OK` 동작 확인

---

## 3. 확인 못 한 것 (Not Run Here — Claude Code에서 사용자 승인 후 실행)
- 실제 외부 원격 배포(`git push`, `wrangler pages deploy`, `netlify deploy`, `vercel --prod`, `firebase deploy`)는 사용자 최종 확인 및 로그인 토큰 컨텍스트에서 실행하도록 **의도적으로 보류**했습니다. (`AGENTS.md` 원칙: 커밋·푸시는 사용자 지시 시 실행)
- `d:\수학세미나-v3` 의 기존 `index.html`, `shorts-studio-hub.html` 에 `reality-mgs-32` 링크 카드를 추가하는 UI 편집은 기존 파일 보존 원칙에 따라 아직 반영하지 않았습니다 (원하실 경우 아래 프롬프트로 Claude Code에 바로 지시 가능).

---

## 4. 알아 둘 점 (Important Notes) & 현재 PC 로그인/인증 상태
1. **실측된 CLI 인증 상태 (즉시 배포 가능한 2곳 확보!)**:
   - ✅ **Git 원격 인증**: 인증 완료 (`origin` = `https://github.com/jungyeonsu0330/youtube-math-studio.git`, `main` `73e4508`)
   - ✅ **Firebase CLI**: 로그인 완료 (`naturaljung@gmail.com` · `D:\수학세미나-v3\claude-math-v2\.firebaserc` → `math-v2-lab`)
   - ⏸️ **gh / wrangler / vercel / netlify**: 현재 미로그인 상태 (`wrangler login` / `vercel login` 등 필요)
2. **GitHub 원격 저장소 주의 (`d:\수학세미나-v3`)**:
   - 현재 `origin` 은 `jungyeonsu0330/youtube-math-studio.git`, 기존 `deploy-shorts-to-github.ps1` 에는 `Eduvibe-AI/youtube-math-studio.git` 이 적혀 있으므로 푸시 전 확인 필요.
3. **작업 트리 주의 (`d:\수학세미나-v3`)**:
   - 미추적 테스트 PNG들이 많으므로 **`git add -A` 금지** — `.\deploy-reality-32.ps1 -Target github` 가 지정 3개 경로(`reality-mgs-32`, `deploy-reality-32.ps1`, `CLAUDE_HANDOFF_REALITY_32.md`)만 안전하게 스테이징합니다 (`.claude/` 는 `.gitignore` 에 따라 로컬 전용 유지).
4. **클로드 코드에서 1줄 실행 명령어**:
   ```powershell
   # 드라이런 점검
   powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy-reality-32.ps1 -Target github -DryRun
   powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy-reality-32.ps1 -Target firebase -DryRun

   # 실배포 (GitHub Pages 또는 Firebase Hosting)
   powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy-reality-32.ps1 -Target github
   powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy-reality-32.ps1 -Target firebase
   ```

---

## 💬 클로드 코드(`claude`)에 바로 입력할 명령/프롬프트

`d:\수학세미나-v3` 에서 Claude Code를 열고 **`/deploy-reality-32`** 를 바로 입력하시거나 아래 문장을 붙여넣으시면 됩니다:

```text
/deploy-reality-32 github 로 바로 배포하고 라이브 URL HTTP 200 검증해 줘.
```
(Firebase Hosting으로 바로 올리시려면 `/deploy-reality-32 firebase`!)
