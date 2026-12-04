# Run the sample Rust server

[한국어](README.ko.md)

In v0.5.0, `sample-rust-core` serves the profile and report APIs from one Rust executable. [Rust service source](https://github.com/Rust-Inside/sample-rust-core/tree/v0.5.0) · [Server executable and OpenAPI contract](https://github.com/Rust-Inside/sample-rust-core/releases/tag/v0.5.0)

To run from source, copy `.env.example` to `.env` on the main branch of `sample-rust-core`, set `DATABASE_URL` and `SAMPLE_API_TOKEN`, and run `cargo run --locked`. [Source setup](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.md)

The v0.5.0 server also accepts photo and video attachments. Configure `REPORT_IMAGE_EXTENSIONS` and `REPORT_VIDEO_EXTENSIONS` in `.env`. [Upload settings and example](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.md#attach-photos-and-videos-to-a-report)

## Run on x86-64 Linux

```sh
curl -fLO https://github.com/Rust-Inside/sample-rust-core/releases/download/v0.5.0/sample-rust-core-server-x86_64-unknown-linux-gnu-0.5.0.tar.gz
tar -xzf sample-rust-core-server-x86_64-unknown-linux-gnu-0.5.0.tar.gz
export DATABASE_URL=sqlite://./reports.sqlite
export SAMPLE_API_TOKEN="$(openssl rand -hex 24)"
./sample-rust-core
```

## Call the server

In a second terminal, set the same `SAMPLE_API_TOKEN` and run this from the repository root.

```sh
bash example/report.sh
```

The script calls `POST /rpc/getMe` for the demo profile and `POST /rpc/report` for a receipt. The server saves reports in `reports.sqlite` in its working directory. Set `SAMPLE_API_ORIGIN` if the server URL differs from `http://127.0.0.1:8080`.

[Kotlin/Spring JVM JAR guide (v0.2.0)](https://github.com/Rust-Inside/sample-server-sdk/blob/v0.2.0/README.md) · [MIT](LICENSE)
