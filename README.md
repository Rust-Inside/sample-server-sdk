# Run the sample Rust server

[한국어](README.ko.md)

Starting with v0.3.0, one Rust executable from `sample-rust-core` handles profiles and reports. Use this repository to run the server and exercise its HTTP API. [Rust service source](https://github.com/Rust-Inside/sample-rust-core/tree/v0.3.0) · [Server executable and OpenAPI contract](https://github.com/Rust-Inside/sample-rust-core/releases/tag/v0.3.0)

## Run on x86-64 Linux

```sh
curl -fLO https://github.com/Rust-Inside/sample-rust-core/releases/download/v0.3.0/sample-rust-core-server-x86_64-unknown-linux-gnu-0.3.0.tar.gz
tar -xzf sample-rust-core-server-x86_64-unknown-linux-gnu-0.3.0.tar.gz
export SAMPLE_API_TOKEN="$(openssl rand -hex 24)"
./sample-rust-core
```

To run from source on macOS or another Rust host, check out the service’s `v0.3.0` tag, set the token and run `cargo run --locked`. [Source setup](https://github.com/Rust-Inside/sample-rust-core/blob/v0.3.0/README.md)

## Call the server

Set the same `SAMPLE_API_TOKEN` in another terminal and run from this repository:

```sh
bash example/report.sh
```

`POST /rpc/getMe` returns the demo profile. `POST /rpc/report` returns the receipt for the saved report. The example uses `http://127.0.0.1:8080` by default; set `SAMPLE_API_ORIGIN` to change it. SQLite stores reports in `reports.sqlite` in the server’s working directory.

For the JVM JAR used by older Kotlin/Spring services, see the [v0.2.0 guide](https://github.com/Rust-Inside/sample-server-sdk/blob/v0.2.0/README.md). [MIT](LICENSE)
