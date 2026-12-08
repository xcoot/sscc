# sscc on Windows

_`sscc` is a fork of [scrcpy](https://github.com/Genymobile/scrcpy)._

## Install

### From the release archive

Download the [latest release]:

 - [`sscc-win64-v5.0.1.zip`][direct-win64] (64-bit)  
   <sub>SHA-256: `b12a2c4ee8be317422451fc7dcf8ee20a71b5ea7ef9ad73ddd825a25316227a5`</sub>
 - [`sscc-win32-v5.0.1.zip`][direct-win32] (32-bit)  
   <sub>SHA-256: `0cb65ebf1bce892fa4d1502d699af0c7a1a7f24d7febcb9ef72894e3f23fc2ad`</sub>
 - [`sscc-winarm64-v5.0.1.zip`][direct-winarm64] (ARM 64-bit)  
   <sub>SHA-256: `16c3fc2068df64946f670e3504b4752073ebae47a416a45b46e79a5ab19c689b`</sub>

[latest release]: https://github.com/xcoot/sscc/releases/latest
[direct-win64]: https://github.com/xcoot/sscc/releases/download/v5.0.1/sscc-win64-v5.0.1.zip
[direct-win32]: https://github.com/xcoot/sscc/releases/download/v5.0.1/sscc-win32-v5.0.1.zip
[direct-winarm64]: https://github.com/xcoot/sscc/releases/download/v5.0.1/sscc-winarm64-v5.0.1.zip

and extract it.

> [!NOTE]
> Windows package managers (`winget`, `choco`, `scoop`) distribute upstream
> `scrcpy`, not `sscc`. To install `sscc`, download a release archive above or
> [build from source](build.md).


## Run

_Make sure that your device meets the [prerequisites](/README.md#prerequisites)._

`sscc` is a command line application: it is mainly intended to be executed from
a terminal with command line arguments.

To open a terminal at the expected location, double-click on
`open_a_terminal_here.bat` in your `sscc` directory, then type your command. For
example, without arguments:

```bash
sscc
```

or with arguments (here to disable audio and record to `file.mkv`):

```bash
sscc --no-audio --record=file.mkv
```

Documentation for command line arguments is available:
 - `sscc --help`
 - on [GitHub](/README.md)

If you plan to always use the same arguments, create a file `mysscc.bat`
(enable [show file extensions] to avoid confusion) containing your command. For
example:

```bash
sscc --prefer-text --turn-screen-off --stay-awake
```

Add `--pause-on-exit=if-error` if you want the console to remain open when
`sscc` fails:

```bash
sscc --prefer-text --turn-screen-off --stay-awake --pause-on-exit=if-error
```

[show file extensions]: https://www.howtogeek.com/205086/beginner-how-to-make-windows-show-file-extensions/

Then just double-click on that file to run it.

To start `sscc` without opening a terminal, double-click `sscc-noconsole.vbs`
(note that errors won't be shown). To pass arguments, edit (a copy of)
`sscc-noconsole.vbs` and add the desired arguments.
