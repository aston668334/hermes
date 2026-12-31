# hermes

Mirror of [Hermes Agent](https://github.com/NousResearch/hermes-agent) by Nous Research:
the Hermes Desktop GUI installers and the official CLI container image.

Hermes Agent is licensed under the MIT License. See `LICENSE-hermes-agent.txt`.

## Images

All images are on `ghcr.io/aston668334/hermes`. They need no login.

| What | System | Image tag | File in the image |
|---|---|---|---|
| GUI | macOS arm64 (Apple Silicon) | `v1.1.2-mac` | `HermesBundled-1.1.2-mac-arm64.dmg` (894 MB) |
| GUI | Windows | `v1.1.2-windows` | `HermesBundled-2026.8665.2170.0-win.msixbundle` (3.3 GB) |
| GUI | Linux x86_64 | `v1.0.2-linux` | `HermesBundled-1.0.2-linux-x86_64.AppImage` (1.0 GB) |
| CLI | Linux container (amd64, arm64) | `v1.0.2-cli` | Runs Hermes Agent |

Each tag also has a `latest-...` form, for example `latest-cli`.
The older versions stay available as `v1.0.2-windows` and `v1.0.2-mac`.

## GUI: get the installer

The GUI images hold only the installer file.

macOS or Linux:

```sh
TAG=v1.1.2-mac
FILE=HermesBundled-1.1.2-mac-arm64.dmg
docker pull ghcr.io/aston668334/hermes:$TAG
id=$(docker create ghcr.io/aston668334/hermes:$TAG x)
docker cp "$id":/$FILE .
docker rm "$id"
shasum -a 256 $FILE        # compare with SHA256SUMS in the version folder
```

Windows PowerShell:

```powershell
docker pull ghcr.io/aston668334/hermes:v1.1.2-windows
$id = docker create ghcr.io/aston668334/hermes:v1.1.2-windows x
docker cp "${id}:/HermesBundled-2026.8665.2170.0-win.msixbundle" .
docker rm $id
Get-FileHash HermesBundled-2026.8665.2170.0-win.msixbundle   # compare with v1.1.2/SHA256SUMS
```

Double-click the `.msixbundle` file to install it with App Installer. It holds the x64 and the ARM64 version.
It needs Windows 11 22H2 or later (upstream requirement).

The macOS and Linux files are also on the Releases page.
The Windows file is larger than the 2 GB limit for release files, so it is only in the image.

## CLI: run Hermes Agent

`v1.0.2-cli` is a byte-identical copy of the official image
`nousresearch/hermes-agent:v1.0.2` (digest `sha256:08cb9e4a747055943ab6e7d9c3940c1a622cd032e7bf2f0c63cf9afcb080158a`).

```sh
docker pull ghcr.io/aston668334/hermes:v1.0.2-cli
docker run --rm ghcr.io/aston668334/hermes:v1.0.2-cli hermes --version
docker run -it --rm -v ~/.hermes:/opt/data ghcr.io/aston668334/hermes:v1.0.2-cli hermes
```

The `-v ~/.hermes:/opt/data` option keeps your settings and data on your computer.

## Hashes

The upstream server publishes no hash list.
`v1.0.2/SHA256SUMS` and `v1.1.2/SHA256SUMS` (Windows and macOS) hold hashes of files downloaded from the official server.
The build workflow downloads each file again and checks it against this list.
The **Verify images** workflow pulls each image without login and checks it again.

## New version

1. Add `vX.Y.Z/SHA256SUMS` with the new hashes.
2. Run **Build images** with the new version, asset folder, Windows version and CLI digest. Use `only` to build one image.
3. Run **Verify images** with the new version and the same `only` value.

The current Windows file name is in https://hermes-assets.nousresearch.com/releases/win32/stable/stable.appinstaller

Official download page: https://hermesagent.com/
