# Security Audit Skill 구성 가이드

## 개요

`/security-audit` 스킬은 **웹/API 보안 가이드 27개 항목**과 **AI/LLM 보안 가이드 20개 항목**을 기반으로 프로젝트 코드를 정적 점검하는 Claude Code 스킬입니다.

### 적용 기준
- **웹/API 보안**: 행정안전부 소프트웨어 개발보안 가이드 (설계단계 SR1-1 ~ SR4-1, 20개 항목)
- **AI/LLM 보안**: AI/LLM 개발보안 가이드라인 v1.1.0 (LLM-01 ~ LLM-20)
- **회사 체크리스트**: 8개 분류, 27개 세부 항목

---

## 스킬 파일 위치

```
.claude/commands/security-audit.md
```

---

## 사용법

### 기본 실행

Claude Code에서 아래 명령어를 입력합니다:

```
/security-audit
```

### 실행 흐름

```
1. 프로젝트 구조 파악 (package.json, 서버 진입점, 라우트)
2. 웹/API 보안 27개 항목 점검
3. AI/LLM 보안 20개 항목 점검 (AI 기능 있는 경우)
4. 코드 패턴 검색 (하드코딩 시크릿, SQL 인젝션, XSS 등)
5. 결과 보고서 생성 (docs/SECURITY_AUDIT_REPORT.md)
6. 개선 조치 (사용자 요청 시)
```

### 부분 점검

특정 카테고리만 점검하려면 인자를 전달합니다:

```
/security-audit 웹보안만
/security-audit LLM보안만
/security-audit 인증/세션만
```

---

## 점검 항목 구성

### 웹/API 보안 (27개 항목, 8개 카테고리)

| 카테고리 | 항목 수 | 핵심 점검 내용 |
|----------|---------|---------------|
| 1. 입/출력 값 검증 | 5 | XSS, CSRF, SQL Injection, XXE, 리다이렉트 |
| 2. 파일처리 | 2 | 파일 업로드 검증, 다운로드 보안 |
| 3. 접근통제 | 6 | 패스워드 정책, 계정 잠금, 관리자 분리 |
| 4. 인증/세션 | 5 | 쿠키 보안, 세션 관리, 권한 상승 |
| 5. 정보 저장/전송 | 2 | 시크릿 관리, 전송 보안 |
| 6. 오류 처리 | 2 | 에러 노출, 글로벌 핸들러 |
| 7. 컴포넌트 보안 | 4 | 서버 정보 노출, 보안 헤더, 설정 |
| 8. 기타 | 2 | 의존성 취약점, CI/CD 보안 |

### AI/LLM 보안 (20개 항목)

| 번호 | 핵심 점검 내용 |
|------|---------------|
| LLM-01~02 | 프롬프트 생성 위치, 인젝션 방어 |
| LLM-03~04 | 민감정보 노출, 에러 메시지 |
| LLM-05~06 | DoS 방어, 서드파티 보안 |
| LLM-07 | RAG 데이터 오염 |
| LLM-08~09 | 시크릿 키 관리, 파라미터 변조 |
| LLM-10~11 | 권한 관리, 사용자 동의 |
| LLM-12~15 | 샌드박스, 모델 보안, 학습 데이터 |
| LLM-16~18 | 통신 보안, 접근 제어, 입출력 검증 |
| LLM-19~20 | 로그/모니터링, 미정의 취약점 |

---

## 정부 개발보안 가이드 매핑

스킬의 점검 항목은 정부 가이드의 설계단계 20개 항목과 매핑됩니다:

| 정부 기준 | 항목명 | 스킬 항목 |
|----------|--------|----------|
| SR1-1 | DBMS 조회 결과 검증 | 1-2 (SQL Injection) |
| SR1-2 | XML 조회 결과 검증 | 1-4 (XXE) |
| SR1-5 | 웹 서비스 요청 결과 검증 | 1-1 (XSS) |
| SR1-6 | 중요기능 수행 요청 검증 | 1-1 (CSRF) |
| SR1-9 | 보안기능 입력값 검증 | 1-3 (파라미터 조작) |
| SR1-10 | 업로드/다운로드 검증 | 2-1, 2-2 |
| SR2-1 | 인증 대상 및 방식 | 3-3, 4-4 |
| SR2-2 | 인증 수행 제한 | 3-2 |
| SR2-3 | 비밀번호 관리 | 3-1 |
| SR2-4 | 중요자원 접근통제 | 3-4, 4-3, 4-5 |
| SR2-7 | 중요정보 저장 | 5-1 |
| SR2-8 | 중요정보 전송 | 5-2 |
| SR3-1 | 예외처리 | 6-1, 6-2, 7-1 |
| SR4-1 | 세션통제 | 4-1, 4-2 |

---

## 다른 프로젝트에서 사용하기 (ZIP 패키지)

### ZIP 패키지 구성

`scripts/security-audit-skill/` 디렉토리를 ZIP으로 묶어 배포합니다:

```
security-audit-skill.zip
├── security-audit.md           # 스킬 본체 (47개 점검 항목)
├── SECURITY_SKILL_GUIDE.md     # 상세 가이드 (마크다운)
├── SECURITY_SKILL_GUIDE.html   # 상세 가이드 (HTML - 브라우저에서 바로 열기)
├── install.sh                  # Linux/Mac 설치 스크립트
├── install.bat                 # Windows 설치 스크립트
└── README.md                   # 사용 안내
```

### 설치 절차

**1. ZIP 파일을 대상 서버로 전송**

```bash
scp security-audit-skill.zip user@server:/tmp/
```

