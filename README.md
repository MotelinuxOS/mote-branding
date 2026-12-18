# Mote Linux · 品牌资源 0.1.0-2

透明六边形镂空 M，薄荷青 #70D6BC。主标、白色、symbolic 三版 SVG 放在 branding/icons/。不需要守护进程。

## 免构建使用

便携包解压后进入 mote-branding-0.1.0-2，执行 `./mote-fetch small`。需要系统已安装 fastfetch；无需 sudo。也可直接取用 icons/ 和 crystal/ 下的 SVG。便携包不含系统身份文件，不写用户配置；后面的构建步骤只适用于源码仓库。

### Fastfetch 三平台

使用原版 [Fastfetch](https://github.com/fastfetch-cli/fastfetch/releases)，便携包不捆绑二进制。先用 `fastfetch --version` 确认已在 PATH。解压 ZIP 后在包含 mote-fetch 的目录运行：

|平台|运行|小尺寸 / 字符模式|
|---|---|---|
|Windows PowerShell| `.\mote-fetch.ps1` | `.\mote-fetch.ps1 small` 或 `.\mote-fetch.ps1 ascii` |
|macOS、Linux| `./mote-fetch` | `./mote-fetch small` 或 `./mote-fetch ascii` |
|Mote Live / 新装系统| `fastfetch` | `mote-fetch small` 或 `mote-fetch ascii` |

Windows 若脚本策略禁止运行，无需调整策略，直接执行：
`fastfetch --config ".\fastfetch\config.jsonc" --logo ".\fastfetch\logo.txt"`。终端缺字时将 logo.txt 换成 ascii.txt。Unix 解压工具若未保留执行权限可用 `sh ./mote-fetch`。其他系统仍显示真实 OS，不安装 os-release；删除解压目录即可移除。Mote 由镜像包清单和系统默认配置接入，不修改 shell 启动文件。已有用户配置优先；想强制显示图案用 mote-fetch。

## 直接预览

在仓库根目录执行，不改变系统身份或个人配置：

```sh
./branding/mote-fetch
./branding/mote-fetch small
./branding/mote-fetch ascii
```

## 构建和验证

以下从仓库根目录执行。源码检查需要 Bash、shasum、file、rsvg-convert、fastfetch。修改源文件后用 scripts/build-branding --checksums 生成新摘要，人工审核后替换 PKGBUILD 中的 sha256sums 并递增版本。构建脚本只复制声明的本地品牌资源到临时目录，不从网络下载品牌文件。

```sh
tests/branding
# 以下仅在一次性 Arch 环境，预装 base-devel、librsvg、hicolor-icon-theme、fastfetch。
# 普通用户构建；使用干净的 dist 目录。
scripts/build-branding
sudo pacman -U dist/mote-branding-*.pkg.tar.zst
tests/branding-arch
```

发布前另行签名和验证。安装已有同名配置发生冲突时先核对文件归属并人工合并，禁止强制覆盖。系统默认 /etc/fastfetch/config.jsonc 只设 Logo，用户配置优先；mote-fetch 显式选择 Mote 配置。不要替换 fastfetch 可执行文件、添加 alias 或在每次开终端时自动启动。

## 发行版接入合同

- ISO 构建阶段将本地签名包放入构建用仓库。Live 和目标系统都显式选择 mote-branding 与 fastfetch；不能只复制 Live 临时文件。无需托管 Arch 镜像。
- 桌面图标名 mote-logo、mote-logo-symbolic、mote-logo-white。安装器使用 /usr/share/icons/hicolor/scalable/apps/mote-logo.svg，深色背景可选白版。无 SVG 支持时用 hicolor 下 16、24、32、48、64、128、256、512 像素 PNG。安装器未接入前不宣称已展示。
- /usr/share/mote/os-release 是候选身份文件，不是生效位置。品牌包不接管 /usr/lib/os-release 或 /etc/os-release。未来镜像构建阶段分别核实 Live 和目标根中这两处的包归属与符号链接；只有 /etc/os-release 无包归属且无现有本地配置时，才由镜像层在该位置创建指向 /usr/share/mote/os-release 的相对链接 ../usr/share/mote/os-release。遇到冲突停止，不沿链接写入。移除品牌包前先恢复原链接状态。
- 上线验收：在 Live、安装后首次启动、完整升级后分别运行 tests/branding-arch，核对 /etc/os-release 中 ID=mote、ID_LIKE=arch、LOGO=mote-logo，检查 fastfetch 的 OS 行与实际桌面、安装器截图。普通 Arch 仅安装品牌包仍应报告 Arch。上游 Fastfetch 内置识别另行申请。

## 系统图标

[Crystal 1.0 设计规范](branding/crystal/DESIGN.md) · [图标定稿](branding/crystal/Crystal-Icons.png)

Arch 包提供 hicolor/scalable 下的图标，应用的 desktop 文件使用无扩展名的 Icon 值：

|目录|名称|
|---|---|
|apps|mote-files、mote-settings、mote-store、mote-terminal|
|actions|mote-search-symbolic|
|status|mote-battery-symbolic、mote-volume-symbolic、mote-wifi-symbolic|

不覆盖同类上游图标，也不绑定默认应用。光标和字体独立交付。源码仓库运行 `scripts/export-branding` 在 dist/ 生成 ZIP、tar.gz 和 SHA256（需 zip、tar）；摘要用于完整性检查，不代替发布签名。修改包时同步核对发行版仓库的同名 PKGBUILD、构建脚本、资源和测试。

新自研增量适用 branding/MOTE-LICENSE.txt；与 mote-design 既有 MIT 版本共用的 Crystal 素材保留 branding/MIT-legacy.txt。便携包将两份声明放在解压根目录，Arch 包安装至 /usr/share/licenses/mote-branding/。不改变已有授权。

## 在线体验 · v0.1.0-2

发布后从 GitHub Release 下载对应脚本，先查看脚本再运行。需要已安装 fastfetch；仅在临时目录解压，结束清理，不写 PATH、不提权。公开直链要求仓库公开；私有仓库请登录后下载 ZIP，使用上面的离线方式。

macOS / Linux（需要 curl、tar、shasum 或 sha256sum）：

```sh
curl -fL https://github.com/MotelinuxOS/mote-branding/releases/download/v0.1.0-2/mote-online.sh -o mote-online.sh
sh mote-online.sh small
```

Windows PowerShell：

```powershell
Invoke-WebRequest https://github.com/MotelinuxOS/mote-branding/releases/download/v0.1.0-2/mote-online.ps1 -OutFile mote-online.ps1
.\mote-online.ps1 small
```

参数可换为 logo、small 或 ascii。脚本锁定本次发布包的 SHA256，下载失败或摘要不符时停止。摘要不替代可信签名；不要运行不明来源的脚本。
