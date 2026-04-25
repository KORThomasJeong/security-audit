# Security Audit Skill for Claude Code

웹/API 보안 27개 항목 + AI/LLM 보안 20개 항목 = **총 47개 항목** 코드 점검 스킬

## 점검 기준
- 행정안전부 소프트웨어 개발보안 가이드 (SR1-1 ~ SR4-1)
- AI/LLM 개발보안 가이드라인 v1.1.0 (LLM-01 ~ LLM-20)

---

## 파일 구성

| 파일 | 설명 |
|------|------|
| `security-audit.md` | 스킬 본체 (47개 점검 항목 + 조치 패턴) |
| `SECURITY_SKILL_GUIDE.md` | 상세 가이드 (마크다운) |
| `SECURITY_SKILL_GUIDE.html` | 상세 가이드 (HTML - 브라우저에서 바로 열기) |
| `install.sh` | Linux/Mac 설치 스크립트 |
| `install.bat` | Windows 설치 스크립트 |
| `README.md` | 이 파일 |

---

## ZIP 패키지 사용법

### 1단계: ZIP 파일을 대상 서버로 전송

```bash
# SCP로 원격 서버에 전송
scp security-audit-skill.zip user@server:/tmp/

# 또는 USB, 공유 폴더 등 사용
```

### 2단계: 압축 해제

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

### 3단계: 설치 (3가지 방법 중 택 1)

#### 방법 A: 설치 스크립트 (권장)

```bash
# Linux / Mac — 특정 프로젝트에 설치
bash install.sh /path/to/project

# Linux / Mac — 글로벌 설치 (모든 프로젝트 공용)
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
# 스킬 파일을 프로젝트에 복사
mkdir -p /path/to/project/.claude/commands
cp security-audit.md /path/to/project/.claude/commands/

# (선택) 가이드 문서도 복사
mkdir -p /path/to/project/docs
cp SECURITY_SKILL_GUIDE.md /path/to/project/docs/
cp SECURITY_SKILL_GUIDE.html /path/to/project/docs/
```

#### 방법 C: 글로벌 등록

```bash
# 홈 디렉토리에 배치 → 모든 프로젝트에서 사용 가능
mkdir -p ~/.claude/commands
cp security-audit.md ~/.claude/commands/
```

### 4단계: 실행

```
# Claude Code에서 실행
/security-audit
```

---

## 가이드 문서 보기

| 형식 | 파일 | 보는 방법 |
|------|------|----------|
| 마크다운 | `SECURITY_SKILL_GUIDE.md` | GitHub, VS Code, 마크다운 뷰어 등 |
| HTML | `SECURITY_SKILL_GUIDE.html` | 브라우저에서 더블클릭하여 바로 열기 |

> HTML 가이드는 외부 의존성 없이 단일 파일로 동작합니다. 인터넷 연결 없이도 열 수 있습니다.

---

## 설치 확인

설치 후 Claude Code에서 `/`를 입력하면 자동완성 목록에 `security-audit`이 표시됩니다.

```
/ → security-audit 이 목록에 나타나면 설치 성공
```

---

## 지원 기술 스택

스킬은 기술 스택에 무관하게 사용 가능합니다. 기본 검색 패턴은 Node.js/Express/React 기준이며, 가이드 문서에 Python(Django/Flask), Java(Spring Boot) 조정 방법이 포함되어 있습니다.

---

## 문의

스킬 사용 중 문제가 발생하면 `SECURITY_SKILL_GUIDE.md`의 커스터마이징 섹션을 참고하세요.
