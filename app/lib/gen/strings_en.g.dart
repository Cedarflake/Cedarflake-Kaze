///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element

class Translations with BaseTranslations<AppLocale, Translations> {
  /// Returns the current translations of the given [context].
  ///
  /// Usage:
  /// final t = Translations.of(context);
  static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  Translations({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.en,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           );

  /// Metadata for the translations of <en>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final Translations _root = this; // ignore: unused_field

  Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

  // Translations

  /// en: 'Kaze'
  String get appName => 'Kaze';

  late final Translations$safety$en safety = Translations$safety$en.internal(_root);
  late final Translations$failures$en failures = Translations$failures$en.internal(_root);
  late final Translations$general$en general = Translations$general$en.internal(_root);
  late final Translations$receiveTab$en receiveTab = Translations$receiveTab$en.internal(_root);
  late final Translations$favoriteDevices$en favoriteDevices = Translations$favoriteDevices$en.internal(_root);
  late final Translations$sendTab$en sendTab = Translations$sendTab$en.internal(_root);
  late final Translations$settingsTab$en settingsTab = Translations$settingsTab$en.internal(_root);
  late final Translations$troubleshootPage$en troubleshootPage = Translations$troubleshootPage$en.internal(_root);
  late final Translations$networkInterfacesPage$en networkInterfacesPage = Translations$networkInterfacesPage$en.internal(_root);
  late final Translations$receiveHistoryPage$en receiveHistoryPage = Translations$receiveHistoryPage$en.internal(_root);
  late final Translations$apkPickerPage$en apkPickerPage = Translations$apkPickerPage$en.internal(_root);
  late final Translations$deviceDetailsPage$en deviceDetailsPage = Translations$deviceDetailsPage$en.internal(_root);
  late final Translations$verifyPage$en verifyPage = Translations$verifyPage$en.internal(_root);
  late final Translations$receivePage$en receivePage = Translations$receivePage$en.internal(_root);
  late final Translations$receiveOptionsPage$en receiveOptionsPage = Translations$receiveOptionsPage$en.internal(_root);
  late final Translations$sendPage$en sendPage = Translations$sendPage$en.internal(_root);
  late final Translations$progressPage$en progressPage = Translations$progressPage$en.internal(_root);
  late final Translations$webSharePage$en webSharePage = Translations$webSharePage$en.internal(_root);
  late final Translations$webReceivePage$en webReceivePage = Translations$webReceivePage$en.internal(_root);
  late final Translations$aboutPage$en aboutPage = Translations$aboutPage$en.internal(_root);
  late final Translations$donationPage$en donationPage = Translations$donationPage$en.internal(_root);
  late final Translations$diagnostics$en diagnostics = Translations$diagnostics$en.internal(_root);
  late final Translations$changelogPage$en changelogPage = Translations$changelogPage$en.internal(_root);
  late final Translations$whatsNewPage$en whatsNewPage = Translations$whatsNewPage$en.internal(_root);
  late final Translations$aliasGenerator$en aliasGenerator = Translations$aliasGenerator$en.internal(_root);
  late final Translations$dialogs$en dialogs = Translations$dialogs$en.internal(_root);
  late final Translations$sanitization$en sanitization = Translations$sanitization$en.internal(_root);
  late final Translations$tray$en tray = Translations$tray$en.internal(_root);
  late final Translations$web$en web = Translations$web$en.internal(_root);
  late final Translations$assetPicker$en assetPicker = Translations$assetPicker$en.internal(_root);
}

// Path: safety
class Translations$safety$en {
  Translations$safety$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Unverified device'
  String get unverified => 'Unverified device';

  /// en: 'Check the source before accepting'
  String get review => 'Check the source before accepting';

  /// en: 'Open from your file manager'
  String get manual => 'Open from your file manager';

  /// en: 'Kaze saved this file but won’t launch it. Check its name and source before opening it.'
  String get manualHint => 'Kaze saved this file but won’t launch it. Check its name and source before opening it.';
}

// Path: failures
class Translations$failures$en {
  Translations$failures$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Couldn’t update the history. Try again.'
  String get historyChange => 'Couldn’t update the history. Try again.';

  /// en: 'Couldn’t get the device name. Enter a name or generate one.'
  String get deviceName => 'Couldn’t get the device name. Enter a name or generate one.';

  /// en: 'Couldn’t save this setting. Try again.'
  String get setting => 'Couldn’t save this setting. Try again.';

  /// en: 'Ask the recipient to check the PIN and restart receiving before sending again.'
  String get pinLimit => 'Ask the recipient to check the PIN and restart receiving before sending again.';

  /// en: 'Couldn’t read the clipboard. Copy the item again and retry.'
  String get clipboardRead => 'Couldn’t read the clipboard. Copy the item again and retry.';

  /// en: 'Couldn't update the clipboard'
  String get clipboardWrite => 'Couldn\'t update the clipboard';

  /// en: 'Received in Kaze. Copy it from the transfer instead.'
  String get clipboardWriteHint => 'Received in Kaze. Copy it from the transfer instead.';

  /// en: 'Clipboard sync is off for this device. Start a new transfer to send normally.'
  String get clipboardRevoked => 'Clipboard sync is off for this device. Start a new transfer to send normally.';

  /// en: 'A copied file is no longer available. Copy it again.'
  String get clipboardMissing => 'A copied file is no longer available. Copy it again.';

  /// en: 'Can’t reach the receiving device'
  String get unreachable => 'Can’t reach the receiving device';

  /// en: 'Connect both devices to the same network. Open Kaze on the other device and turn on receiving.'
  String get unreachableHint => 'Connect both devices to the same network. Open Kaze on the other device and turn on receiving.';

  /// en: 'Can’t reach this device'
  String get address => 'Can’t reach this device';

  /// en: 'Check the address and port, and make sure the other device is ready to receive.'
  String get addressHint => 'Check the address and port, and make sure the other device is ready to receive.';

  /// en: 'This address belongs to this device'
  String get localAddress => 'This address belongs to this device';

  /// en: 'Enter the address of the device you want to connect to.'
  String get localAddressHint => 'Enter the address of the device you want to connect to.';

  /// en: 'Couldn’t verify this device'
  String get identity => 'Couldn’t verify this device';

  /// en: 'Check the device details with the other person, then select the device again.'
  String get identityHint => 'Check the device details with the other person, then select the device again.';

  /// en: 'Connection timed out'
  String get timeout => 'Connection timed out';

  /// en: 'Check the connection on both devices and try again.'
  String get timeoutHint => 'Check the connection on both devices and try again.';

  /// en: 'Transfer interrupted'
  String get interrupted => 'Transfer interrupted';

  /// en: 'Check which files arrived. After reconnecting, the sender can resend the missing files.'
  String get interruptedHint => 'Check which files arrived. After reconnecting, the sender can resend the missing files.';

  /// en: 'The last transfer is still ending'
  String get busy => 'The last transfer is still ending';

  /// en: 'Try again in a moment.'
  String get busyHint => 'Try again in a moment.';

  /// en: 'Request expired'
  String get expired => 'Request expired';

  /// en: 'Ask the sender to send the files again.'
  String get expiredHint => 'Ask the sender to send the files again.';

  /// en: 'File verification failed'
  String get checksum => 'File verification failed';

  /// en: 'The received data didn’t match the original file. Try the transfer again.'
  String get checksumHint => 'The received data didn’t match the original file. Try the transfer again.';

  /// en: 'Not enough storage'
  String get storage => 'Not enough storage';

  /// en: 'Free up space or choose another folder, then ask the sender to resend the missing files.'
  String get storageHint => 'Free up space or choose another folder, then ask the sender to resend the missing files.';

  /// en: 'Couldn’t save the file'
  String get save => 'Couldn’t save the file';

  /// en: 'Check the destination folder and write access, then ask the sender to try again.'
  String get saveHint => 'Check the destination folder and write access, then ask the sender to try again.';

  /// en: 'Can’t read the file'
  String get unreadable => 'Can’t read the file';

  /// en: 'Check that the file is still there and select it again.'
  String get unreadableHint => 'Check that the file is still there and select it again.';

  /// en: 'Couldn’t finish sending'
  String get send => 'Couldn’t finish sending';

  /// en: 'Check the selected files and the receiving device, then try again.'
  String get sendHint => 'Check the selected files and the receiving device, then try again.';

  /// en: 'Couldn’t finish receiving'
  String get receive => 'Couldn’t finish receiving';

  /// en: 'Check the destination folder and the network, then ask the sender to try again.'
  String get receiveHint => 'Check the destination folder and the network, then ask the sender to try again.';

  /// en: 'Not sent'
  String get notSent => 'Not sent';

  /// en: 'Not received'
  String get notReceived => 'Not received';

  /// en: 'Couldn’t confirm delivery'
  String get unconfirmed => 'Couldn’t confirm delivery';

  /// en: 'Check the receiving device for the files before sending them again.'
  String get unconfirmedHint => 'Check the receiving device for the files before sending them again.';

  /// en: 'Kaze couldn’t start'
  String get startup => 'Kaze couldn’t start';

  /// en: 'Close Kaze and open it again.'
  String get startupHint => 'Close Kaze and open it again.';

