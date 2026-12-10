# GitLab Runner

GitLab CI/CD 작업을 받아 Docker 컨테이너에서 실행하는 러너입니다. (Docker executor)

> 러너 버전(major.minor)은 연결할 GitLab 버전과 맞춰 주세요. 이 앱의 `19.6.2`는 GitLab `19.6.x`용입니다.

## 설치 전 준비: 러너 인증 토큰 만들기

1. GitLab에서 **Admin > CI/CD > Runners > New instance runner** (그룹/프로젝트 러너는 각 Settings > CI/CD > Runners)
2. 태그, 설명 등을 입력하고 **Create runner**
3. 화면에 나오는 `glrt-`로 시작하는 토큰을 복사해 설치 폼의 **러너 인증 토큰**에 입력합니다.

## GitLab 주소

러너와 작업 컨테이너는 모두 `1panel-network`에 붙기 때문에 같은 서버의 GitLab에 컨테이너 이름으로 접근할 수 있습니다.

- 컨테이너 이름: `http://1Panel-gitlab-xxxx` (1Panel 컨테이너 목록에서 확인)
- 서버 IP: `http://서버IP:10103`

GitLab의 `external_url`이 작업 컨테이너에서 접근되지 않는 주소라면 **Clone URL 재정의**에 접근 가능한 주소를 넣으세요.

## 설정 변경

설치 디렉터리의 `data/config/config.toml`을 수정하면 러너가 자동으로 다시 읽습니다. 설치 폼 값은 최초 설치 때만 config.toml 생성에 쓰입니다.

## 주의

- 호스트의 `/var/run/docker.sock`을 마운트하므로 러너에서 실행되는 작업은 호스트 Docker를 제어할 수 있습니다. 신뢰하는 프로젝트만 연결하세요.
- Docker-in-Docker(`docker:dind` 서비스)를 쓰려면 privileged를 `true`로 설치하세요.

## 링크

- 문서: https://docs.gitlab.com/runner/
- 소스: https://gitlab.com/gitlab-org/gitlab-runner
