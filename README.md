# setup-jura

A GitHub Action that installs [Jura](https://github.com/chaotic-ground/jura), the dependency manager
for [Amber](https://amber-lang.com), and puts `jura` on the `PATH`.
It runs on Linux and macOS runners, x86_64 and arm64.
The steps are an Amber script, `src/setup.ab`, run by [amber-script-action](https://github.com/lens0021/amber-script-action).

## Usage

```yaml
- uses: lens0021/setup-amber@8d238a8b042c54dc73f555fa5f25948311f5a126  # v2.3.0
- uses: chaotic-ground/setup-jura@<sha>  # v0.1.0
  with:
    install: true  # runs `jura install --locked`
- run: amber test tests
```

## Inputs

| Input | Default | Description |
| --- | --- | --- |
| `jura-version` | the `jura` line of `.tool-versions`, else `latest` | Version to install, such as `0.1.1` |
| `install` | `false` | Run `jura install --locked` after installing Jura |
| `working-directory` | `.` | Where `.tool-versions` and `Jura.toml` are looked up |
| `github-token` | `github.token` | Token for looking up the latest release |

The output `jura-version` is the version installed.

Use at your own risk.

## License

Licensed under either of [Apache License 2.0](LICENSE-APACHE) or [MIT](LICENSE-MIT), at your option.