  /// en: 'Couldn’t start receiving. Check your network and port settings and try again.'
  String get receiver => 'Couldn’t start receiving. Check your network and port settings and try again.';

  /// en: 'Couldn’t open the folder. Check that it’s still there.'
  String get folder => 'Couldn’t open the folder. Check that it’s still there.';

  /// en: 'Couldn’t open your photos. Open your gallery app to see the saved items.'
  String get gallery => 'Couldn’t open your photos. Open your gallery app to see the saved items.';

  /// en: 'Can’t save to this folder. Choose another one.'
  String get destination => 'Can’t save to this folder. Choose another one.';

  /// en: 'Couldn’t copy to the clipboard. Try again.'
  String get copy => 'Couldn’t copy to the clipboard. Try again.';

  /// en: 'Couldn’t open the link. Check the address or copy it into your browser.'
  String get openLink => 'Couldn’t open the link. Check the address or copy it into your browser.';

  /// en: 'Couldn’t load connection history'
  String get logs => 'Couldn’t load connection history';

  /// en: 'Couldn’t refresh. Showing the previous records.'
  String get refreshLogs => 'Couldn’t refresh. Showing the previous records.';

  /// en: 'Check your network and make sure receiving is on, then try again.'
  String get shareLink => 'Check your network and make sure receiving is on, then try again.';

  /// en: 'Couldn’t share these items. Select the files or device again.'
  String get share => 'Couldn’t share these items. Select the files or device again.';

  /// en: 'Couldn’t update favorites. Try again.'
  String get favorite => 'Couldn’t update favorites. Try again.';

  /// en: 'Couldn’t save the nickname. Try again.'
  String get nickname => 'Couldn’t save the nickname. Try again.';

  /// en: 'Transfer incomplete'
  String get summary => 'Transfer incomplete';
}

// Path: general
class Translations$general$en {
  Translations$general$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Accept'
  String get accept => 'Accept';

  /// en: 'Accepted'
  String get accepted => 'Accepted';

  /// en: 'Add'
  String get add => 'Add';

  /// en: 'Advanced'
  String get advanced => 'Advanced';

  /// en: 'Cancel'
  String get cancel => 'Cancel';

  /// en: 'Close'
  String get close => 'Close';

  /// en: 'Confirm'
  String get confirm => 'Confirm';

  /// en: 'Continue'
  String get continueStr => 'Continue';

  /// en: 'Copy'
  String get copy => 'Copy';

  /// en: 'Copied to Clipboard'
  String get copiedToClipboard => 'Copied to Clipboard';

  /// en: 'Decline'
  String get decline => 'Decline';

  /// en: 'Done'
  String get done => 'Done';

  /// en: 'Delete'
  String get delete => 'Delete';

  /// en: 'Edit'
  String get edit => 'Edit';

  /// en: 'Error'
  String get error => 'Error';

  /// en: 'Example'
  String get example => 'Example';

  /// en: 'Files'
  String get files => 'Files';

  /// en: 'Finished'
  String get finished => 'Finished';

  /// en: 'Hide'
  String get hide => 'Hide';

  /// en: 'Off'
  String get off => 'Off';

  /// en: 'Offline'
  String get offline => 'Offline';

  /// en: 'On'
  String get on => 'On';

  /// en: 'Online'
  String get online => 'Online';

  /// en: 'Open'
  String get open => 'Open';

  /// en: 'Queue'
  String get queue => 'Queue';

  /// en: 'Quick Save'
  String get quickSave => 'Quick Save';

  /// en: 'Quick Save from favorites'
  String get quickSaveFromFavorites => 'Quick Save from favorites';

  /// en: 'Renamed'
  String get renamed => 'Renamed';

  /// en: 'Undo changes'
  String get reset => 'Undo changes';

  /// en: 'Restart'
  String get restart => 'Restart';

  /// en: 'Settings'
  String get settings => 'Settings';

  /// en: 'Skipped'
  String get skipped => 'Skipped';

  /// en: 'Start'
  String get start => 'Start';

  /// en: 'Stop'
  String get stop => 'Stop';

  /// en: 'Save'
  String get save => 'Save';

  /// en: 'Unchanged'
  String get unchanged => 'Unchanged';

  /// en: 'Unknown'
  String get unknown => 'Unknown';

  /// en: 'No items in Clipboard.'
  String get noItemInClipboard => 'No items in Clipboard.';
}

// Path: receiveTab
class Translations$receiveTab$en {
  Translations$receiveTab$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Receive'
  String get title => 'Receive';

  late final Translations$receiveTab$infoBox$en infoBox = Translations$receiveTab$infoBox$en.internal(_root);
  late final Translations$receiveTab$quickSave$en quickSave = Translations$receiveTab$quickSave$en.internal(_root);

  /// en: 'Receive via link'
  String get link => 'Receive via link';
}

// Path: favoriteDevices
class Translations$favoriteDevices$en {
  Translations$favoriteDevices$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Favorites'
  String get section => 'Favorites';

  /// en: 'Other devices'
  String get other => 'Other devices';

  /// en: 'Not found'
  String get missing => 'Not found';

  /// en: 'Unavailable favorites ({n})'
  String offlineGroup({required Object n}) => 'Unavailable favorites (${n})';

  /// en: 'Couldn’t connect to {n} devices'
  String reconnectFailed({required Object n}) => 'Couldn’t connect to ${n} devices';

  /// en: 'Reconnect'
  String get reconnect => 'Reconnect';

  /// en: 'Refresh unavailable favorites'
  String get refresh => 'Refresh unavailable favorites';

  /// en: 'Selection remembered until this device reconnects'
  String get remembered => 'Selection remembered until this device reconnects';

  /// en: 'Connect'
  String get connect => 'Connect';

  /// en: 'Add to favorites'
  String get save => 'Add to favorites';

  /// en: 'Update and select'
  String get update => 'Update and select';

  /// en: 'Remove from favorites'
  String get removeFavorite => 'Remove from favorites';

  /// en: 'Enter an IP address.'
  String get ipRequired => 'Enter an IP address.';

  /// en: 'This address is saved for reconnecting. Only the original device can reconnect.'
  String get sticky => 'This address is saved for reconnecting. Only the original device can reconnect.';

  /// en: 'Enter the full IP address'
  String get fullAddress => 'Enter the full IP address';

  /// en: 'Use the last octet'
  String get shortAddress => 'Use the last octet';

  /// en: 'Edit address'
  String get editAddress => 'Edit address';

  /// en: 'Save and select'
  String get saveAndSelect => 'Save and select';

  /// en: 'Review device'
  String get check => 'Review device';

  /// en: 'Check the name and address before adding this device to favorites.'
  String get checkHint => 'Check the name and address before adding this device to favorites.';

  /// en: 'This device is in your favorites. Updating its address keeps your nickname.'
  String get updateHint => 'This device is in your favorites. Updating its address keeps your nickname.';
}

// Path: sendTab
class Translations$sendTab$en {
  Translations$sendTab$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Not enough space to add these items. Free up space on this device and try again.'
  String get storageFull => 'Not enough space to add these items. Free up space on this device and try again.';

  /// en: 'Couldn’t read the selected items. Check that they’re still available and select them again.'
  String get readFailed => 'Couldn’t read the selected items. Check that they’re still available and select them again.';

  /// en: 'Couldn’t open the photo library. Try again or choose a file.'
  String get mediaFailed => 'Couldn’t open the photo library. Try again or choose a file.';

  late final Translations$sendTab$mobile$en mobile = Translations$sendTab$mobile$en.internal(_root);

  /// en: 'Ready to receive'
  String get ready => 'Ready to receive';

  /// en: 'Starting receiver'
  String get startingReceiver => 'Starting receiver';

  /// en: 'Replace selection'
  String get replaceContent => 'Replace selection';

  /// en: 'Drop to replace the current selection'
  String get dropToReplace => 'Drop to replace the current selection';

  /// en: 'No nearby devices'
  String get noDevices => 'No nearby devices';

  /// en: 'Choose a device'
  String get chooseDevice => 'Choose a device';

  /// en: 'Connect by IP'
  String get connectByIp => 'Connect by IP';

  /// en: 'Preparing shared items'
  String get preparingShare => 'Preparing shared items';

  /// en: 'Connecting to device'
  String get connecting => 'Connecting to device';

  /// en: 'Looking for nearby devices…'
  String get scanning => 'Looking for nearby devices…';

  /// en: 'Open Kaze on both devices and connect them to the same network.'
  String get discoveryHint => 'Open Kaze on both devices and connect them to the same network.';

  /// en: 'Send to {device}'
  String sendTo({required Object device}) => 'Send to ${device}';

  /// en: 'Last octet'
  String get ipSuffix => 'Last octet';

  /// en: 'Drop files or folders here'
  String get dropHere => 'Drop files or folders here';

  /// en: 'Select files'
  String get selectFiles => 'Select files';

  /// en: 'Receive next batch here'
  String get receiveHere => 'Receive next batch here';

  /// en: 'Last received'
  String get currentBatch => 'Last received';

  /// en: 'The next batch will be saved to'
  String get nextBatch => 'The next batch will be saved to';

  /// en: 'Use default folder'
  String get restoreFolder => 'Use default folder';

