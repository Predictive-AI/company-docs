# 📁 Git LFS 사용 가이드

프리딕티브AI 문서 저장소에서 대용량 파일을 관리하기 위한 Git LFS 사용법을 안내합니다.

## 🎯 Git LFS란?

Git Large File Storage(LFS)는 대용량 파일을 효율적으로 관리하기 위한 Git 확장 기능입니다.

### 왜 필요한가요?

- **GitHub 제한**: 개별 파일 100MB, 저장소 권장 크기 1GB
- **성능 향상**: 대용량 파일을 별도 저장소에서 관리
- **효율적인 클론**: 필요한 파일만 다운로드

## 📋 LFS 적용 파일 유형

현재 설정된 파일 유형들:

### 📄 문서 파일

- `.pdf`, `.docx`, `.pptx`, `.xlsx`
- `.doc`, `.ppt`, `.xls`

### 🖼️ 이미지 파일

- `.png`, `.jpg`, `.jpeg`, `.gif`
- `.tiff`, `.bmp`, `.webp`, `.svg`, `.ico`

### 🎥 미디어 파일

- **비디오**: `.mp4`, `.mov`, `.avi`, `.mkv`, `.wmv`
- **오디오**: `.mp3`, `.wav`, `.flac`, `.aac`, `.m4a`

### 🗜️ 압축 파일

- `.zip`, `.rar`, `.7z`, `.tar.gz`, `.tar.bz2`

### 💾 기타

- **데이터베이스**: `.db`, `.sqlite`, `.sqlite3`
- **설치 파일**: `.dmg`, `.pkg`, `.exe`, `.msi`
- **폰트**: `.ttf`, `.otf`, `.woff`, `.woff2`
- **디자인**: `.ai`, `.psd`, `.sketch`, `.fig`

## 🛠️ 사용법

### 파일 추가

```bash
# 일반적인 git add와 동일하게 사용
git add path/to/large-file.pdf
git commit -m "대용량 PDF 파일 추가"
```

### LFS 파일 확인

```bash
# LFS로 추적되는 파일 목록
git lfs ls-files

# LFS 상태 확인
git lfs status
```

### 저장소 클론

```bash
# 모든 LFS 파일 포함하여 클론
git clone https://github.com/your-repo/company-docs.git

# LFS 파일 없이 빠른 클론 (필요 시 개별 다운로드)
git clone --filter=blob:none https://github.com/your-repo/company-docs.git
```

### 특정 LFS 파일 다운로드

```bash
# 모든 LFS 파일 다운로드
git lfs pull

# 특정 파일만 다운로드
git lfs pull --include="*.pdf"
```

## 📁 권장 디렉토리 구조

```
company-docs/
├── data/
│   ├── reports/              # PDF 보고서들
│   ├── patents/              # 특허 문서 (PDF)
│   └── certifications/       # 인증서 이미지/PDF
├── media/
│   ├── presentations/        # PPT, PDF 발표자료
│   ├── videos/              # 회사 소개 동영상
│   └── images/              # 고해상도 이미지
├── assets/
│   ├── logos/               # 로고 파일 (PNG, SVG)
│   ├── diagrams/            # 기술 다이어그램
│   └── fonts/               # 브랜드 폰트
└── temp_large_files/        # 임시 대용량 파일 (.gitignore)
```

## ⚠️ 주의사항

### 1. LFS 설정 전 기존 파일

- 이미 커밋된 대용량 파일은 자동으로 LFS로 이동되지 않음
- 필요시 `git lfs migrate` 명령어 사용

### 2. 협업 시 주의점

- 모든 팀원이 Git LFS 설치 필요
- 첫 클론 시 시간이 더 걸릴 수 있음

### 3. GitHub LFS 용량 제한

- **무료**: 1GB 저장소 + 1GB 대역폭/월
- **유료**: 필요에 따라 추가 구매 가능

## 🔧 문제 해결

### Git LFS 재설치

```bash
# LFS 재초기화
git lfs install --force

# LFS 훅 업데이트
git lfs update --manual
```

### 파일이 LFS로 추적되지 않을 때

```bash
# .gitattributes 확인
cat .gitattributes

# 파일 유형별 LFS 추가
git lfs track "*.pdf"
git add .gitattributes
git commit -m "PDF 파일 LFS 추적 추가"
```

### 기존 파일을 LFS로 마이그레이션

```bash
# 특정 파일 유형 마이그레이션
git lfs migrate import --include="*.pdf" --everything

# 주의: 이 명령어는 Git 히스토리를 재작성합니다!
```

## 📊 모니터링

### 저장소 크기 확인

```bash
# 일반 Git 객체 크기
du -sh .git/objects

# LFS 객체 크기
du -sh .git/lfs

# 전체 저장소 크기
du -sh .
```

### LFS 사용량 확인

```bash
# GitHub에서 LFS 사용량 확인
git lfs env
```

## 🎯 모범 사례

1. **파일 크기 기준**

   - 10MB 이상: LFS 사용 고려
   - 50MB 이상: 반드시 LFS 사용
   - 100MB 이상: GitHub 업로드 불가

2. **파일 관리**

   - 불필요한 대용량 파일 정기적 정리
   - 압축 가능한 파일은 압축 후 업로드
   - 중복 파일 방지

3. **커밋 메시지**
   - LFS 파일 추가 시 명확한 설명
   - 파일 용도와 크기 정보 포함

---

> 문의사항이 있으시면 tech@aipredictive.com으로 연락주세요.

> 최종 업데이트: 2025-01-07
