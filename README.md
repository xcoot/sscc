<div align="center">
  <img src="app/data/sscc.svg" width="112" height="112" alt="sscc logo" />
  <h1>sscc</h1>
  <p><strong>Fast, lightweight Android screen mirroring &amp; control over USB and TCP/IP — no root required.</strong></p>
  <p>
    <em>
      Independent fork of <a href="https://github.com/Genymobile/scrcpy"><strong>scrcpy</strong></a>
      (originally created by <a href="https://www.genymobile.com">Genymobile</a> &amp; <a href="https://github.com/rom1v">Romain Vimont</a>).
    </em>
  </p>

  <p>
    <a href="https://github.com/xcoot/sscc"><img src="https://img.shields.io/badge/version-v5.0.1-38BDF8?style=flat-square" alt="Version v5.0.1" /></a>
    <a href="https://github.com/Genymobile/scrcpy"><img src="https://img.shields.io/badge/fork%20of-scrcpy-6366F1?style=flat-square" alt="Fork of scrcpy" /></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-10B981?style=flat-square" alt="Apache-2.0 License" /></a>
  </p>

  <p>
    <a href="doc/linux.md"><img src="https://img.shields.io/badge/Linux-download-E95420?style=for-the-badge&amp;logo=linux&amp;logoColor=white" alt="Download for Linux" /></a>&nbsp;
    <a href="doc/windows.md"><img src="https://img.shields.io/badge/Windows-download-0078D6?style=for-the-badge&amp;logo=windows&amp;logoColor=white" alt="Download for Windows" /></a>&nbsp;
    <a href="doc/macos.md"><img src="https://img.shields.io/badge/macOS-download-111827?style=for-the-badge&amp;logo=apple&amp;logoColor=white" alt="Download for macOS" /></a>
  </p>

  <br />
  <img src="assets/sscc-preview.jpg" alt="sscc desktop mirroring preview" width="780" />
</div>

---

