# sscc on Linux

_`sscc` is a fork of [scrcpy](https://github.com/Genymobile/scrcpy)._

## Install

### From the release archive

Download a static build of the [latest release]:

 - [`sscc-linux-x86_64-v5.0.1.tar.gz`][direct-linux-x86_64] (x86_64)  
   <sub>SHA-256: `9f969d30cc574816077edecda65719c1c70b0aee1df1ba5fa00779ac07b8fd6e`</sub>

[latest release]: https://github.com/xcoot/sscc/releases/latest
[direct-linux-x86_64]: https://github.com/xcoot/sscc/releases/download/v5.0.1/sscc-linux-x86_64-v5.0.1.tar.gz

and extract it.

> [!NOTE]
> Linux distribution package managers (`apt`, `pacman`, `dnf`, `emerge`, `snap`)
> package upstream `scrcpy`, not `sscc`. To install `sscc`, download a release
> archive above or build from source below.


### From an install script

To install the latest release from `master`, follow this simplified process.

First, you need to install the required packages:

```bash
# for Debian/Ubuntu
sudo apt install ffmpeg libsdl3-0 libusb-1.0-0 adb wget va-driver-all \
                 gcc git pkg-config meson ninja-build libsdl3-dev \
                 libavcodec-dev libavdevice-dev libavformat-dev libavutil-dev \
                 libswresample-dev libusb-1.0-0-dev libv4l-dev libdrm-dev
```

Then clone the repo and execute the installation script
([source](/install_release.sh)):

```bash
git clone https://github.com/xcoot/sscc
cd sscc
./install_release.sh
```

When a new release is out, update the repo and reinstall:

```bash
git pull
./install_release.sh
```

To uninstall:

```bash
sudo ninja -Cbuild-auto uninstall
```

_Note that this simplified process only works for released versions (it
downloads a prebuilt server binary), so for example you can't use it for testing
the development branch (`dev`)._

_See [build.md](build.md) to build and install the app manually._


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
