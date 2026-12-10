<div align="center">

<img src="docs/assets/banner.svg" alt="LightFrame（清览）— Light 系列 Windows 11 轻盈高速本地图片查看器" width="100%"/>

<br/><br/>

[![Version](https://img.shields.io/badge/版本-v0.8.0_Light_系列-007AFF?style=flat-square)](https://github.com/MaxFantastic/LightFrame/releases/tag/v0.8.0)
[![Suite](https://img.shields.io/badge/Light_Suite-浏览器_·_看图_·_播放器-38BDF8?style=flat-square)](https://github.com/MaxFantastic)
[![Platform](https://img.shields.io/badge/平台-Windows_11_x64-1D1D1F?style=flat-square&logo=windows11&logoColor=white)](https://github.com/MaxFantastic/LightFrame/releases/tag/v0.8.0)
[![Runtime](https://img.shields.io/badge/技术栈-.NET_10_WPF-512BD4?style=flat-square&logo=dotnet&logoColor=white)](Qinglan.csproj)
[![Installer](https://img.shields.io/badge/安装包-Inno_Setup_6-3B82F6?style=flat-square)](installer/LightFrame.iss)

<p>
  <strong>LightFrame（清览）— 留一点时间，看照片。</strong><br/>
  正式并入 <strong>Light 系列</strong>（<a href="https://github.com/MaxFantastic/LightWindow">LightWindow</a> · <a href="https://github.com/MaxFantastic/LightFrame">LightFrame</a> · <a href="https://github.com/MaxFantastic/LightPlayer">LightPlayer</a>）。将轻盈的瀑布流相册、38 ms 极速 4K 解码、跟随系统主题与克制的内存控制融为一体，支持 23 种格式关联、GIF/WebP 动图、ZIP/CBZ 图包与 EXIF 信息查看。
</p>

<p>
  <a href="https://github.com/MaxFantastic/LightFrame/releases/download/v0.8.0/LightFrame-0.8.0-win-x64-Setup.exe"><strong>下载安装程序 (Setup.exe)</strong></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/MaxFantastic/LightFrame/releases/download/v0.8.0/LightFrame-0.8.0-win-x64.zip"><strong>下载免安装便携版 (ZIP)</strong></a>
  &nbsp;·&nbsp;
  <a href="CHANGELOG.md">更新日志</a>
  &nbsp;·&nbsp;
  <a href="docs/usage.md">使用说明</a>
  &nbsp;·&nbsp;
  <a href="源码说明.md">源码说明</a>
</p>

<p>
  <a href="#light-系列吉祥物与家族矩阵">Light 系列</a> ·
  <a href="#界面预览">界面预览</a> ·
  <a href="#核心功能">核心功能</a> ·
  <a href="#性能表现">性能表现</a> ·
  <a href="#版本更新">版本更新</a> ·
  <a href="#下载与运行">下载与运行</a> ·
  <a href="#常用快捷键">快捷键</a>
</p>

</div>

---

## Light 系列吉祥物与家族矩阵

`LightFrame（清览）` 自 `v0.8.0` 起全面对齐 Light 系列设计语言：**浣熊家族吉祥物**（叠放照片 + 浣熊拓印）、**共享交互肌肉记忆**（`F11` 全屏自动隐藏工具栏、`Esc` 逐层退回、跟随 Windows 系统深浅主题）与 **统一 Inno Setup 6 安装规范**。

<div align="center">

| 浏览器 · [LightWindow](https://github.com/MaxFantastic/LightWindow) | 看图器 · **LightFrame（清览）** | 音视频 · [LightPlayer](https://github.com/MaxFantastic/LightPlayer) |
| :---: | :---: | :---: |
| 浣熊 + 地球 | <img src="docs/assets/icon.png" alt="LightFrame 浣熊拓印照片徽标" width="88" /> | 戴耳机的浣熊 |
| Rust · WebView2 · Svelte | **.NET 10 · WPF · Magick.NET** | Electron · React · Liquid Glass |

</div>

---

## 界面预览

> 图库界面支持 **跟随系统 / 深色 / 浅色** 三态外观，并随主题实时同步切换 Windows 11 原生深色标题栏。

<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/gallery-dark.png">
    <source media="(prefers-color-scheme: light)" srcset="docs/assets/gallery-light.png">
    <img src="docs/assets/gallery-light.png" alt="LightFrame 瀑布流图库界面" width="96%"/>
  </picture>
</div>

<br/>

<table>
  <tr>
    <td width="50%" align="center">
      <img src="docs/assets/gallery-dark.png" alt="深色外观瀑布流图库" width="100%"/>
      <br/><sub><b>深色外观 · 原比例瀑布流</b>（同步 Win11 深色标题栏与收藏角标）</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/assets/preview-filmstrip.png" alt="大图预览、底部缩略图条与信息侧栏" width="100%"/>
      <br/><sub><b>沉浸大图 · 底部缩略图条与信息侧栏</b>（支持窗口置顶、旋转与画布切换）</sub>
    </td>
  </tr>
</table>

---

## 核心功能

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>图库浏览与批量整理</h3>
      <ul>
        <li><strong>双布局图片墙</strong>：原比例瀑布流与方格布局自由切换，<code>Ctrl + 滚轮</code> 实时调节卡片密度，瀑布流支持按真实视觉列上下跳转。</li>
        <li><strong>多选与批量操作</strong>：支持 <code>Ctrl + 点击</code>、<code>Shift + 点击</code> 与 <code>Ctrl + A</code> 全选，底部悬浮条一键批量收藏、复制、移动或移至回收站。</li>
        <li><strong>高效检索与排序</strong>：支持文件名/相对子目录即时搜索、按格式分组筛选、自然数字排序（1、2、10）与修改日期/大小升降序。</li>
        <li><strong>目录自动监听与收藏</strong>：接入 650 ms 防抖的 <code>FileSystemWatcher</code> 自动同步外部增删改；支持子文件夹递归扫描与路径收藏。</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>极速大图与沉浸交互</h3>
      <ul>
        <li><strong>单图秒开 + 后台补扫</strong>：双击或拖入单张图片立即解码呈像，同目录其余图片在后台异步补全，零等待看首图。</li>
        <li><strong>无感切图预热</strong>：切图后 30 ms 即按窗口精确清晰度预热相邻 3 张图，命中内存缓存时单帧直出、零闪烁。</li>
        <li><strong>全屏与置顶专注</strong>：<code>F11</code> 全屏下 2.2 秒自动隐去顶栏与底栏；<code>Esc</code> 支持全屏 → 信息栏 → 图库 → 筛选 → 多选逐层退回；<code>T</code> / <code>Ctrl + T</code> 一键窗口置顶。</li>
        <li><strong>细节定制</strong>：支持 <code>R</code> / <code>Shift + R</code> 顺逆时针旋转、鼠标侧键切图、滚轮切图/缩放切换、<code>G</code> 底部缩略图条，以及放大 <code>&gt;= 300%</code> 自动锐利像素采样。</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>格式覆盖、长图、图包与动图</h3>
      <ul>
        <li><strong>23 种图片格式入口</strong>：JPG/JPEG/JFIF、PNG、GIF、WebP、BMP、TIF/TIFF、ICO、HEIC/HEIF、AVIF、JXL、SVG、PSD 及 7 种相机 RAW。</li>
        <li><strong>超长图清晰度突破</strong>：长宽比 &gt;= 2.5 的长截图或条漫按 <strong>12 MP 总像素预算</strong>自适应放开至最高 <strong>16384 px</strong>，不糊字。</li>
        <li><strong>ZIP / CBZ 图包直看</strong>：直接拖入或打开压缩包，按自然顺序解包至隔离会话缓存浏览，退出自动清理。</li>
        <li><strong>GIF / WebP 动图控制</strong>：支持播放/暂停（<code>空格</code>）、<code>[</code> / <code>]</code> 逐帧步进、进度条定位、0.5×–2× 倍速与最小化自动暂停。</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>实用工具与 Win11 原生体验</h3>
      <ul>
        <li><strong>跟随系统主题 + EXIF 查看</strong>：支持「跟随系统 / 深色 / 浅色」实时外观同步；<code>I</code> / <code>Alt + Enter</code> 查看相机、镜头、曝光参数、ICC 与 GPS；Magick 通道支持内嵌 ICC 转 sRGB。</li>
        <li><strong>剪贴板与格式转换</strong>：<code>Ctrl + Alt + C</code> 复制图像画面（含透明通道与旋转）；<code>Ctrl + V</code> 直接粘贴看图（<code>Ctrl + S</code> 存 PNG）；<code>Ctrl + Shift + S</code> 另存为 PNG/JPG/WebP/BMP。</li>
        <li><strong>透明图智能棋盘格</strong>：自动检测透明通道并铺设中性灰棋盘格，支持按 <code>B</code> 在自动 / 棋盘格 / 浅色 / 深色画布间切换。</li>
        <li><strong>系统级融合</strong>：基于 NamedPipe 的单窗口复用、跨屏安全窗口位置记忆、大图原位删图/重命名，以及可回滚的 <code>HKCU\Software\LightFrame</code> 格式关联。</li>
      </ul>
    </td>
  </tr>
</table>

---

## 性能表现

基于 `0.7.0` 同内核自包含发布版（Windows 11 / Intel Core i9-13980HX / 隔离缓存实测）：

| 测试场景 | 实测指标 | 说明 |
| --- | --- | --- |
| **4K JPG 大图冷解码**（`3840×2160`） | **38.0 ms**（中位数） | 相比早先子进程链路（`293.2 ms`）提速 **7.7×**；内存命中 **0.052 ms** |
| **4,800 万像素 JPG 首张冷解码** | **60.4 ms** | 相比优化前（`313.0 ms`）提速 **5.2×** |
| **16 张 4K 混合缩略图批量准备** | 第 8 张 **155.0 ms** / 全部 **595.4 ms** | 多路原生 WIC + 2 路 Magick 并发；命中磁盘缓存仅 **12.4 ms** |
| **50,000 张图库引擎压力** | 自然排序 **123.8 ms** / 瀑布流排版 **6.41 ms** | 视口二分查找 **0.045 ms**；仅渲染视口附近可见卡片 |
| **6 张 2,400 万–6,400 万像素超大图压测** | 峰值私有 **283.6 MiB** → 空闲 **132.0 MiB** | 独立工作进程空闲 1.2 秒后自动退出，空闲子进程数归 **0** |

---

## 版本更新

### `v0.8.0`（2026-12-11）· 并入 Light 系列 & 统一体验规范

- **全新定名与浣熊拓印图标**：正式由 `Qinglan（清览）` 定名为 **LightFrame（清览）**，主程序更新为 `LightFrame.exe`，启用叠放照片 + 浣熊拓印吉祥物徽标。
- **共享肌肉记忆**：新增 **跟随 Windows 系统深浅主题**（实时监听系统外观切换）与 **`Esc` 五级逐层退回**。
- **统一安装与数据规范**：安装位置统一至 `%LOCALAPPDATA%\Programs\LightFrame`、数据目录迁移至 `%LOCALAPPDATA%\LightFrame`（自动无损导入旧版 `QinglanPrototype` 设置与收藏），沿用原 `AppId` 支持旧版清览平滑覆盖升级。

<details>
<summary>查看历史版本摘要（v0.7.0 / v0.6.0 / v0.5.1）或前往 <a href="CHANGELOG.md">CHANGELOG.md</a></summary>

- **v0.7.0 (2026-12-05)**：常规原生图改用进程内异步 WIC 解码并提速至 38 ms 级；NamedPipe 单窗口复用；650 ms 目录自动监听；超长图按 12 MP 放开至 16384 px；ICC 转 sRGB；放大 ≥300% 锐利采样；图库多选批量整理；`.zip`/`.cbz` 图包直看；窗口置顶、虚拟化底部缩略图条、格式转换另存与 Inno Setup 安装程序。
- **v0.6.0 (2026-12-05)**：单图启动秒进大图 + 后台补扫目录；全屏 2.2 秒自动隐藏工具栏；Win11 深色标题栏与多屏安全窗口记忆；大图原位删图/移图/重命名；透明图自动棋盘格与画布切换；顺/逆时针旋转；EXIF 拍摄信息侧栏；`Ctrl+Alt+C` 复制图像画面与 `Ctrl+V` 粘贴看图。
- **v0.5.1 (2026-12-02)**：首次发布至 GitHub；新增当前用户 23 种图片格式关联入口与 `--open` 参数支持。

</details>

---

## 下载与运行

前往 [v0.8.0 Release](https://github.com/MaxFantastic/LightFrame/releases/tag/v0.8.0) 获取最新版，安装包与便携包均已内置 .NET 运行时、图像库、第三方许可与示例图片：

| 分发形式 | 文件名 | 适用场景 |
| --- | --- | --- |
| **安装程序（推荐）** | [`LightFrame-0.8.0-win-x64-Setup.exe`](https://github.com/MaxFantastic/LightFrame/releases/download/v0.8.0/LightFrame-0.8.0-win-x64-Setup.exe) | 基于 Inno Setup 6，默认安装至 `%LOCALAPPDATA%\Programs\LightFrame`，支持旧版清览直接覆盖升级与标准卸载 |
| **免安装便携版** | [`LightFrame-0.8.0-win-x64.zip`](https://github.com/MaxFantastic/LightFrame/releases/download/v0.8.0/LightFrame-0.8.0-win-x64.zip) | 解压到固定文件夹后直接双击 `LightFrame.exe` 运行，无需安装 |

- **设为默认看图器**：在左侧边栏打开**“图片格式关联”**，勾选所需扩展名后点击**“保存并设置默认…”**，在弹出的 Windows 设置页面选择 **LightFrame** 即可；程序位置变动后重新保存即可更新路径。
- **本地数据位置**：设置、收藏与缩略图缓存保存在 `%LOCALAPPDATA%\LightFrame`（旧版 `%LOCALAPPDATA%\QinglanPrototype` 中的 `settings.json` 与 `favorites.json` 会在首次启动时自动保留迁入）。

---

## 常用快捷键

<details>
<summary>展开查看完整快捷键速查表（图库 / 大图 / 动图 / 剪贴板与导出）</summary>

| 场景 | 操作 | 快捷键 |
| --- | --- | --- |
| **图库** | 打开文件夹 / 搜索名称或子目录 / 刷新 | `Ctrl + O` / `Ctrl + F` / `F5` |
| **图库** | 全选 / 加选 / 连续多选 / 取消多选或筛选 | `Ctrl + A` / `Ctrl + 点击` / `Shift + 点击` / `Esc` |
| **图库** | 调整缩略图大小 / 打开大图 / 右键菜单 | `Ctrl + 滚轮` / `双击` · `Enter` · `空格` / `Shift + F10` |
| **大图** | 上一张、下一张 / 首张、尾张 / 逐层退回 | `←` · `→` · `鼠标侧键` / `Home` · `End` / `Esc` |
| **大图** | 适应窗口 / 100% 查看 / 缩放 | `0` / `1` / `+` · `-` · `滚轮` |
| **大图** | 顺时针 / 逆时针旋转 / 切换画布背景 | `R` / `Shift + R` / `B` |
| **大图** | 底部缩略图条 / 窗口置顶 / 全屏 | `G` / `T` · `Ctrl + T` / `F11` |
| **大图** | 图片信息侧栏（含 EXIF） | `I` · `Alt + Enter` |
| **动图** | 播放、暂停 / 上一帧、下一帧 | `空格` / `[` · `]` |
| **文件与剪贴板** | 收藏 / 重命名 / 移到回收站 | `F` / `F2` / `Delete` |
| **文件与剪贴板** | 复制文件 / 复制路径 / 复制图像画面 | `Ctrl + C` / `Ctrl + Shift + C` / `Ctrl + Alt + C` |
| **文件与剪贴板** | 粘贴查看图片 / 保存剪贴板图 / 格式转换另存 | `Ctrl + V` / `Ctrl + S` / `Ctrl + Shift + S` |

</details>

---

## 格式范围与当前限制

- **支持格式**：JPG / JPEG / JFIF、PNG、GIF、WebP、BMP、TIF / TIFF、ICO、HEIC / HEIF、AVIF、JXL、SVG、PSD，以及 DNG、CR2、CR3、NEF、ARW、ORF、RW2；支持直接打开 `.zip` / `.cbz` 图包与内存剪贴板图像。
- **已知边界**：RAW 仍需更多真实相机样本验证；TIFF / ICO 等多页文件显示第一页，PSD 显示合成预览；静态常规预览最长边 4096（超长图按 12 MP 预算放开至 16384），动图最长边 2048 且上限 600 帧 / 48 MiB 帧缓存；当前不提供 APNG 动画、多页切页或局部像素修图（裁剪/调色）。

---

## 从源码构建

需要 Windows 11 与 **.NET 10 SDK**，项目固定使用 `Magick.NET-Q8-x64 14.16.0`；如需生成安装包，另需 **Inno Setup 6**。

```powershell
git clone https://github.com/MaxFantastic/LightFrame.git
cd LightFrame
dotnet restore Qinglan.csproj
dotnet publish Qinglan.csproj -c Release -r win-x64 --self-contained true --disable-build-servers -o artifacts/publish
```

一键打包发布自包含单文件、示例图、Inno Setup 安装程序与便携 ZIP（输出至 `artifacts/release/`）：

```powershell
powershell -ExecutionPolicy Bypass -File installer\build-installer.ps1
```

---

## 测试与许可

程序内置缩略图、静态大图、动图、文件管理与图包、布局测量、界面交互、格式关联与编解码 8 组自动化验证入口（运行方式与样本要求见 [docs/testing.md](docs/testing.md)）。

本项目源代码尚未指定开源许可证；第三方组件许可声明保留在 [third-party-licenses](third-party-licenses)。
