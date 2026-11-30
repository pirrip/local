# Apache Guacamole

Apache Guacamole은 클라이언트 설치 없이 웹 브라우저만으로 RDP, VNC, SSH, Telnet, Kubernetes에 접속하는 원격 데스크톱 게이트웨이입니다.

## 구성

| 컨테이너 | 역할 |
|---|---|
| `guacamole` | 웹 애플리케이션 (포트 8080) |
| `guacd` | 원격 프로토콜 프록시 데몬 |
| `postgres` | 사용자·연결 정보 저장 DB |
| `initdb` | 최초 1회 DB 스키마 SQL 생성 후 종료 (정상) |

## 첫 로그인

- 주소: `http://서버IP:8080/`
- 기본 계정: **guacadmin / guacadmin**
- 로그인 후 반드시 **설정 → 사용자**에서 비밀번호를 변경하거나 새 관리자를 만들고 guacadmin을 삭제하세요.

## 리버스 프록시 (1Panel 웹사이트)

`http://127.0.0.1:8080`으로 리버스 프록시하고, WebSocket 헤더가 필요합니다.

```nginx
location / {
    proxy_pass http://127.0.0.1:8080;
    proxy_buffering off;
    proxy_http_version 1.1;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection $http_connection;
    proxy_read_timeout 3600s;
}
```

Cloudflare 프록시를 쓸 경우 **WebSockets를 ON**으로 설정하세요.

## 데이터 경로

- `data/postgres`: DB 데이터
- `data/initdb`: 초기화 SQL (DB가 비어 있을 때만 적용)
- `data/drive`: RDP 드라이브 리다이렉션용 (연결 설정에서 드라이브 경로를 `/drive`로 지정)
- `data/record`: 세션 녹화 저장 (녹화 경로를 `/record`로 지정)

## 업그레이드 주의

DB 스키마 변경이 필요한 버전으로 올릴 때는 공식 문서의 `schema/upgrade` SQL을 직접 적용해야 합니다.

## 링크

- 공식 사이트: https://guacamole.apache.org/
- 문서: https://guacamole.apache.org/doc/gug/