  /// en: 'Choose one existing folder for the next transfer.'
  String get invalidFolder => 'Choose one existing folder for the next transfer.';

  /// en: 'Some shared files could not be opened. Select them again in Kaze.'
  String get shareFailed => 'Some shared files could not be opened. Select them again in Kaze.';

  /// en: 'Couldn't open the system picker. Try sharing the files to Kaze from your file manager.'
  String get pickerFailed => 'Couldn\'t open the system picker. Try sharing the files to Kaze from your file manager.';

  /// en: 'Some selected files couldn't be read. Select them again.'
  String get unreadableSelection => 'Some selected files couldn\'t be read. Select them again.';

  /// en: 'Could not take a photo. Try again or choose one from Albums.'
  String get cameraFailed => 'Could not take a photo. Try again or choose one from Albums.';

  /// en: 'Transfers'
  String get transfers => 'Transfers';

  /// en: 'Choose what to send'
  String get chooseContent => 'Choose what to send';

  /// en: 'Transfer'
  String get transfer => 'Transfer';

  /// en: 'Cedarflake maintains Kaze independently. It is based on LocalSend.'
  String get attribution => 'Cedarflake maintains Kaze independently. It is based on LocalSend.';

  /// en: 'Send'
  String get title => 'Send';

  late final Translations$sendTab$selection$en selection = Translations$sendTab$selection$en.internal(_root);
  late final Translations$sendTab$picker$en picker = Translations$sendTab$picker$en.internal(_root);

  /// en: 'You can also use the "Share" feature of your mobile device to select files more easily.'
  String get shareIntentInfo => 'You can also use the "Share" feature of your mobile device to select files more easily.';

  /// en: 'Nearby devices'
  String get nearbyDevices => 'Nearby devices';

  /// en: 'This Device'
  String get thisDevice => 'This Device';

  /// en: 'Search devices'
  String get scan => 'Search devices';

  /// en: 'Send manually'
  String get manualSending => 'Send manually';

  /// en: 'Send mode'
  String get sendMode => 'Send mode';

  late final Translations$sendTab$sendModes$en sendModes = Translations$sendTab$sendModes$en.internal(_root);

  /// en: 'Explanation'
  String get sendModeHelp => 'Explanation';

  /// en: 'Check that both devices are on the same network.'
  String get help => 'Check that both devices are on the same network.';

  /// en: 'Place items to share.'
  String get placeItems => 'Place items to share.';
}

// Path: settingsTab
class Translations$settingsTab$en {
  Translations$settingsTab$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Settings'
  String get title => 'Settings';

  late final Translations$settingsTab$general$en general = Translations$settingsTab$general$en.internal(_root);
  late final Translations$settingsTab$receive$en receive = Translations$settingsTab$receive$en.internal(_root);
  late final Translations$settingsTab$send$en send = Translations$settingsTab$send$en.internal(_root);
  late final Translations$settingsTab$network$en network = Translations$settingsTab$network$en.internal(_root);
  late final Translations$settingsTab$other$en other = Translations$settingsTab$other$en.internal(_root);

  /// en: 'Advanced settings'
  String get advancedSettings => 'Advanced settings';
}

// Path: troubleshootPage
class Translations$troubleshootPage$en {
  Translations$troubleshootPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Troubleshoot'
  String get title => 'Troubleshoot';

  /// en: 'Compare these settings on both devices.'
  String get subTitle => 'Compare these settings on both devices.';

  /// en: 'Solution:'
  String get solution => 'Solution:';

  /// en: 'Allow incoming connections'
  String get fixButton => 'Allow incoming connections';

  late final Translations$troubleshootPage$firewall$en firewall = Translations$troubleshootPage$firewall$en.internal(_root);
  late final Translations$troubleshootPage$noDiscovery$en noDiscovery = Translations$troubleshootPage$noDiscovery$en.internal(_root);
  late final Translations$troubleshootPage$noConnection$en noConnection = Translations$troubleshootPage$noConnection$en.internal(_root);
}

// Path: networkInterfacesPage
class Translations$networkInterfacesPage$en {
  Translations$networkInterfacesPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Network Interfaces'
  String get title => 'Network Interfaces';

  /// en: 'Kaze uses all available networks by default. Choose which ones to exclude, then restart the receiver to apply your changes.'
  String get info => 'Kaze uses all available networks by default. Choose which ones to exclude, then restart the receiver to apply your changes.';

  /// en: 'Preview'
  String get preview => 'Preview';

  /// en: 'Whitelist'
  String get whitelist => 'Whitelist';

  /// en: 'Blacklist'
  String get blacklist => 'Blacklist';
}

// Path: receiveHistoryPage
class Translations$receiveHistoryPage$en {
  Translations$receiveHistoryPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Partially completed'
  String get partial => 'Partially completed';

  /// en: 'Timed out'
  String get timedOut => 'Timed out';

  /// en: 'Declined'
  String get declined => 'Declined';

  /// en: 'Withdrawn'
  String get withdrawn => 'Withdrawn';

  /// en: 'Canceled'
  String get canceled => 'Canceled';

  /// en: 'Failed'
  String get failed => 'Failed';

  /// en: 'Clipboard file'
  String get clipboardFile => 'Clipboard file';

  /// en: 'Clipboard file expired'
  String get clipboardExpired => 'Clipboard file expired';

  /// en: 'Earlier records'
  String get earlier => 'Earlier records';

  /// en: '(one) {1 item} (other) {{n} items}'
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: '1 item',
    other: '${n} items',
  );

  /// en: '(one) {1 transfer} (other) {{n} transfers}'
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: '1 transfer',
    other: '${n} transfers',
  );

  /// en: 'History'
  String get title => 'History';

  /// en: 'Open folder'
  String get openFolder => 'Open folder';

  /// en: 'Delete history'
  String get deleteHistory => 'Delete history';

  /// en: 'No transfers yet'
  String get empty => 'No transfers yet';

  /// en: 'Sent and received files and messages will appear here.'
  String get hint => 'Sent and received files and messages will appear here.';

  /// en: 'Turn on “Save to history” in Settings to keep a record of new transfers.'
  String get disabledHint => 'Turn on “Save to history” in Settings to keep a record of new transfers.';

  late final Translations$receiveHistoryPage$entryActions$en entryActions = Translations$receiveHistoryPage$entryActions$en.internal(_root);
}

// Path: apkPickerPage
class Translations$apkPickerPage$en {
  Translations$apkPickerPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Apps (APK)'
  String get title => 'Apps (APK)';

  /// en: 'Exclude system apps'
  String get excludeSystemApps => 'Exclude system apps';

  /// en: 'Exclude non-launchable apps'
  String get excludeAppsWithoutLaunchIntent => 'Exclude non-launchable apps';

  /// en: 'Filter apps'
  String get filters => 'Filter apps';

  /// en: 'No matching apps'
  String get noResults => 'No matching apps';

  /// en: 'Couldn't load apps'
  String get loadFailed => 'Couldn\'t load apps';

  /// en: '{n} Apps'
  String apps({required Object n}) => '${n} Apps';
}

// Path: deviceDetailsPage
class Translations$deviceDetailsPage$en {
  Translations$deviceDetailsPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Sync clipboard'
  String get clipboardSync => 'Sync clipboard';

  /// en: 'When sync is on for both devices, sending from Clipboard replaces the other device’s clipboard contents. Kaze keeps the files for 24 hours.'
  String get clipboardSyncHint =>
      'When sync is on for both devices, sending from Clipboard replaces the other device’s clipboard contents. Kaze keeps the files for 24 hours.';

  /// en: 'Couldn’t save this setting. Sync is off.'
  String get clipboardNotSaved => 'Couldn’t save this setting. Sync is off.';

  /// en: 'Sync is off for now. Retry saving before restarting Kaze.'
  String get clipboardRevokePending => 'Sync is off for now. Retry saving before restarting Kaze.';

  /// en: 'Requires a verified encrypted connection.'
  String get clipboardUnavailable => 'Requires a verified encrypted connection.';

  /// en: 'Device Details'
  String get title => 'Device Details';

  /// en: 'Nickname'
  String get nickname => 'Nickname';

  /// en: '{nickname} ({name})'
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';

  /// en: 'Only visible on this device. Leave blank to use the device name.'
  String get nicknameHint => 'Only visible on this device. Leave blank to use the device name.';

  /// en: 'Favorite'
  String get favorite => 'Favorite';

  /// en: 'Verify device identity'
  String get verify => 'Verify device identity';

  /// en: 'Check that the icons or fingerprints match on both devices.'
  String get verifyHint => 'Check that the icons or fingerprints match on both devices.';

  late final Translations$deviceDetailsPage$info$en info = Translations$deviceDetailsPage$info$en.internal(_root);
  late final Translations$deviceDetailsPage$channels$en channels = Translations$deviceDetailsPage$channels$en.internal(_root);
  late final Translations$deviceDetailsPage$logs$en logs = Translations$deviceDetailsPage$logs$en.internal(_root);
}

// Path: verifyPage
class Translations$verifyPage$en {
  Translations$verifyPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Verify'
  String get title => 'Verify';

  /// en: 'Icons'
  String get icons => 'Icons';

  /// en: 'Text'
  String get text => 'Text';

