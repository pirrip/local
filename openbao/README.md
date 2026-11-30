# OpenBao

OpenBao는 HashiCorp Vault의 오픈소스 커뮤니티 포크로, 비밀번호·API 키·인증서 등 시크릿을 안전하게 저장하고 관리합니다.

## 설치 후 초기화 (최초 1회)

```bash
docker exec -it <컨테이너명> bao operator init -key-shares=5 -key-threshold=3
```

출력되는 **Unseal Key 5개**와 **Initial Root Token**을 반드시 안전한 곳에 보관하세요. 잃어버리면 데이터를 복구할 수 없습니다.

## 언실(Unseal)

컨테이너가 재시작될 때마다 봉인(sealed) 상태로 시작합니다. 키 3개를 입력해 해제합니다.

```bash
docker exec -it <컨테이너명> bao operator unseal   # 3번 반복, 매번 다른 키 입력
```

## 웹 UI

`http://<서버IP>:<포트>/ui` — Root Token으로 로그인합니다.
외부 공개 시에는 OpenResty 리버스 프록시(HTTPS) 뒤에 두고 포트는 외부 접근을 막으세요.

## 설정 파일

설치 디렉터리의 `config/config.hcl`을 수정한 뒤 앱을 재시작하면 됩니다.
