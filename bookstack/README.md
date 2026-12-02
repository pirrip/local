# BookStack

**BookStack** 는 정보를 정리하고 저장하기 위한 간단한 셀프 호스팅 위키/문서 플랫폼입니다. 책장(Shelf) → 책(Book) → 챕터(Chapter) → 페이지(Page) 구조로 문서를 관리합니다.

## 주요 기능

- WYSIWYG 및 Markdown 에디터
- 페이지 리비전(버전) 관리, 전문 검색
- 역할 기반 권한 관리 (책/챕터/페이지 단위)
- LDAP, SAML2, OIDC 로그인 및 2단계 인증(MFA)
- draw.io 다이어그램 내장, PDF/HTML/Markdown 내보내기
- 다국어 UI (한국어 포함)

## 설치 전 준비

1. 1Panel 앱스토어에서 **MySQL** 또는 **MariaDB** 를 먼저 설치하세요.
2. 설치 화면의 **외부 접속 URL** 에는 실제로 브라우저에서 접속할 주소를 정확히 입력하세요 (예: `https://wiki.example.com`). 이 값이 틀리면 CSS/이미지가 깨지거나 로그인 후 잘못된 주소로 리다이렉트됩니다.
3. 도메인으로 쓰려면 1Panel **웹사이트 → 리버스 프록시** 로 `http://127.0.0.1:<포트>` 를 연결하고 HTTPS 를 활성화하세요.

## 기본 계정

- 이메일: `admin@admin.com`
- 비밀번호: `password`

> 첫 로그인 후 반드시 이메일과 비밀번호를 변경하세요.

## 참고

- 데이터(업로드 파일, 설정, `APP_KEY`)는 앱 디렉터리의 `data/` 에 저장됩니다. `data/app_key.env` 는 설치 시 자동 생성되며, 분실 시 세션과 MFA 정보를 복호화할 수 없으니 백업에 포함하세요.
- 외부 URL 변경 후 기존 콘텐츠의 링크를 바꾸려면 컨테이너 터미널에서 실행:
  `php /app/www/artisan bookstack:update-url <이전URL> <새URL>`

## 링크

- 공식 사이트: https://www.bookstackapp.com/
- 문서: https://www.bookstackapp.com/docs/
- GitHub: https://github.com/BookStackApp/BookStack
