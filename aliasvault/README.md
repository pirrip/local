# AliasVault

AliasVault는 종단간 암호화를 지원하는 오픈소스 셀프호스팅 비밀번호 및 이메일 별칭 관리자입니다.
웹 앱, 브라우저 확장(Chrome·Firefox·Edge·Safari), iOS·Android 앱을 제공하며, 사이트마다 고유한 이메일 별칭을 만들고 그 메일을 AliasVault 안에서 바로 받을 수 있습니다.

## 접속 주소

- 웹 앱: `http://서버IP:웹포트/`, 여기서 내 계정을 만듭니다
- 관리자 패널: `http://서버IP:웹포트/admin`
- API: `http://서버IP:웹포트/api`, 브라우저 확장과 모바일 앱에 입력하는 서버 주소입니다

## HTTPS 설정 (필수)

이 컨테이너는 TLS를 직접 제공하지 않습니다. `localhost`가 아닌 주소로 웹 앱을 쓰거나 모바일 앱을 연결하려면 HTTPS가 반드시 필요합니다.

1. 1Panel의 **웹사이트 → 생성 → 리버스 프록시**에서 도메인을 추가하고 `http://127.0.0.1:웹포트`로 프록시합니다.
2. Let's Encrypt 같은 공인 인증서를 발급해 HTTPS를 켭니다. 모바일 앱은 자체 서명 인증서를 거부합니다.
3. 관리자 패널은 WebSocket을 사용합니다. 1Panel 리버스 프록시는 기본적으로 Upgrade 헤더를 전달하지만, 직접 설정을 바꿨다면 확인하세요.

## 관리자 계정 만들기

관리자 계정은 기본으로 만들어지지 않습니다. 1Panel의 **컨테이너** 메뉴에서 이 앱의 터미널을 열거나 SSH에서 다음을 실행하세요.

```bash
docker exec -it <컨테이너 이름> aliasvault reset-admin-password -y
docker restart <컨테이너 이름>
```

출력된 비밀번호로 `/admin`에 `admin` 계정으로 로그인합니다.

## 내 도메인으로 메일 받기 (선택)

1. 서버에 공인 IPv4가 있어야 하고, 25·587 포트가 열려 있어야 합니다. 일부 가정용 회선은 25 포트를 막습니다.
2. DNS 설정 예시 (`example.com`):
   - `mail` A 레코드 → 서버 IP
   - `@` MX 레코드 (우선순위 10) → `mail.example.com`
3. 앱 설정의 **개인 이메일 도메인**에 `example.com`을 입력하고 앱을 다시 빌드합니다.

비워 두면 공용 도메인(SpamOK)으로 별칭을 만들 수 있지만 프라이버시가 제한됩니다.

## 데이터 위치

앱 설치 폴더의 `data/` 아래에 `database`, `secrets`, `logs`, `certificates`가 저장됩니다. **`secrets` 폴더를 잃으면 데이터를 복구할 수 없으니** 데이터베이스와 함께 백업하세요.

## 관련 링크

- 공식 사이트: https://www.aliasvault.com/
- 문서: https://docs.aliasvault.com/
- GitHub: https://github.com/aliasvault/aliasvault
