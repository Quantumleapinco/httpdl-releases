# httpdl

A download manager for Windows 10/11. Downloads are on the [Releases](../../releases/latest) page.

- **Install:** paste this line into PowerShell, then answer Yes in the setup window:

  ```powershell
  irm https://raw.githubusercontent.com/Quantumleapinco/httpdl-releases/main/install.ps1 | iex
  ```

  Or download and run `httpdl-setup.exe`. Both install for the current user, no administrator rights needed.
- **Portable:** unzip `httpdl-portable.zip` anywhere and run `httpdl.exe`.

Updates are signed and are installed automatically. You can turn this off in Settings, under Advanced.

The programs are not code-signed, so Windows SmartScreen may warn on first start.

## Included third-party programs

- [yt-dlp](https://github.com/yt-dlp/yt-dlp), released under the Unlicense.
- [FFmpeg](https://ffmpeg.org/), licensed under the [GNU GPL](https://www.gnu.org/licenses/gpl-3.0.html). Source code: https://ffmpeg.org/download.html
