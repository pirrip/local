# Teleport

Teleport은 SSH 서버, Kubernetes, 데이터베이스, 웹 앱, Windows 데스크톱에 대한 인증서 기반 통합 접근 플랫폼입니다. 감사 로그, 세션 녹화, RBAC, MFA를 지원합니다.

## 설치 전 준비

- `teleport.example.com` 같은 도메인의 DNS가 서버 IP를 가리켜야 합니다.
- 앱 실행에는 1GB 이상의 메모리를 권장합니다.

## TLS 모드

| 모드 | 설명 |
|---|---|
| `selfsigned` (기본) | Teleport가 자체 서명 인증서를 사용합니다. 1Panel **웹사이트 → 리버스 프록시**로 `https://127.0.0.1:3080`에 연결하고 웹사이트에서 SSL을 발급하세요. WebSocket 지원을 켜야 합니다. |
| `acme` | Teleport가 Let's Encrypt 인증서를 직접 발급합니다. **포트를 443으로** 설정하고 ACME 이메일을 입력하세요. 443 포트를 다른 서비스(OpenResty 등)가 쓰고 있으면 안 됩니다. |

### 리버스 프록시 예시 (OpenResty, selfsigned 모드)

```nginx
location / {
    proxy_pass https://127.0.0.1:3080;
    proxy_ssl_verify off;
    proxy_http_version 1.1;
    proxy_set_header Host $host;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "upgrade";
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_read_timeout 3600s;
}
```

## 첫 관리자 계정 만들기

설치 후 1Panel 컨테이너 터미널이 아닌 **호스트 셸**에서 실행합니다 (distroless 이미지에는 셸이 없습니다).

```bash
docker exec teleport tctl users add admin --roles=editor,access --logins=root,ubuntu
```

출력된 초대 링크를 열어 비밀번호와 OTP/패스키를 등록합니다.

## 서버(노드) 추가

웹 UI → **Enroll New Resource**에서 안내에 따라 설치 스크립트를 실행하면 됩니다. 모든 트래픽은 공개 포트 하나(TLS 멀티플렉싱)로 통합됩니다.

## 설정 파일

- 설정: `data/config/teleport.yaml` (최초 설치 때 한 번만 생성되며, 이후 직접 수정 후 앱을 재시작하세요)
- 데이터: `data/data`

## 링크

- 공식 사이트: https://goteleport.com/
- 문서: https://goteleport.com/docs/
- GitHub: https://github.com/gravitational/teleport