  /// en: 'Does it look the same on the other device?'
  String get question => 'Does it look the same on the other device?';
}

// Path: receivePage
class Translations$receivePage$en {
  Translations$receivePage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Couldn’t confirm receipt. Restart the file receiver and ask the sender to try again.'
  String get confirmationFailed => 'Couldn’t confirm receipt. Restart the file receiver and ask the sender to try again.';

  /// en: '(one) {wants to send you a file} (other) {wants to send you {n} files}'
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: 'wants to send you a file',
    other: 'wants to send you ${n} files',
  );

  /// en: 'sent you a message:'
  String get subTitleMessage => 'sent you a message:';

  /// en: 'sent you a link:'
  String get subTitleLink => 'sent you a link:';

  /// en: 'The sender has canceled the request.'
  String get canceled => 'The sender has canceled the request.';
}

// Path: receiveOptionsPage
class Translations$receiveOptionsPage$en {
  Translations$receiveOptionsPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Won’t receive'
  String get skipped => 'Won’t receive';

  /// en: '{selected} of {total} selected'
  String selected({required Object selected, required Object total}) => '${selected} of ${total} selected';

  /// en: 'Receive options'
  String get title => 'Receive options';

  /// en: 'Save to folder'
  String get destination => _root.settingsTab.receive.destination;

  /// en: 'App folder'
  String get appDirectory => 'App folder';

  /// en: 'Save media to gallery'
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;

  /// en: 'Turned off automatically because there are folders.'
  String get saveToGalleryOff => 'Turned off automatically because there are folders.';
}

// Path: sendPage
class Translations$sendPage$en {
  Translations$sendPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Calculating checksum ({curr} / {n})'
  String calculatingChecksum({required Object curr, required Object n}) => 'Calculating checksum (${curr} / ${n})';

  /// en: 'Waiting for the recipient'
  String get waiting => 'Waiting for the recipient';

  /// en: 'The recipient has rejected the request.'
  String get rejected => 'The recipient has rejected the request.';

  /// en: 'Too many PIN attempts'
  String get tooManyAttempts => 'Too many PIN attempts';

  /// en: 'The recipient is busy with another request.'
  String get busy => 'The recipient is busy with another request.';
}

// Path: progressPage
class Translations$progressPage$en {
  Translations$progressPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Files received'
  String get received => 'Files received';

  /// en: 'Files sent'
  String get sent => 'Files sent';

  /// en: '(one) {1 file} (other) {{n} files}'
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: '1 file',
    other: '${n} files',
  );

  /// en: 'Retry'
  String get retry => 'Retry';

  /// en: 'Sending files'
  String get titleSending => 'Sending files';

  /// en: 'Receiving files'
  String get titleReceiving => 'Receiving files';

  /// en: 'Saved in Photos'
  String get savedToGallery => 'Saved in Photos';

  late final Translations$progressPage$total$en total = Translations$progressPage$total$en.internal(_root);
  late final Translations$progressPage$remainingTime$en remainingTime = Translations$progressPage$remainingTime$en.internal(_root);
}

// Path: webSharePage
class Translations$webSharePage$en {
  Translations$webSharePage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Share via link'
  String get title => 'Share via link';

  /// en: 'Preparing the download link'
  String get loading => 'Preparing the download link';

  /// en: 'Stopping link sharing'
  String get stopping => 'Stopping link sharing';

  /// en: 'Couldn’t prepare the download link'
  String get error => 'Couldn’t prepare the download link';

  /// en: '(one) {Open this link in your browser} (other) {Open one of these links in your browser}'
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: 'Open this link in your browser',
    other: 'Open one of these links in your browser',
  );

  /// en: 'Requests'
  String get requests => 'Requests';

  /// en: 'No requests yet.'
  String get noRequests => 'No requests yet.';

  /// en: 'Encryption'
  String get encryption => _root.settingsTab.network.encryption;

  /// en: 'Automatically accept requests'
  String get autoAccept => 'Automatically accept requests';

  /// en: 'Require PIN'
  String get requirePin => 'Require PIN';

  /// en: 'The PIN is "{pin}"'
  String pinHint({required Object pin}) => 'The PIN is "${pin}"';

  /// en: 'Kaze uses a self-signed certificate. Your browser may ask you to confirm it.'
  String get encryptionHint => 'Kaze uses a self-signed certificate. Your browser may ask you to confirm it.';

  /// en: 'Pending requests: {n}'
  String pendingRequests({required Object n}) => 'Pending requests: ${n}';
}

// Path: webReceivePage
class Translations$webReceivePage$en {
  Translations$webReceivePage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Receive via link'
  String get title => 'Receive via link';
}

// Path: aboutPage
class Translations$aboutPage$en {
  Translations$aboutPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'About Kaze'
  String get title => 'About Kaze';

  List<String> get description => [
    'Kaze sends files, folders and text between devices on the same local network. You don’t need an account or an internet connection.',
  ];

  /// en: 'Author'
  String get author => 'Author';

  /// en: 'Contributors'
  String get contributors => 'Contributors';

  /// en: 'Packagers'
  String get packagers => 'Packagers';

  /// en: 'Translators'
  String get translators => 'Translators';

  /// en: 'Open source licenses'
  String get licenses => 'Open source licenses';

  /// en: 'Diagnostics'
  String get diagnostics => 'Diagnostics';

  /// en: 'Kaze on GitHub'
  String get project => 'Kaze on GitHub';

  /// en: 'LocalSend credits'
  String get credits => 'LocalSend credits';
}

// Path: donationPage
class Translations$donationPage$en {
  Translations$donationPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Donate'
  String get title => 'Donate';

  /// en: 'LocalSend is free, open-source and without any ads. If you like the app, you can support the development with a donation.'
  String get info => 'LocalSend is free, open-source and without any ads. If you like the app, you can support the development with a donation.';

  /// en: 'Donate {amount}'
  String donate({required Object amount}) => 'Donate ${amount}';

  /// en: 'Thank you very much!'
  String get thanks => 'Thank you very much!';

  /// en: 'Restore purchase'
  String get restore => 'Restore purchase';
}

// Path: diagnostics
class Translations$diagnostics$en {
  Translations$diagnostics$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Debug mode'
  String get debugMode => 'Debug mode';

  /// en: 'Portable mode'
  String get portableMode => 'Portable mode';

  /// en: 'Executable path'
  String get executable => 'Executable path';

  /// en: 'Working directory'
  String get workingDirectory => 'Working directory';

  /// en: 'Settings file'
  String get settingsPath => 'Settings file';

  /// en: 'Launch arguments'
  String get arguments => 'Launch arguments';

  /// en: 'Device discovery'
  String get discovery => 'Device discovery';

  /// en: 'HTTP logs'
  String get httpLogs => 'HTTP logs';

  /// en: 'Copy all logs'
  String get copyLogs => 'Copy all logs';

  /// en: 'Clear logs'
  String get clearLogs => 'Clear logs';

  /// en: 'Clear settings'
  String get clearSettings => 'Clear settings';

  /// en: 'This removes your preferences, favorites, history and device identity. Restart Kaze afterward.'
  String get clearWarning => 'This removes your preferences, favorites, history and device identity. Restart Kaze afterward.';

  /// en: 'Reset device identity'
  String get resetIdentity => 'Reset device identity';

  /// en: 'Kaze will create a new identity for this device. Other devices will need to verify it again.'
  String get resetWarning => 'Kaze will create a new identity for this device. Other devices will need to verify it again.';

  /// en: 'Certificate fingerprint (SHA-256)'
  String get fingerprint => 'Certificate fingerprint (SHA-256)';

  /// en: 'Certificate'
  String get certificate => 'Certificate';

  /// en: 'Public key'
  String get publicKey => 'Public key';
}

// Path: changelogPage
class Translations$changelogPage$en {
  Translations$changelogPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Couldn’t load the changelog.'
  String get loadFailed => 'Couldn’t load the changelog.';

  /// en: 'Translation'
  String get translation => 'Translation';

  /// en: 'Mobile'
  String get mobile => 'Mobile';

  /// en: 'Desktop'
  String get desktop => 'Desktop';

  /// en: 'Breaking change'
  String get breaking => 'Breaking change';

  /// en: 'Other changes'
  String get other => 'Other changes';

  /// en: 'Bug fixes'
  String get fixes => 'Bug fixes';

  /// en: 'Performance'
  String get performance => 'Performance';

  /// en: 'Security'
  String get security => 'Security';

  /// en: 'New features'
  String get features => 'New features';

  /// en: 'Changelog'
  String get title => 'Changelog';

  /// en: 'Kaze preview'
  String get preview => 'Kaze preview';

  Map<String, List<String>> get notes => {
    'preview': [
      'Choose a folder in File Explorer to receive the next batch of files.',
      'Share from an Android app or select files in Kaze and send them to several devices.',
      'Kaze preserves the original modification time when the source and destination support it.',
    ],
  };
}

// Path: whatsNewPage
class Translations$whatsNewPage$en {
  Translations$whatsNewPage$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'What’s new in {version}'
  String title({required Object version}) => 'What’s new in ${version}';

  late final Translations$whatsNewPage$changes$en changes = Translations$whatsNewPage$changes$en.internal(_root);
}

