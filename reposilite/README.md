# Reposilite

Nexus, Archiva, Artifactory를 대체할 수 있는 가벼운 Maven 저장소 관리자입니다. Maven, Gradle, SBT를 지원합니다.

## 주요 기능

- 기본 저장소 `releases`, `snapshots`, `private` 제공
- 웹 대시보드 (저장소 브라우저, 관리 패널)
- 토큰 기반 인증 및 경로별 권한
- Maven Central 등 원격 저장소 프록시(미러)
- 로컬 파일시스템 또는 S3 스토리지

## 처음 사용하기

1. 설치할 때 입력한 **초기 관리자 토큰 이름/비밀번호**로 대시보드(`http://서버IP:포트`)에 로그인합니다.
2. 이 토큰은 **임시 토큰**이라 컨테이너가 재시작될 때마다 다시 만들어집니다. 대시보드 Console에서 영구 토큰을 만들어 두세요.
   ```
   token-generate -s <비밀번호> deployer m
   ```
   (`m` = 관리자 권한)

## Maven 배포 설정

`pom.xml`
```xml
<distributionManagement>
  <repository>
    <id>reposilite-releases</id>
    <url>http://서버IP:포트/releases</url>
  </repository>
  <snapshotRepository>
    <id>reposilite-snapshots</id>
    <url>http://서버IP:포트/snapshots</url>
  </snapshotRepository>
</distributionManagement>
```

`~/.m2/settings.xml`
```xml
<servers>
  <server>
    <id>reposilite-releases</id>
    <username>토큰이름</username>
    <password>토큰비밀번호</password>
  </server>
  <server>
    <id>reposilite-snapshots</id>
    <username>토큰이름</username>
    <password>토큰비밀번호</password>
  </server>
</servers>
```

## Gradle (Kotlin DSL)

```kotlin
publishing {
    repositories {
        maven {
            name = "reposilite"
            url = uri("http://서버IP:포트/releases")
            credentials {
                username = "토큰이름"
                password = "토큰비밀번호"
            }
        }
    }
}
```

## 링크

- 공식 사이트: https://reposilite.com
- GitHub: https://github.com/dzikoysk/reposilite