`sscc` mirrors Android devices (video and audio) connected via USB or [TCP/IP](doc/connection.md#tcpip-wireless) and lets you control them from Linux, Windows, or macOS using your keyboard, mouse, or gamepad — with nothing left installed on the Android device.

## Why sscc?

| Highlight | Details |
| :--- | :--- |
| **Lightness** | Native C/SDL desktop client displaying only the device screen |
| **Performance** | Smooth `30~120fps`, depending on the device |
| **Quality** | Crisp `1920×1080` or higher resolution |
| **Low latency** | [`35~70ms`](https://github.com/Genymobile/scrcpy/pull/646) end-to-end |
| **Fast startup** | ~1 second to display the first frame |
| **Non-intrusive** | Nothing remains installed on your Android device |
| **Zero bloat** | No account, no ads, no internet connection required |
| **Open source** | Free software under the [Apache 2.0 License](LICENSE) |

---

## Features

- **Video & Display**
  - [Configurable video quality, bitrate, and codecs (H.264 / H.265 / AV1)](doc/video.md)
  - [Virtual display creation & launching apps directly (`--new-display`)](doc/virtual-display.md)
  - [Mirroring with the Android device screen turned off (`-S`)](doc/device.md#turn-screen-off)
  - [Camera mirroring (Android 12+)](doc/camera.md) and [Video4Linux webcam output on Linux (V4L2)](doc/v4l2.md)
  - [Custom window behavior, fullscreen, borders, and always-on-top](doc/window.md)

- **Audio & Recording**
  - [Live audio forwarding (Android 11+)](doc/audio.md)
  - [High-quality audio and video recording (`--record`)](doc/recording.md)

- **Control & Input**
  - [Bidirectional clipboard copy-paste and drag-and-drop APK/file install](doc/control.md#copy-paste)
  - [Physical keyboard simulation (HID / UHID)](doc/keyboard.md#physical-keyboard-simulation) and [physical mouse simulation](doc/mouse.md#physical-mouse-simulation)
  - [Gamepad support (USB / Bluetooth controller forwarding)](doc/gamepad.md)

- **Connectivity & Modes**
  - [USB & TCP/IP wireless connections](doc/connection.md#tcpip-wireless)
  - [Custom SSH / ADB tunnels](doc/tunnels.md)
  - [OTG mode (`--otg`) — keyboard & mouse control without USB debugging](doc/otg.md)

---

## Prerequisites & Installation

### Device Requirements

- Android **API 21 (Android 5.0)** or higher.
- [Audio forwarding](doc/audio.md) requires **API 30 (Android 11)** or higher.
- Enable [USB debugging](https://developer.android.com/studio/debug/dev-options#enable) on your Android device (not required for [OTG mode](doc/otg.md)).

> [!TIP]
> **Xiaomi / MIUI / HyperOS devices:** If input control fails with `Injecting input events requires the caller ... to have the INJECT_EVENTS permission`, also enable **USB debugging (Security Settings)** in Developer Options and reboot the device. See [upstream issue #70](https://github.com/Genymobile/scrcpy/issues/70#issuecomment-373286323) for details.

### Get sscc

- **[Linux](doc/linux.md)** — build or run on Linux distributions
- **[Windows](doc/windows.md)** — download & setup (also read [how to run](doc/windows.md#run))
- **[macOS](doc/macos.md)** — installation and usage on macOS

---

## Quick Examples

```bash
# Capture screen in H.265, limit size to 1920px @ 60fps, disable audio, simulate physical keyboard
sscc --video-codec=h265 --max-size=1920 --max-fps=60 --no-audio --keyboard=uhid
sscc --video-codec=h265 -m1920 --max-fps=60 --no-audio -K  # short flags

# Launch VLC inside an isolated 1920x1080 virtual display
sscc --new-display=1920x1080 --start-app=org.videolan.vlc

# Launch VLC in a flexible virtual display with H.265 at 16 Mbps while keeping the display active
sscc --new-display -x --keep-active --start-app=org.videolan.vlc --video-codec=h265 -b16M

# Record the device camera (with microphone audio) in H.265 at 1920x1080
sscc --video-source=camera --video-codec=h265 --camera-size=1920x1080 --record=file.mp4

# Expose the front camera as a Linux V4L2 webcam without opening a playback window
sscc --video-source=camera --camera-size=1920x1080 --camera-facing=front --v4l2-sink=/dev/video2 --no-playback

# Control the device in OTG mode using physical HID keyboard & mouse (no ADB required)
sscc --otg

# Forward plugged-in gamepads to the Android device
sscc --gamepad=uhid
sscc -G  # short version
```

### Essential Shortcuts

| Action | Shortcut / Command | Notes |
| :--- | :--- | :--- |
| Toggle fullscreen | <kbd>Alt</kbd> + <kbd>f</kbd> | Full list in [Shortcuts](doc/shortcuts.md) |
| Android `BACK` | _Right-click_ | Details in [Mouse bindings](doc/mouse.md#mouse-bindings) |
| Android `HOME` | _Middle-click_ | Details in [Mouse bindings](doc/mouse.md#mouse-bindings) |
| Improve FPS / lower resolution | `sscc -m1024` | Details in [Video size](doc/video.md#size) |

---

## Documentation & Resources

| User Guides | Advanced & Input | Developer & Build |
| :--- | :--- | :--- |
| [Connection](doc/connection.md) | [Keyboard](doc/keyboard.md) | [FAQ](FAQ.md) |
| [Video](doc/video.md) | [Mouse](doc/mouse.md) | [Build instructions](doc/build.md) |
| [Audio](doc/audio.md) | [Gamepad](doc/gamepad.md) | [Developers](doc/develop.md) |
| [Control](doc/control.md) | [Virtual display](doc/virtual-display.md) | [Verify release checksums](doc/verify-release.md) |
| [Device](doc/device.md) | [Camera](doc/camera.md) | [Upstream scrcpy wiki][wiki] *(upstream reference)* |
| [Window](doc/window.md) | [Video4Linux](doc/v4l2.md) | |
| [Recording](doc/recording.md) | [Tunnels](doc/tunnels.md) | |
| [Shortcuts](doc/shortcuts.md) | [OTG](doc/otg.md) | |

[wiki]: https://github.com/Genymobile/scrcpy/wiki

---

## Upstream & Credits

`sscc` is an independent fork of [**scrcpy**](https://github.com/Genymobile/scrcpy), originally created by [Genymobile](https://www.genymobile.com) and maintained by Romain Vimont ([@rom1v](https://github.com/rom1v)).

### Upstream Articles (`scrcpy`)

- [Introducing scrcpy](https://blog.rom1v.com/2018/03/introducing-scrcpy/)
- [Scrcpy now works wirelessly](https://www.genymotion.com/blog/open-source-project-scrcpy-now-works-wirelessly/)
- [Scrcpy 2.0, with audio](https://blog.rom1v.com/2023/03/scrcpy-2-0-with-audio/)

If you appreciate the original upstream project, you can also support [@rom1v](https://github.com/rom1v)'s open-source work:
- [GitHub Sponsors](https://github.com/sponsors/rom1v) · [Liberapay](https://liberapay.com/rom1v/) · [PayPal](https://paypal.me/rom2v)

---

## Contact

You can open an [issue](https://github.com/xcoot/sscc/issues) on this repository for bug reports, feature requests, or general questions about `sscc`.

For bug reports, please read the [FAQ](FAQ.md) first — you may find a solution immediately.

---

## License

    Copyright (C) 2018 Genymobile
    Copyright (C) 2018-2026 Romain Vimont

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