// Path: aliasGenerator
class Translations$aliasGenerator$en {
  Translations$aliasGenerator$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  List<String> get adjectives => [
    'Adorable',
    'Beautiful',
    'Big',
    'Bright',
    'Clean',
    'Clever',
    'Cool',
    'Cute',
    'Cunning',
    'Determined',
    'Energetic',
    'Efficient',
    'Fantastic',
    'Fast',
    'Fine',
    'Fresh',
    'Good',
    'Gorgeous',
    'Great',
    'Handsome',
    'Hot',
    'Kind',
    'Lovely',
    'Mystic',
    'Neat',
    'Nice',
    'Patient',
    'Pretty',
    'Powerful',
    'Rich',
    'Secret',
    'Smart',
    'Solid',
    'Special',
    'Strategic',
    'Strong',
    'Tidy',
    'Wise',
  ];
  List<String> get fruits => [
    'Apple',
    'Avocado',
    'Banana',
    'Blackberry',
    'Blueberry',
    'Broccoli',
    'Carrot',
    'Cherry',
    'Coconut',
    'Grape',
    'Lemon',
    'Lettuce',
    'Mango',
    'Melon',
    'Mushroom',
    'Onion',
    'Orange',
    'Papaya',
    'Peach',
    'Pear',
    'Pineapple',
    'Potato',
    'Pumpkin',
    'Raspberry',
    'Strawberry',
    'Tomato',
  ];

  /// In some languages, the adjective must be last.
  ///
  /// en: '{adjective} {fruit}'
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class Translations$dialogs$en {
  Translations$dialogs$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final Translations$dialogs$addFile$en addFile = Translations$dialogs$addFile$en.internal(_root);
  late final Translations$dialogs$openFile$en openFile = Translations$dialogs$openFile$en.internal(_root);
  late final Translations$dialogs$addressInput$en addressInput = Translations$dialogs$addressInput$en.internal(_root);
  late final Translations$dialogs$cancelSession$en cancelSession = Translations$dialogs$cancelSession$en.internal(_root);
  late final Translations$dialogs$cannotOpenFile$en cannotOpenFile = Translations$dialogs$cannotOpenFile$en.internal(_root);
  late final Translations$dialogs$encryptionDisabledNotice$en encryptionDisabledNotice = Translations$dialogs$encryptionDisabledNotice$en.internal(
    _root,
  );
  late final Translations$dialogs$errorDialog$en errorDialog = Translations$dialogs$errorDialog$en.internal(_root);
  late final Translations$dialogs$favoriteDialog$en favoriteDialog = Translations$dialogs$favoriteDialog$en.internal(_root);
  late final Translations$dialogs$favoriteDeleteDialog$en favoriteDeleteDialog = Translations$dialogs$favoriteDeleteDialog$en.internal(_root);
  late final Translations$dialogs$favoriteEditDialog$en favoriteEditDialog = Translations$dialogs$favoriteEditDialog$en.internal(_root);
  late final Translations$dialogs$fileInfo$en fileInfo = Translations$dialogs$fileInfo$en.internal(_root);
  late final Translations$dialogs$fileNameInput$en fileNameInput = Translations$dialogs$fileNameInput$en.internal(_root);
  late final Translations$dialogs$historyClearDialog$en historyClearDialog = Translations$dialogs$historyClearDialog$en.internal(_root);
  late final Translations$dialogs$localNetworkUnauthorized$en localNetworkUnauthorized = Translations$dialogs$localNetworkUnauthorized$en.internal(
    _root,
  );
  late final Translations$dialogs$messageInput$en messageInput = Translations$dialogs$messageInput$en.internal(_root);
  late final Translations$dialogs$noFiles$en noFiles = Translations$dialogs$noFiles$en.internal(_root);
  late final Translations$dialogs$noPermission$en noPermission = Translations$dialogs$noPermission$en.internal(_root);
  late final Translations$dialogs$notAvailableOnPlatform$en notAvailableOnPlatform = Translations$dialogs$notAvailableOnPlatform$en.internal(_root);
  late final Translations$dialogs$qr$en qr = Translations$dialogs$qr$en.internal(_root);
  late final Translations$dialogs$quickActions$en quickActions = Translations$dialogs$quickActions$en.internal(_root);
  late final Translations$dialogs$quickSaveNotice$en quickSaveNotice = Translations$dialogs$quickSaveNotice$en.internal(_root);
  late final Translations$dialogs$quickSaveFromFavoritesNotice$en quickSaveFromFavoritesNotice =
      Translations$dialogs$quickSaveFromFavoritesNotice$en.internal(_root);
  late final Translations$dialogs$pin$en pin = Translations$dialogs$pin$en.internal(_root);
  late final Translations$dialogs$sendModeHelp$en sendModeHelp = Translations$dialogs$sendModeHelp$en.internal(_root);
  late final Translations$dialogs$zoom$en zoom = Translations$dialogs$zoom$en.internal(_root);
}

// Path: sanitization
class Translations$sanitization$en {
  Translations$sanitization$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Filename cannot be empty'
  String get empty => 'Filename cannot be empty';

  /// en: 'Filename contains invalid characters'
  String get invalid => 'Filename contains invalid characters';
}

// Path: tray
class Translations$tray$en {
  Translations$tray$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Open'
  String get open => _root.general.open;

  /// en: 'Quit Kaze'
  String get close => 'Quit Kaze';

  /// en: 'Exit'
  String get closeWindows => 'Exit';
}

// Path: web
class Translations$web$en {
  Translations$web$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Waiting for the recipient'
  String get waiting => _root.sendPage.waiting;

  /// en: 'Enter PIN'
  String get enterPin => 'Enter PIN';

  /// en: 'Invalid PIN'
  String get invalidPin => 'Invalid PIN';

  /// en: 'Too many attempts'
  String get tooManyAttempts => 'Too many attempts';

  /// en: 'Rejected'
  String get rejected => 'Rejected';

  /// en: 'Files'
  String get files => 'Files';

  /// en: 'File name'
  String get fileName => 'File name';

  /// en: 'Size'
  String get size => 'Size';
}

// Path: assetPicker
class Translations$assetPicker$en {
  Translations$assetPicker$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Confirm'
  String get confirm => 'Confirm';

  /// en: 'Cancel'
  String get cancel => 'Cancel';

  /// en: 'Edit'
  String get edit => 'Edit';

  /// en: 'GIF'
  String get gifIndicator => 'GIF';

  /// en: 'Load failed'
  String get loadFailed => 'Load failed';

  /// en: 'Origin'
  String get original => 'Origin';

  /// en: 'Preview'
  String get preview => 'Preview';

  /// en: 'Select'
  String get select => 'Select';

  /// en: 'Empty list'
  String get emptyList => 'Empty list';

  /// en: 'Unsupported file type.'
  String get unSupportedAssetType => 'Unsupported file type.';

  /// en: 'Unable to access all files on the device'
  String get unableToAccessAll => 'Unable to access all files on the device';

  /// en: 'Only view files and albums accessible to the app.'
  String get viewingLimitedAssetsTip => 'Only view files and albums accessible to the app.';

  /// en: 'Click to update accessible files'
  String get changeAccessibleLimitedAssets => 'Click to update accessible files';

  /// en: 'App can only access some files on the device. Go to system settings and allow the app to access all media on the device.'
  String get accessAllTip =>
      'App can only access some files on the device. Go to system settings and allow the app to access all media on the device.';

  /// en: 'Go to system settings'
  String get goToSystemSettings => 'Go to system settings';

  /// en: 'Continue with limited access'
  String get accessLimitedAssets => 'Continue with limited access';

  /// en: 'Accessible files'
  String get accessiblePathName => 'Accessible files';

  /// en: 'Audio'
  String get sTypeAudioLabel => 'Audio';

  /// en: 'Image'
  String get sTypeImageLabel => 'Image';

  /// en: 'Video'
  String get sTypeVideoLabel => 'Video';

  /// en: 'Other media'
  String get sTypeOtherLabel => 'Other media';

  /// en: 'play'
  String get sActionPlayHint => 'play';

  /// en: 'preview'
  String get sActionPreviewHint => 'preview';

  /// en: 'select'
  String get sActionSelectHint => 'select';

  /// en: 'change path'
  String get sActionSwitchPathLabel => 'change path';

  /// en: 'use camera'
  String get sActionUseCameraHint => 'use camera';

  /// en: 'duration'
  String get sNameDurationLabel => 'duration';

  /// en: 'count'
  String get sUnitAssetCountLabel => 'count';
}

// Path: receiveTab.infoBox
class Translations$receiveTab$infoBox$en {
  Translations$receiveTab$infoBox$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'IP:'
  String get ip => 'IP:';

  /// en: 'Port:'
  String get port => 'Port:';

  /// en: 'Device name:'
  String get alias => 'Device name:';
}

// Path: receiveTab.quickSave
class Translations$receiveTab$quickSave$en {
  Translations$receiveTab$quickSave$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Ask every time'
  String get off => 'Ask every time';

  /// en: 'Favorites only'
  String get favorites => 'Favorites only';

  /// en: 'All devices'
  String get on => 'All devices';
}

// Path: sendTab.mobile
class Translations$sendTab$mobile$en {
  Translations$sendTab$mobile$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Choose content'
  String get chooseContent => 'Choose content';

