# 샘플 Rust 서버 실행하기

[English](README.md)

v0.3.0부터 프로필 조회와 신고 처리는 `sample-rust-core`의 Rust 실행 파일 하나에서 동작합니다. 이 저장소에서는 서버를 실행하고 HTTP로 호출하는 방법을 확인할 수 있습니다. [Rust 서비스 코드](https://github.com/Rust-Inside/sample-rust-core/tree/v0.3.0) · [서버 실행 파일과 OpenAPI 명세](https://github.com/Rust-Inside/sample-rust-core/releases/tag/v0.3.0)

## Linux x86-64에서 실행

```sh
curl -fLO https://github.com/Rust-Inside/sample-rust-core/releases/download/v0.3.0/sample-rust-core-server-x86_64-unknown-linux-gnu-0.3.0.tar.gz
tar -xzf sample-rust-core-server-x86_64-unknown-linux-gnu-0.3.0.tar.gz
export SAMPLE_API_TOKEN="$(openssl rand -hex 24)"
./sample-rust-core
```

macOS 등에서 소스로 실행하려면 서비스의 `v0.3.0` 태그를 체크아웃하고 같은 토큰을 설정한 뒤 `cargo run --locked`를 실행하세요. [소스 실행 가이드](https://github.com/Rust-Inside/sample-rust-core/blob/v0.3.0/README.ko.md)

## 서버 호출

다른 터미널에 같은 `SAMPLE_API_TOKEN`을 설정하고 이 저장소에서 실행합니다.

```sh
bash example/report.sh
```

`POST /rpc/getMe`가 테스트 사용자의 프로필을, `POST /rpc/report`가 저장된 신고의 접수증을 반환합니다. 기본 서버 주소는 `http://127.0.0.1:8080`이며 예제에서는 `SAMPLE_API_ORIGIN`으로 바꿀 수 있습니다. DB 기본 경로는 서버 실행 디렉터리의 `reports.sqlite`입니다.

기존 Kotlin/Spring 서비스에 설치한 JVM JAR의 가이드는 [v0.2.0 문서](https://github.com/Rust-Inside/sample-server-sdk/blob/v0.2.0/README.ko.md)에서 확인하세요. [MIT](LICENSE)
