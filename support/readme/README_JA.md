<h1 align="center">Cedarflake Kaze</h1>

<p align="center"><a href="../../README.md">English</a> · <a href="README_ZH.md">简体中文</a> · 日本語</p>

<p align="center">
  <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.3/Cedarflake-Kaze-0.1.0-alpha.3-windows-x64-setup.exe">Windows インストーラー（x64）</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.3/Cedarflake-Kaze-0.1.0-alpha.3-windows-x64-portable.zip">Windows ポータブル版（x64）</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.3/Cedarflake-Kaze-0.1.0-alpha.3-android.apk">Android APK</a><br>
  <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.3/Cedarflake-Kaze-0.1.0-alpha.3-macos-universal.zip">macOS ユニバーサル版（未公証）</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.3/Cedarflake-Kaze-0.1.0-alpha.3-linux-x64.tar.gz">Linux x64</a> · <a href="https://github.com/Cedarflake/Cedarflake-Kaze/releases/download/v0.1.0-alpha.3/Cedarflake-Kaze-0.1.0-alpha.3-ios-unsigned.ipa">iOS IPA（未署名）</a>
</p>

Kaze は、同じネットワークにつながったパソコンとスマートフォンの間でファイルをやり取りできるアプリです。パソコンからフォルダーごと送ったり、スマートフォンで撮った写真をパソコンの好きなフォルダーに直接保存したりできます。アカウント登録もインターネット接続も不要です。

<p align="center">
  <img src="images/ja/request.png" width="72%" alt="スマートフォンから届いた送信リクエストをパソコンで確認する画面">
  <img src="images/ja/history.png" width="24.5%" alt="スマートフォンで受け取ったファイルの履歴">
</p>

## スマートフォンの写真を指定したフォルダーに保存する

両方の端末で Kaze を開き、同じネットワークに接続します。パソコンは有線 LAN、スマートフォンは同じルーターの Wi-Fi でも使えます。

1. パソコンの「設定」→「このデバイス」で、エクスプローラーの右クリックメニューから Kaze を使えるようにします。設定は初回だけです。
2. 写真を保存するフォルダーを開き、何もないところを右クリックして、Kaze のメニューからそのフォルダーを次の受信先に指定します。
3. スマートフォンのギャラリーで写真を選び、「共有」から Kaze を開きます。送り先のパソコンを選んで送信し、パソコンに確認画面が表示されたら「承諾」を選びます。

指定したフォルダーに入るのは、次の一回で受け取るファイルだけです。メッセージを受信したり、受信を断ったりしても、次のファイルの保存先はそのままです。通常の保存先は変わりません。

## スマートフォンから送る

近くのデバイスをタップしてから送るものを選べます。先に写真を撮ったり、ファイルやフォルダーを選んだりすることもできます。同じ資料をパソコンとタブレットの両方に送りたいときは、画面下部で両方の端末を選んで送信します。

## パソコンから送る

ファイルやフォルダーを Kaze にドラッグして、送り先をクリックします。画像やテキスト、リンクは **Ctrl + V** で貼り付けられます。エクスプローラーから送るときは、選んだファイルを右クリックして「送る」→「Kaze」を選びます。

スマートフォンの「設定」→「受信」で「メディアをギャラリーに保存」をオンにすると、受け取った写真や動画がギャラリーに表示されます。フォルダーごと送った場合は、元のフォルダー構成が保たれます。

## よくある質問

- **相手が見つからないときは？** 受信側で受信状態をタップし、IP アドレスを確認します。送信側がスマートフォンなら「近くのデバイス」の横の「＋」から、パソコンならファイルを選んでから「手動送信」でアドレスを入力できます。
- **受け取ったファイルはどこにありますか？** 「履歴に保存」をオンにしておくと「履歴」から探せます。パソコンでは、ファイルのメニューから「フォルダーに表示」を選びます。
- **更新日時は変わりますか？** 送信側で元の更新日時を取得でき、受信先で設定できる場合、Kaze はその日時を保ちます。作成日時は変わることがあります。

<sub>画面はサンプルのファイルと端末を使ったものです。Kaze は [LocalSend](https://github.com/localsend/localsend) をもとに Cedarflake が独自に開発しています。LocalSend © 2022–2026 Tien Nam Do。[Apache ライセンス 2.0](../../LICENSE)</sub>