  /// en: 'Files, folders, photos, or text'
  String get contentHint => 'Files, folders, photos, or text';

  /// en: 'Receiving is off'
  String get receiverOff => 'Receiving is off';

  /// en: 'Stopping the receiver'
  String get stoppingReceiver => 'Stopping the receiver';

  /// en: 'You can change this once transfers and sharing have finished.'
  String get receiverInUse => 'You can change this once transfers and sharing have finished.';

  /// en: 'Receiving status changed. Check it and try again.'
  String get receiverChanged => 'Receiving status changed. Check it and try again.';

  /// en: 'Couldn’t confirm that receiving stopped.'
  String get receiverStopFailed => 'Couldn’t confirm that receiving stopped.';

  /// en: '{n} selected'
  String selected({required Object n}) => '${n} selected';

  /// en: 'Clear'
  String get clear => 'Clear';

  /// en: 'Selection cleared'
  String get cleared => 'Selection cleared';

  /// en: 'Undo'
  String get undo => 'Undo';

  /// en: 'Add a device'
  String get newDevice => 'Add a device';

  /// en: 'Send to'
  String get to => 'Send to';

  /// en: 'Send to {n} devices'
  String several({required Object n}) => 'Send to ${n} devices';

  /// en: 'Link'
  String get link => 'Link';

  /// en: 'Browse files'
  String get browse => 'Browse files';

  /// en: 'Select multiple files in the system file picker'
  String get browseHint => 'Select multiple files in the system file picker';

  /// en: 'Choose a folder'
  String get folder => 'Choose a folder';

  /// en: 'Include files in subfolders'
  String get folderHint => 'Include files in subfolders';

  /// en: 'This folder has no files to send.'
  String get emptyFolder => 'This folder has no files to send.';

  /// en: 'Receive files?'
  String get receive => 'Receive files?';
}

// Path: sendTab.selection
class Translations$sendTab$selection$en {
  Translations$sendTab$selection$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Ready to send'
  String get pending => 'Ready to send';

  /// en: 'Nothing selected yet'
  String get empty => 'Nothing selected yet';

  /// en: 'Press {shortcut} to paste files, images or text'
  String pasteHint({required Object shortcut}) => 'Press ${shortcut} to paste files, images or text';

  /// en: 'Remove from selection'
  String get remove => 'Remove from selection';

  /// en: 'Clear selection'
  String get clear => 'Clear selection';

  /// en: 'Selection'
  String get title => 'Selection';

  /// en: '{files} selected'
  String files({required Object files}) => '${files} selected';

  /// en: 'Size: {size}'
  String size({required Object size}) => 'Size: ${size}';
}

// Path: sendTab.picker
class Translations$sendTab$picker$en {
  Translations$sendTab$picker$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Camera'
  String get camera => 'Camera';

  /// en: 'Albums'
  String get albums => 'Albums';

  /// en: 'Images'
  String get images => 'Images';

  /// en: 'Audio'
  String get audio => 'Audio';

  /// en: 'Videos'
  String get videos => 'Videos';

  /// en: 'Other files'
  String get otherFiles => 'Other files';

  /// en: 'File'
  String get file => 'File';

  /// en: 'Folder'
  String get folder => 'Folder';

  /// en: 'Media'
  String get media => 'Media';

  /// en: 'Text'
  String get text => 'Text';

  /// en: 'App'
  String get app => 'App';

  /// en: 'Clipboard'
  String get clipboard => 'Clipboard';
}

// Path: sendTab.sendModes
class Translations$sendTab$sendModes$en {
  Translations$sendTab$sendModes$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Single recipient'
  String get single => 'Single recipient';

  /// en: 'Multiple recipients'
  String get multiple => 'Multiple recipients';

  /// en: 'Share via link'
  String get link => 'Share via link';
}

// Path: settingsTab.general
class Translations$settingsTab$general$en {
  Translations$settingsTab$general$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'General'
  String get title => 'General';

  /// en: 'Theme'
  String get brightness => 'Theme';

  late final Translations$settingsTab$general$brightnessOptions$en brightnessOptions = Translations$settingsTab$general$brightnessOptions$en.internal(
    _root,
  );

  /// en: 'Color'
  String get color => 'Color';

  late final Translations$settingsTab$general$colorOptions$en colorOptions = Translations$settingsTab$general$colorOptions$en.internal(_root);

  /// en: 'Language'
  String get language => 'Language';

  late final Translations$settingsTab$general$languageOptions$en languageOptions = Translations$settingsTab$general$languageOptions$en.internal(
    _root,
  );

  /// en: 'Save window position after quit'
  String get saveWindowPlacement => 'Save window position after quit';

  /// en: 'Remember window size and position'
  String get saveWindowPlacementWindows => 'Remember window size and position';

  /// en: 'Always on top'
  String get alwaysOnTop => 'Always on top';

  /// en: 'Not supported on Wayland'
  String get alwaysOnTopUnavailable => 'Not supported on Wayland';

  /// en: 'Minimize to the System Tray/Menu Bar when closing'
  String get minimizeToTray => 'Minimize to the System Tray/Menu Bar when closing';

  /// en: 'Autostart after login'
  String get launchAtStartup => 'Autostart after login';

  /// en: 'Autostart: Start hidden'
  String get launchMinimized => 'Autostart: Start hidden';

  /// en: 'Show Kaze in File Explorer menus'
  String get showInContextMenu => 'Show Kaze in File Explorer menus';

  /// en: 'Right-click files and choose Send to → Kaze. Right-click empty space in a folder to receive there.'
  String get contextMenuHint => 'Right-click files and choose Send to → Kaze. Right-click empty space in a folder to receive there.';

  /// en: 'Software rendering'
  String get softwareRendering => 'Software rendering';

  /// en: 'Use if the window stays blank, glitches or closes on start. Takes effect after a restart.'
  String get softwareRenderingDescription => 'Use if the window stays blank, glitches or closes on start. Takes effect after a restart.';

  /// en: 'Animations'
  String get animations => 'Animations';
}

// Path: settingsTab.receive
class Translations$settingsTab$receive$en {
  Translations$settingsTab$receive$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Receive'
  String get title => 'Receive';

  /// en: 'Quick Save'
  String get quickSave => _root.general.quickSave;

  /// en: 'Quick Save from favorites'
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;

  /// en: 'Require PIN'
  String get requirePin => _root.webSharePage.requirePin;

  /// en: 'Auto Finish'
  String get autoFinish => 'Auto Finish';

  /// en: 'Save to folder'
  String get destination => 'Save to folder';

  /// en: 'Downloads'
  String get downloads => 'Downloads';

  /// en: 'Save media to gallery'
  String get saveToGallery => 'Save media to gallery';

  /// en: 'Save to history'
  String get saveToHistory => 'Save to history';

  /// en: 'Verify checksums when receiving files'
  String get verifyChecksums => 'Verify checksums when receiving files';
}

// Path: settingsTab.send
class Translations$settingsTab$send$en {
  Translations$settingsTab$send$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Send'
  String get title => 'Send';

  /// en: 'Automatically accept requests in "Share via link" mode'
  String get shareViaLinkAutoAccept => 'Automatically accept requests in "Share via link" mode';

  /// en: 'Create checksums when sending files'
  String get createChecksums => 'Create checksums when sending files';
}

// Path: settingsTab.network
class Translations$settingsTab$network$en {
  Translations$settingsTab$network$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Network'
  String get title => 'Network';

  /// en: 'Restart the receiver to apply changes'
  String get needRestart => 'Restart the receiver to apply changes';

  /// en: 'File receiver'
  String get server => 'File receiver';

  /// en: 'Device name'
  String get alias => 'Device name';

  /// en: 'Device type'
  String get deviceType => 'Device type';

  late final Translations$settingsTab$network$deviceTypes$en deviceTypes = Translations$settingsTab$network$deviceTypes$en.internal(_root);

  /// en: 'Device model'
  String get deviceModel => 'Device model';

  /// en: 'Port'
  String get port => 'Port';

  /// en: 'Network'
  String get network => 'Network';

  late final Translations$settingsTab$network$networkOptions$en networkOptions = Translations$settingsTab$network$networkOptions$en.internal(_root);

  /// en: 'Discovery timeout (ms)'
  String get discoveryTimeout => 'Discovery timeout (ms)';

  /// en: 'Enter a positive whole number of milliseconds.'
  String get invalidTimeout => 'Enter a positive whole number of milliseconds.';

  /// en: 'Use system name'
  String get useSystemName => 'Use system name';

  /// en: 'Generate a device name'
  String get generateRandomAlias => 'Generate a device name';

  /// en: 'You might not be detected by other devices because you are using a custom port. (default: {defaultPort})'
  String portWarning({required Object defaultPort}) =>
      'You might not be detected by other devices because you are using a custom port. (default: ${defaultPort})';

  /// en: 'Encryption'
  String get encryption => 'Encryption';

  /// en: 'Multicast address'
  String get multicastGroup => 'Multicast address';

