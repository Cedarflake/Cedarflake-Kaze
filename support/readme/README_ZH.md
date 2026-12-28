![Kaze](images/kaze.png)

<p align="center"><a href="../../README.md">English</a> · 简体中文 · <a href="README_JA.md">日本語</a></p>

<p align="center">
  <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-windows-x64-setup.exe">Windows 安装版（x64）</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-windows-x64-portable.zip">Windows 便携版（x64）</a><br>
  Android APK · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-android-arm64-v8a.apk">ARM64</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-android-armeabi-v7a.apk">ARMv7</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-android-x86_64.apk">x86_64</a><br>
  <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-macos-universal.zip">macOS 通用版（未公证）</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-linux-x64.tar.gz">Linux x64</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-ios-unsigned.ipa">iOS IPA（未签名）</a><br>
  CLI · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-cli-windows-x64.zip">Windows x64</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-cli-macos-universal.zip">macOS universal</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-cli-linux-x64.tar.gz">Linux x64</a>
</p>

用 Kaze 在手机和电脑之间互传文件。你可以把整个文件夹发到手机，也可以把相册里的照片直接存进电脑上的项目目录。只要两台设备在同一个局域网里，就能传输，无需账号或互联网连接。

![电脑端左侧列出已收藏的手机和附近设备，右侧显示拖放区和刚从手机收到的三个文件](images/zh-Hans/windows.png)

## 把手机照片直接存进电脑上的指定文件夹

在两台设备上打开 Kaze，连接同一个局域网。电脑可以接网线，手机连同一路由器的 Wi-Fi。

1. 在电脑的「设置 → 这台设备」里开启「在资源管理器右键菜单中显示 Kaze」。这一步只需做一次。
2. 在文件资源管理器里打开要存放照片的文件夹，右键单击空白处，选择「Kaze · 在此接收下一批文件」。
3. 在手机相册里选好照片，点「分享 → Kaze」，选中电脑并发送。如果电脑弹出接收请求，点「接受」。

这次指定的文件夹只用于下一批确认接收的文件，不会改变默认保存目录。中途收到消息或拒绝传输请求，都不会用掉这次选择。

## 从手机或平板发送

点「选择内容」，拍照、浏览文件、选择整个文件夹，或粘贴文字。想把同一份资料发给电脑和平板，就点选两台设备的头像，再点「发送给 2 台设备」。在首页点设备名称，可以查看详情，也可以设置仅本机可见的备注名。

在手机上，点顶部历史记录旁的手机图标，可以查看本机名称、IP 地址和端口。没有正在进行的传输或网页分享时，也可以在这里关闭或重新开启接收。手机图标带斜线时，本机暂时无法接收文件。

平板显示双栏时，点左侧设备行就能选中。在手机或平板上，也可以点「选择接收设备」，在底部托盘里选中一台或多台设备，确认发送。

<p align="center">
  <img src="images/zh-Hans/picker.png" width="32%" alt="在手机上选择文件、文件夹、照片或剪贴板内容">
  <img src="images/zh-Hans/send.png" width="32%" alt="已选中工作电脑和书房平板，准备向两台设备发送四个文件">
  <img src="images/zh-Hans/receive.png" width="32%" alt="接收前查看工作电脑发来的三个文件，勾选需要保存的文件">
</p>

## 从电脑发送

把文件或文件夹拖进 Kaze。再次拖入会替换当前待发送的内容。点「选择接收设备」，在弹窗里点选一台或多台设备的头像，确认发送。也可以在左栏选好设备，再点发送按钮直接开始传输。下一批会沿用上次的选择。

设备名称下方会显示 IP 地址，方便区分同名设备。点信息按钮可以查看详情、设置备注名。

剪贴板里的文件、图片、文字和链接可以直接按 **Ctrl + V** 粘贴。开启右键菜单后，也可以在文件资源管理器里右键单击选中的文件，选择「发送到 → Kaze」。

想在手机相册里看到收到的照片和视频，可以打开「设置 → 接收 → 保存到相册」。随文件夹一起发送的照片和视频会保留在原来的目录结构里。

## 重新连接收藏设备

点设备旁或详情里的星标就能收藏。收藏设备按收藏顺序排在列表顶部。找不到某台设备时，点它就能尝试重连。选择接收设备时，展开「未发现的收藏设备」，点头像可以单独重连，点右侧刷新按钮可以一起查找。

灰色的勾表示保留了选择。本次只发给已选中的在线设备。如果选中的设备都不在线，发送按钮会变灰。同一台设备重新连上后会恢复选中，等下次点发送才会收到内容。

## 在另一台设备上粘贴

在两台设备上分别打开对方的详情，开启「同步剪贴板」。复制后，在 Kaze 里选「剪贴板」，选好设备并发送，就能在对方设备上粘贴文字或支持的文件。只复制不会自动发送。

Kaze 会把临时文件保留 24 小时，仍在使用的文件会延后清理。粘贴到其他文件夹的副本会一直保留。

## 常见问题

- **找不到另一台设备？** 在接收端点顶栏的手机图标或接收状态，查看 IP 地址和端口。在电脑上点「通过 IP 地址连接」，在手机上点加号再选「通过 IP 地址连接」。填入地址和端口，点「连接」即可。想同时收藏，先点亮左下角的星标，再核对设备信息。
- **什么时候要输入 PIN？** 在接收设备上开启「设置 → 接收 → 需要 PIN 码」并设好 PIN。向这台设备发送时，发送端会提示输入。要给网页下载单独设一个 PIN，点「通过链接分享」右上角的齿轮。
- **文件存在哪儿？** 在电脑的「本次接收」里，点文件右侧的文件夹图标就能打开所在位置。开启「保存到历史记录」后，「历史」会保留最近 30 次传输记录，点开其中一次可以查看文件和传输结果。
- **文件日期会变吗？** 如果发送端能读取原修改时间，接收端也支持写回，Kaze 会保留这个时间。创建时间可能会变。

<sub>截图使用示例文件和设备。Kaze 基于 [LocalSend](https://github.com/localsend/localsend) 开发，由 Cedarflake 独立维护。LocalSend © 2022–2026 Tien Nam Do。项目采用 [Apache 许可证 2.0](../../LICENSE)。</sub>
