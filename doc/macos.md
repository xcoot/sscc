# sscc on macOS

_`sscc` is a fork of [scrcpy](https://github.com/Genymobile/scrcpy)._

## Install

### From the release archive

Download a static build of the [latest release]:

 - [`sscc-macos-aarch64-v5.0.1.tar.gz`][direct-macos-aarch64] (aarch64)  
   <sub>SHA-256: `33611e51977a8289e2e124b220f727895181ef2eb9060e0987a4dc2db9cf0d6b`</sub>
 - [`sscc-macos-x86_64-v5.0.1.tar.gz`][direct-macos-x86_64] (x86_64)  
   <sub>SHA-256: `31a5467a9e907f162b093267cbbab1276b15c6e709c2ea8159566a8d165beb50`</sub>

[latest release]: https://github.com/xcoot/sscc/releases/latest
[direct-macos-aarch64]: https://github.com/xcoot/sscc/releases/download/v5.0.1/sscc-macos-aarch64-v5.0.1.tar.gz
[direct-macos-x86_64]: https://github.com/xcoot/sscc/releases/download/v5.0.1/sscc-macos-x86_64-v5.0.1.tar.gz

and extract it.

You need `adb`, accessible from your `PATH`. If you don't have it yet, you can
install it via [Homebrew]:

[Homebrew]: https://brew.sh/

```bash
brew install --cask android-platform-tools
```

> [!NOTE]
> Homebrew (`brew install scrcpy`) and MacPorts (`sudo port install scrcpy`)
> distribute upstream `scrcpy`, not `sscc`. To install `sscc`, download a
> release archive above or [build from source](build.md).


## Run

_Make sure that your device meets the [prerequisites](/README.md#prerequisites)._

Once installed, run from a terminal:

```bash
sscc
```

or with arguments (here to disable audio and record to `file.mkv`):

```bash
sscc --no-audio --record=file.mkv
```

Documentation for command line arguments is available:
 - `man sscc`
 - `sscc --help`
 - on [GitHub](/README.md)