  /// en: 'You might not be detected by other devices because you are using a custom multicast address. (default: {defaultMulticast})'
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'You might not be detected by other devices because you are using a custom multicast address. (default: ${defaultMulticast})';
}

// Path: settingsTab.other
class Translations$settingsTab$other$en {
  Translations$settingsTab$other$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Other'
  String get title => 'Other';

  /// en: 'Support LocalSend'
  String get support => 'Support LocalSend';

  /// en: 'Donate'
  String get donate => 'Donate';

  /// en: 'Privacy Policy'
  String get privacyPolicy => 'Privacy Policy';

  /// en: 'Terms of Use'
  String get termsOfUse => 'Terms of Use';
}

// Path: troubleshootPage.firewall
class Translations$troubleshootPage$firewall$en {
  Translations$troubleshootPage$firewall$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Couldn’t complete this action. Check your permissions or review the firewall settings manually.'
  String get failed => 'Couldn’t complete this action. Check your permissions or review the firewall settings manually.';

  /// en: 'These rules allow incoming TCP and UDP connections on port {port} across network profiles. Windows will request administrator permission.'
  String confirm({required Object port}) =>
      'These rules allow incoming TCP and UDP connections on port ${port} across network profiles. Windows will request administrator permission.';

  /// en: 'Review firewall commands'
  String get preview => 'Review firewall commands';

  /// en: 'Can send but can’t receive'
  String get symptom => 'Can send but can’t receive';

  /// en: 'Check whether the firewall allows Kaze to receive TCP and UDP connections on port {port}.'
  String solution({required Object port}) => 'Check whether the firewall allows Kaze to receive TCP and UDP connections on port ${port}.';

  /// en: 'Open firewall settings'
  String get openFirewall => 'Open firewall settings';
}

// Path: troubleshootPage.noDiscovery
class Translations$troubleshootPage$noDiscovery$en {
  Translations$troubleshootPage$noDiscovery$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Can’t find a device'
  String get symptom => 'Can’t find a device';

  /// en: 'Connect both devices to the same local network. Compare the port, multicast address and encryption settings. You can also connect by IP address from the device list.'
  String get solution =>
      'Connect both devices to the same local network. Compare the port, multicast address and encryption settings. You can also connect by IP address from the device list.';
}

// Path: troubleshootPage.noConnection
class Translations$troubleshootPage$noConnection$en {
  Translations$troubleshootPage$noConnection$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Neither device can connect'
  String get symptom => 'Neither device can connect';

  /// en: 'Make sure receiving is on for both devices. Some guest networks isolate devices. Try a network that allows them to communicate.'
  String get solution =>
      'Make sure receiving is on for both devices. Some guest networks isolate devices. Try a network that allows them to communicate.';
}

// Path: receiveHistoryPage.entryActions
class Translations$receiveHistoryPage$entryActions$en {
  Translations$receiveHistoryPage$entryActions$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Open file'
  String get open => 'Open file';

  /// en: 'Show in folder'
  String get showInFolder => 'Show in folder';

  /// en: 'Information'
  String get info => 'Information';

  /// en: 'Delete from history'
  String get deleteFromHistory => 'Delete from history';
}

// Path: deviceDetailsPage.info
class Translations$deviceDetailsPage$info$en {
  Translations$deviceDetailsPage$info$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Name'
  String get name => 'Name';

  /// en: 'Version'
  String get version => 'Version';

  /// en: 'Protocol v{version}'
  String protocol({required Object version}) => 'Protocol v${version}';
}

// Path: deviceDetailsPage.channels
class Translations$deviceDetailsPage$channels$en {
  Translations$deviceDetailsPage$channels$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Connection details'
  String get title => 'Connection details';

  /// en: 'Copy address and port'
  String get copy => 'Copy address and port';

  /// en: 'Encrypted connection'
  String get encrypted => 'Encrypted connection';

  /// en: 'Unencrypted connection'
  String get unencrypted => 'Unencrypted connection';

  /// en: 'Some addresses are unencrypted'
  String get mixed => 'Some addresses are unencrypted';

  /// en: 'No local address available'
  String get unavailable => 'No local address available';

  /// en: 'You'
  String get you => 'You';

  /// en: 'From this device'
  String get outgoing => 'From this device';

  /// en: 'From the other device'
  String get incoming => 'From the other device';

  /// en: 'Couldn’t connect to any address'
  String get unreachable => 'Couldn’t connect to any address';

  /// en: 'Works'
  String get works => 'Works';

  /// en: 'Not tested'
  String get notTested => 'Not tested';

  /// en: 'Failed'
  String get failed => 'Failed';

  /// en: 'Not seen'
  String get notSeen => 'Not seen';
}

// Path: deviceDetailsPage.logs
class Translations$deviceDetailsPage$logs$en {
  Translations$deviceDetailsPage$logs$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Connection history'
  String get title => 'Connection history';

  /// en: 'No connections recorded yet.'
  String get empty => 'No connections recorded yet.';

  /// en: 'Refresh history'
  String get refresh => 'Refresh history';

  /// en: 'Copy connection history'
  String get copy => 'Copy connection history';

  /// en: 'Reached via {protocol} ({host})'
  String outbound({required Object protocol, required Object host}) => 'Reached via ${protocol} (${host})';

  /// en: 'Could not reach via {protocol} ({host}): {error}'
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Could not reach via ${protocol} (${host}): ${error}';

  /// en: 'Reached us via {protocol} ({host})'
  String inbound({required Object protocol, required Object host}) => 'Reached us via ${protocol} (${host})';

  /// en: 'Announcement heard ({host})'
  String multicastInbound({required Object host}) => 'Announcement heard (${host})';
}

// Path: progressPage.total
class Translations$progressPage$total$en {
  Translations$progressPage$total$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final Translations$progressPage$total$title$en title = Translations$progressPage$total$title$en.internal(_root);

  /// en: 'Files: {curr} / {n}'
  String count({required Object curr, required Object n}) => 'Files: ${curr} / ${n}';

  /// en: 'Size: {curr} / {n}'
  String size({required Object curr, required Object n}) => 'Size: ${curr} / ${n}';

  /// en: 'Speed: {speed}/s'
  String speed({required Object speed}) => 'Speed: ${speed}/s';
}

// Path: progressPage.remainingTime
class Translations$progressPage$remainingTime$en {
  Translations$progressPage$remainingTime$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: '(other) {{m}m}'
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    m,
    other: '${m}m',
  );

  /// en: '(other) {{h}h}'
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    h,
    other: '${h}h',
  );

  /// en: '{m}:{ss}'
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';

  /// en: '(other) {{h}h} (other) {{m}m}'
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class Translations$whatsNewPage$changes$en {
  Translations$whatsNewPage$changes$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final Translations$whatsNewPage$changes$v1_18_0$en v1_18_0 = Translations$whatsNewPage$changes$v1_18_0$en.internal(_root);
}

// Path: dialogs.addFile
class Translations$dialogs$addFile$en {
  Translations$dialogs$addFile$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Add to selection'
  String get title => 'Add to selection';

  /// en: 'What do you want to add?'
  String get content => 'What do you want to add?';
}

// Path: dialogs.openFile
class Translations$dialogs$openFile$en {
  Translations$dialogs$openFile$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Open file'
  String get title => 'Open file';

  /// en: 'Do you want to open the received file?'
  String get content => 'Do you want to open the received file?';
}

// Path: dialogs.addressInput
class Translations$dialogs$addressInput$en {
  Translations$dialogs$addressInput$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Connect to a device'
  String get title => 'Connect to a device';

  /// en: 'Hashtag'
  String get hashtag => 'Hashtag';

  /// en: 'IP Address'
  String get ip => 'IP Address';

  /// en: 'Recently used: '
  String get recentlyUsed => 'Recently used: ';
}

// Path: dialogs.cancelSession
class Translations$dialogs$cancelSession$en {
  Translations$dialogs$cancelSession$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Stop this transfer?'
  String get title => 'Stop this transfer?';

  /// en: 'Files that haven’t finished transferring will need to be sent again.'
  String get content => 'Files that haven’t finished transferring will need to be sent again.';
}

// Path: dialogs.cannotOpenFile
class Translations$dialogs$cannotOpenFile$en {
  Translations$dialogs$cannotOpenFile$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Cannot open file'
  String get title => 'Cannot open file';

  /// en: 'Check whether “{file}” was moved, renamed, or deleted.'
  String content({required Object file}) => 'Check whether “${file}” was moved, renamed, or deleted.';
}

// Path: dialogs.encryptionDisabledNotice
class Translations$dialogs$encryptionDisabledNotice$en {
  Translations$dialogs$encryptionDisabledNotice$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Encryption disabled'
  String get title => 'Encryption disabled';

  /// en: 'With encryption off, transfers use unencrypted HTTP.'
  String get content => 'With encryption off, transfers use unencrypted HTTP.';
}

// Path: dialogs.errorDialog
class Translations$dialogs$errorDialog$en {
  Translations$dialogs$errorDialog$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Error'
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class Translations$dialogs$favoriteDialog$en {
  Translations$dialogs$favoriteDialog$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Favorites'
  String get title => 'Favorites';

  /// en: 'No favorite devices yet.'
  String get noFavorites => 'No favorite devices yet.';

  /// en: 'Add'
  String get addFavorite => 'Add';
}

// Path: dialogs.favoriteDeleteDialog
class Translations$dialogs$favoriteDeleteDialog$en {
  Translations$dialogs$favoriteDeleteDialog$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Remove from favorites'
  String get title => 'Remove from favorites';

