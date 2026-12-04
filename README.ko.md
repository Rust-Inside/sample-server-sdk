# 샘플 Rust 서버 실행하기

[English](README.md)

v0.5.0의 `sample-rust-core` 실행 파일 하나가 프로필 조회와 게시물 신고를 처리합니다. [Rust 서비스 코드](https://github.com/Rust-Inside/sample-rust-core/tree/v0.5.0) · [서버 실행 파일과 OpenAPI 명세](https://github.com/Rust-Inside/sample-rust-core/releases/tag/v0.5.0)

서버 소스를 실행하려면 `sample-rust-core`의 main에서 `.env.example`을 `.env`로 복사하세요. `DATABASE_URL`과 `SAMPLE_API_TOKEN`을 채우고 `cargo run --locked`를 실행하면 됩니다. [소스 실행 가이드](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.ko.md)

v0.5.0 실행 파일은 사진·동영상 첨부도 처리합니다. `.env`의 `REPORT_IMAGE_EXTENSIONS`와 `REPORT_VIDEO_EXTENSIONS`로 허용 형식을 설정합니다. [첨부 설정과 호출 예제](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.ko.md#신고에-사진동영상-첨부)

## Linux x86-64에서 실행

```sh
curl -fLO https://github.com/Rust-Inside/sample-rust-core/releases/download/v0.5.0/sample-rust-core-server-x86_64-unknown-linux-gnu-0.5.0.tar.gz
tar -xzf sample-rust-core-server-x86_64-unknown-linux-gnu-0.5.0.tar.gz
export DATABASE_URL=sqlite://./reports.sqlite
export SAMPLE_API_TOKEN="$(openssl rand -hex 24)"
./sample-rust-core
```

## 서버 호출

다른 터미널에 같은 `SAMPLE_API_TOKEN`을 설정한 뒤 저장소 루트에서 실행하세요.

```sh
bash example/report.sh
```

스크립트는 `POST /rpc/getMe`로 프로필을 조회하고 `POST /rpc/report`로 신고 접수증을 받습니다. 서버는 작업 디렉터리의 `reports.sqlite`에 신고를 저장합니다. 주소가 `http://127.0.0.1:8080`과 다르면 `SAMPLE_API_ORIGIN`을 설정하세요.

[Kotlin/Spring용 JVM JAR 가이드(v0.2.0)](https://github.com/Rust-Inside/sample-server-sdk/blob/v0.2.0/README.ko.md) · [MIT](LICENSE)