**2. 압축 해제**

```bash
# Linux / Mac
unzip security-audit-skill.zip -d security-audit-skill
cd security-audit-skill
```

```cmd
REM Windows (PowerShell)
Expand-Archive -Path security-audit-skill.zip -DestinationPath security-audit-skill
cd security-audit-skill
```

**3. 설치 (3가지 방법 중 택 1)**

#### 방법 A: 설치 스크립트 사용 (권장)

```bash
# Linux/Mac — 특정 프로젝트에 설치
bash install.sh /path/to/project

# Linux/Mac — 글로벌 설치 (모든 프로젝트 공용)
bash install.sh
```

```cmd
REM Windows — 특정 프로젝트에 설치
install.bat C:\path\to\project

REM Windows — 글로벌 설치
install.bat
```

#### 방법 B: 수동 복사

```bash
mkdir -p /path/to/project/.claude/commands
cp security-audit.md /path/to/project/.claude/commands/

# (선택) 가이드 문서도 복사
mkdir -p /path/to/project/docs
cp SECURITY_SKILL_GUIDE.md /path/to/project/docs/
cp SECURITY_SKILL_GUIDE.html /path/to/project/docs/
```

#### 방법 C: 글로벌 등록 (모든 프로젝트 공용)

```bash
# ~/.claude/commands/ 에 배치 → 모든 프로젝트에서 /security-audit 호출 가능
mkdir -p ~/.claude/commands
cp security-audit.md ~/.claude/commands/
```

> **참고**: 프로젝트별 커스터마이징이 필요하면 프로젝트 로컬 설치(방법 A/B)를 권장합니다.

### 가이드 문서 보기

| 형식 | 파일 | 보는 방법 |
|------|------|----------|
| 마크다운 | `SECURITY_SKILL_GUIDE.md` | GitHub, VS Code, 마크다운 뷰어 |
| HTML | `SECURITY_SKILL_GUIDE.html` | 브라우저에서 더블클릭 (외부 의존성 없음) |

### 설치 확인

Claude Code에서 `/`를 입력하면 자동완성에 `security-audit`이 표시되면 성공입니다.

---

## 기술 스택별 조정

스킬은 Node.js + Express + React 기반으로 작성되었지만, 다른 스택에서도 점검 항목 자체는 동일합니다. 코드 검색 패턴만 조정하면 됩니다:

### Python (Django/Flask)

| 점검 항목 | Node.js 패턴 | Python 패턴 |
|----------|-------------|-------------|
| SQL Injection | `grep "SELECT.*+"` | `grep "execute.*%\|execute.*format\|execute.*f'"` |
| 시크릿 노출 | `grep "process.env"` | `grep "os.environ\|settings.SECRET"` |
| Rate Limit | `express-rate-limit` | `django-ratelimit`, `flask-limiter` |
| 보안 헤더 | `helmet` | `django-security-middleware`, `flask-talisman` |
| CSRF | `csrfProtection.js` | `CsrfViewMiddleware` (Django 내장) |

### Java (Spring Boot)

| 점검 항목 | Node.js 패턴 | Java 패턴 |
|----------|-------------|-----------|
| SQL Injection | parameterized query | `PreparedStatement`, `@Query` (JPA) |
| 인증 | `authenticateToken` | `Spring Security FilterChain` |
| 보안 헤더 | `helmet` | `HttpSecurity.headers()` |
| CSRF | `csrfProtection.js` | `CsrfConfigurer` (Spring Security 내장) |

---

## 보고서 출력 형식

점검 결과는 두 개의 보고서로 생성됩니다:

| 보고서 | 파일명 | 내용 |
|--------|--------|------|
| 웹/API 보안 | `docs/SECURITY_AUDIT_REPORT.md` | 27개 항목 점검 결과 + 개선 우선순위 |
| AI/LLM 보안 | `docs/LLM_SECURITY_AUDIT.md` | 20개 항목 점검 결과 + 개선 이력 |

### 보고서 구조

```
1. 종합 요약 (양호/미흡/해당없음 통계)
2. 상세 점검 결과 (항목별 판정 + 근거 + 코드 위치)
3. 정부 가이드 매핑 (SR1-1 ~ SR4-1 대응표)
4. 미흡 항목 개선 우선순위 (Phase 1~3)
5. 양호 항목 현황 (유지 필요 목록)
```

---

## 스킬 커스터마이징

### 점검 항목 추가/수정

`security-audit.md` 파일의 체크리스트 테이블에 행을 추가하면 됩니다:

```markdown
| N-N | 새 점검 항목 | 중요 | SR코드 | 점검 방법 설명 |
```

### 조치 패턴 추가

Step 6의 "일반적인 조치 패턴" 섹션에 새로운 패턴을 추가합니다.

### 코드 검색 패턴 추가

Step 4의 bash 명령어 목록에 새로운 grep 패턴을 추가합니다.

---

## 참고 자료

- [소프트웨어 개발보안 가이드 (행정안전부)](docs/소프트웨어_개발보안_가이드.pdf) — 설계/구현 단계 보안 요구사항
- [AI/LLM 개발보안 가이드라인 v1.1.0] — LLM-01 ~ LLM-20 점검 기준
- [OWASP Top 10](https://owasp.org/www-project-top-ten/) — 웹 애플리케이션 보안 위험 Top 10
- [OWASP LLM Top 10](https://owasp.org/www-project-top-10-for-large-language-model-applications/) — LLM 애플리케이션 보안 위험 Top 10

---

**최종 업데이트**: 2026-03-17
**버전**: 1.0
