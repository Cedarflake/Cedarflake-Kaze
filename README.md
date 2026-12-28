![Kaze](support/readme/images/kaze.png)

<p align="center">English · <a href="support/readme/README_ZH.md">简体中文</a> · <a href="support/readme/README_JA.md">日本語</a></p>

<p align="center">
  <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-windows-x64-setup.exe">Windows installer (x64)</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-windows-x64-portable.zip">Windows portable (x64)</a><br>
  Android APK · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-android-arm64-v8a.apk">ARM64</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-android-armeabi-v7a.apk">ARMv7</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-android-x86_64.apk">x86_64</a><br>
  <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-macos-universal.zip">macOS universal (not notarized)</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-linux-x64.tar.gz">Linux x64</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-ios-unsigned.ipa">iOS IPA (unsigned)</a><br>
  CLI · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-cli-windows-x64.zip">Windows x64</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-cli-macos-universal.zip">macOS universal</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.8/Cedarflake-Kaze-0.1.0-alpha.8-cli-linux-x64.tar.gz">Linux x64</a>
</p>

Kaze transfers files between your computer and phone over your local network. Send a folder from File Explorer, or share photos from your phone straight into the folder you’re working in. You don’t need an account or an internet connection.

![Kaze shows a favorite phone and nearby devices on the left, with the drop area and three files received from the phone on the right](support/readme/images/en/windows.png)

## Save a batch of photos to a folder on your PC

Open Kaze on both devices and connect them to the same network. Your PC can use Ethernet while your phone uses Wi-Fi.

1. On your computer, go to **Settings → This Device** and turn on **Show Kaze in File Explorer menus**. You only need to do this once.
2. In File Explorer, open the folder where you want the photos. Right-click an empty area and choose **Kaze · Receive next batch here**.
3. On your phone, select the photos in your gallery, tap **Share → Kaze**, choose your PC and tap **Send**. Accept the request on your PC if prompted.

The folder applies to the next batch of files you accept. Receiving a message or declining a request keeps that choice in place. Your default save folder stays the same.

## Send from your phone or tablet

Tap **Choose content** to take a photo, browse files, select a folder or paste text. To send the same files to a PC and a tablet, select both devices and tap **Send to 2 devices**. Tap a device on the home screen to view its details or set a nickname that only you see.

On a phone, tap the phone icon beside **History** to check this device’s name, IP addresses and port. You can turn receiving off or back on there while no transfers or browser shares are active. A slash through the icon means receiving is unavailable.

On a tablet with two panes, tap a device on the left to select it. On a phone or tablet, you can also tap **Choose a device**, select one or more recipients in the bottom sheet and confirm to send.

<p align="center">
  <img src="support/readme/images/en/picker.png" width="32%" alt="Choose content from files, folders, photos or the clipboard">
  <img src="support/readme/images/en/send.png" width="32%" alt="Four files ready to send to both Studio PC and Tablet">
  <img src="support/readme/images/en/receive.png" width="32%" alt="Review three files from Studio PC before accepting the transfer">
</p>

## Send from your computer

Drag files or folders into Kaze. Dropping a new selection replaces the current draft. Click **Choose a device**, select one or more devices and confirm to send. You can also select devices in the left pane. When recipients are already selected, the send button starts the transfer immediately. Kaze remembers your choice for the next batch.

Check the IP address under a device name to tell similar devices apart. Click the info button to view details and set a nickname.

You can also paste copied files, images, text or links with **Ctrl + V**. With the File Explorer menus enabled, right-click your selection and choose **Send to → Kaze**.

On your phone, turn on **Settings → Receive → Save media to gallery** to see incoming photos and videos in your gallery. Media sent inside a folder stays with the folder.

## Reconnect to a favorite

Tap the star beside a device or in its details to save it. Favorites stay at the top of the device list in the order you saved them. To reconnect, tap the unavailable device. In the recipient picker, expand **Unavailable favorites** to tap a single device or use the refresh button to check them all.

A gray check remembers your selection. Only online devices receive the current batch. If all your choices are unavailable, Send stays disabled. When the same device reconnects, its check becomes active again for the next send.

## Paste on another device

Open the other device’s details on both ends and turn on **Sync clipboard**. In Kaze, choose **Clipboard**, select the device and send. You can then paste the text or supported files there. Copying something on its own never sends it.

Kaze keeps temporary file copies for 24 hours and waits to remove copies still in use. Files you paste into a folder stay there.

## Find a transfer

- **Can’t see the other device?** Tap the phone icon or receiving status on that device to find its IP address and port. Choose **Connect by IP** on your computer or **+ → Connect by IP** on your phone. Enter the address and port, then tap **Connect**. To save the device too, turn on the star first and review the device details.
- **When does Kaze ask for a PIN?** On the receiving device, turn on **Settings → Receive → Require PIN** and set a PIN. Senders enter it when they send to that device. For browser downloads, set a separate PIN from the gear menu in **Share via link**.
- **Looking for a file?** On your computer, click the folder icon beside a file under **Last received**. With **Save to history** enabled, open **History** and select one of the last 30 transfers to see its files and delivery status.
- **Which date is kept?** Kaze preserves the original modification time when both devices can read and write it. The creation time may change.

<sub>Screenshots show Kaze with sample files and devices. Cedarflake maintains Kaze independently, based on [LocalSend](https://github.com/localsend/localsend) © 2022–2026 Tien Nam Do. [Apache License 2.0](LICENSE)</sub>