  /// en: 'Remove “{name}” from favorites?'
  String content({required Object name}) => 'Remove “${name}” from favorites?';
}

// Path: dialogs.favoriteEditDialog
class Translations$dialogs$favoriteEditDialog$en {
  Translations$dialogs$favoriteEditDialog$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'This device is already in favorites. Save to update its details.'
  String get alreadySaved => 'This device is already in favorites. Save to update its details.';

  /// en: 'Add to favorites'
  String get titleAdd => 'Add to favorites';

  /// en: 'Edit favorite'
  String get titleEdit => 'Edit favorite';

  /// en: 'Device name'
  String get name => 'Device name';

  /// en: '(auto)'
  String get auto => '(auto)';

  /// en: 'IP Address'
  String get ip => 'IP Address';

  /// en: 'Port'
  String get port => 'Port';

  /// en: 'Enter a whole number between 1 and 65535.'
  String get invalidPort => 'Enter a whole number between 1 and 65535.';
}

// Path: dialogs.fileInfo
class Translations$dialogs$fileInfo$en {
  Translations$dialogs$fileInfo$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'File information'
  String get title => 'File information';

  /// en: 'File name:'
  String get fileName => 'File name:';

  /// en: 'Path:'
  String get path => 'Path:';

  /// en: 'Size:'
  String get size => 'Size:';

  /// en: 'Sender:'
  String get sender => 'Sender:';

  /// en: 'Time:'
  String get time => 'Time:';
}

// Path: dialogs.fileNameInput
class Translations$dialogs$fileNameInput$en {
  Translations$dialogs$fileNameInput$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Rename file'
  String get title => 'Rename file';

  /// en: 'Original: {original}'
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class Translations$dialogs$historyClearDialog$en {
  Translations$dialogs$historyClearDialog$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Clear history'
  String get title => 'Clear history';

  /// en: 'Do you really want to delete the entire history?'
  String get content => 'Do you really want to delete the entire history?';
}

// Path: dialogs.localNetworkUnauthorized
class Translations$dialogs$localNetworkUnauthorized$en {
  Translations$dialogs$localNetworkUnauthorized$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Couldn’t open settings. Check Kaze’s permissions manually.'
  String get openFailed => 'Couldn’t open settings. Check Kaze’s permissions manually.';

  /// en: 'Allow local network access'
  String get title => 'Allow local network access';

  /// en: 'To find nearby devices and transfer files, allow Kaze to access your local network in system settings.'
  String get description => 'To find nearby devices and transfer files, allow Kaze to access your local network in system settings.';

  /// en: 'Open settings'
  String get gotoSettings => 'Open settings';
}

// Path: dialogs.messageInput
class Translations$dialogs$messageInput$en {
  Translations$dialogs$messageInput$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Type message'
  String get title => 'Type message';

  /// en: 'Multiline'
  String get multiline => 'Multiline';
}

// Path: dialogs.noFiles
class Translations$dialogs$noFiles$en {
  Translations$dialogs$noFiles$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'No files selected'
  String get title => 'No files selected';

  /// en: 'Please select at least one file.'
  String get content => 'Please select at least one file.';
}

// Path: dialogs.noPermission
class Translations$dialogs$noPermission$en {
  Translations$dialogs$noPermission$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'No permission'
  String get title => 'No permission';

  /// en: 'Access denied. Check Kaze’s permissions in Settings.'
  String get content => 'Access denied. Check Kaze’s permissions in Settings.';
}

// Path: dialogs.notAvailableOnPlatform
class Translations$dialogs$notAvailableOnPlatform$en {
  Translations$dialogs$notAvailableOnPlatform$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Not available'
  String get title => 'Not available';

  /// en: 'This feature is only available on:'
  String get content => 'This feature is only available on:';
}

// Path: dialogs.qr
class Translations$dialogs$qr$en {
  Translations$dialogs$qr$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'QR Code'
  String get title => 'QR Code';
}

// Path: dialogs.quickActions
class Translations$dialogs$quickActions$en {
  Translations$dialogs$quickActions$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Batch rename'
  String get title => 'Batch rename';

  /// en: 'Numbers'
  String get counter => 'Numbers';

  /// en: 'Name prefix'
  String get prefix => 'Name prefix';

  /// en: 'Add leading zeros'
  String get padZero => 'Add leading zeros';

  /// en: 'Sort by name first'
  String get sortBeforeCount => 'Sort by name first';

  /// en: 'Random'
  String get random => 'Random';
}

// Path: dialogs.quickSaveNotice
class Translations$dialogs$quickSaveNotice$en {
  Translations$dialogs$quickSaveNotice$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Quick Save'
  String get title => _root.general.quickSave;

  /// en: 'Anyone on this network can send you files without asking first.'
  String get content => 'Anyone on this network can send you files without asking first.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class Translations$dialogs$quickSaveFromFavoritesNotice$en {
  Translations$dialogs$quickSaveFromFavoritesNotice$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Quick Save from favorites'
  String get title => _root.general.quickSaveFromFavorites;

  List<String> get content => [
    'Kaze will automatically accept files from devices in your favorites.',
  ];
}

// Path: dialogs.pin
class Translations$dialogs$pin$en {
  Translations$dialogs$pin$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Anyone opening the download link will need this PIN.'
  String get webHint => 'Anyone opening the download link will need this PIN.';

  /// en: 'Senders will need this PIN to send files to this device.'
  String get receiveHint => 'Senders will need this PIN to send files to this device.';

  /// en: 'PIN'
  String get field => 'PIN';

  /// en: 'Incorrect PIN. Try again.'
  String get retry => 'Incorrect PIN. Try again.';

  /// en: 'Set PIN'
  String get setTitle => 'Set PIN';

  /// en: 'Enter PIN'
  String get title => 'Enter PIN';
}

// Path: dialogs.sendModeHelp
class Translations$dialogs$sendModeHelp$en {
  Translations$dialogs$sendModeHelp$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Send modes'
  String get title => 'Send modes';

  /// en: 'Send to one device and clear the selection when the transfer finishes.'
  String get single => 'Send to one device and clear the selection when the transfer finishes.';

  /// en: 'Keep the selection so you can send it to more devices.'
  String get multiple => 'Keep the selection so you can send it to more devices.';

  /// en: 'Share a link so someone on the same network can download the selected files in a browser.'
  String get link => 'Share a link so someone on the same network can download the selected files in a browser.';
}

// Path: dialogs.zoom
class Translations$dialogs$zoom$en {
  Translations$dialogs$zoom$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Enlarge link'
  String get title => 'Enlarge link';
}

// Path: settingsTab.general.brightnessOptions
class Translations$settingsTab$general$brightnessOptions$en {
  Translations$settingsTab$general$brightnessOptions$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'System'
  String get system => 'System';

  /// en: 'Dark'
  String get dark => 'Dark';

  /// en: 'Light'
  String get light => 'Light';
}

// Path: settingsTab.general.colorOptions
class Translations$settingsTab$general$colorOptions$en {
  Translations$settingsTab$general$colorOptions$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'System'
  String get system => 'System';

  /// en: 'OLED'
  String get oled => 'OLED';

  /// en: 'Custom'
  String get custom => 'Custom';
}

// Path: settingsTab.general.languageOptions
class Translations$settingsTab$general$languageOptions$en {
  Translations$settingsTab$general$languageOptions$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'System'
  String get system => 'System';

  /// en: 'Search languages'
  String get search => 'Search languages';

  /// en: 'No matching languages'
  String get noResults => 'No matching languages';
}

// Path: settingsTab.network.deviceTypes
class Translations$settingsTab$network$deviceTypes$en {
  Translations$settingsTab$network$deviceTypes$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Mobile'
  String get mobile => 'Mobile';

  /// en: 'Computer'
  String get desktop => 'Computer';

  /// en: 'Browser'
  String get web => 'Browser';

  /// en: 'Command line'
  String get headless => 'Command line';

  /// en: 'Server'
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class Translations$settingsTab$network$networkOptions$en {
  Translations$settingsTab$network$networkOptions$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'All'
  String get all => 'All';

  /// en: 'Filtered'
  String get filtered => 'Filtered';
}

// Path: progressPage.total.title
class Translations$progressPage$total$title$en {
  Translations$progressPage$total$title$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// en: 'Total progress ({time})'
  String sending({required Object time}) => 'Total progress (${time})';

  /// en: 'Finished with error'
  String get finishedError => 'Finished with error';

  /// en: 'Canceled by sender'
  String get canceledSender => 'Canceled by sender';

  /// en: 'Canceled by receiver'
  String get canceledReceiver => 'Canceled by receiver';
}

// Path: whatsNewPage.changes.v1_18_0
class Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  Translations$whatsNewPage$changes$v1_18_0$en.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Encryption no longer slows down transfers. It has been re-enabled on this device if you turned it off before.',
    'Requests from favorites are now accepted automatically. This is turned on by default and can be disabled in the settings.',
    'On Android, transfers continue while the app is in the background or the screen is off. On iOS, the app must still stay in the foreground.',
  ];
}
