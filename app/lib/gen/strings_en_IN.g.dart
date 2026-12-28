///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';

import 'strings.g.dart';

// Path: <root>
class TranslationsEnIn extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEnIn({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.enIn,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <en-IN>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsEnIn _root = this; // ignore: unused_field

  @override
  TranslationsEnIn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEnIn(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$en_IN safety = _Translations$safety$en_IN._(_root);
  @override
  late final _Translations$failures$en_IN failures = _Translations$failures$en_IN._(_root);
  @override
  late final _Translations$general$en_IN general = _Translations$general$en_IN._(_root);
  @override
  late final _Translations$receiveTab$en_IN receiveTab = _Translations$receiveTab$en_IN._(_root);
  @override
  late final _Translations$favoriteDevices$en_IN favoriteDevices = _Translations$favoriteDevices$en_IN._(_root);
  @override
  late final _Translations$sendTab$en_IN sendTab = _Translations$sendTab$en_IN._(_root);
  @override
  late final _Translations$settingsTab$en_IN settingsTab = _Translations$settingsTab$en_IN._(_root);
  @override
  late final _Translations$troubleshootPage$en_IN troubleshootPage = _Translations$troubleshootPage$en_IN._(_root);
  @override
  late final _Translations$networkInterfacesPage$en_IN networkInterfacesPage = _Translations$networkInterfacesPage$en_IN._(_root);
  @override
  late final _Translations$receiveHistoryPage$en_IN receiveHistoryPage = _Translations$receiveHistoryPage$en_IN._(_root);
  @override
  late final _Translations$apkPickerPage$en_IN apkPickerPage = _Translations$apkPickerPage$en_IN._(_root);
  @override
  late final _Translations$deviceDetailsPage$en_IN deviceDetailsPage = _Translations$deviceDetailsPage$en_IN._(_root);
  @override
  late final _Translations$verifyPage$en_IN verifyPage = _Translations$verifyPage$en_IN._(_root);
  @override
  late final _Translations$receivePage$en_IN receivePage = _Translations$receivePage$en_IN._(_root);
  @override
  late final _Translations$receiveOptionsPage$en_IN receiveOptionsPage = _Translations$receiveOptionsPage$en_IN._(_root);
  @override
  late final _Translations$sendPage$en_IN sendPage = _Translations$sendPage$en_IN._(_root);
  @override
  late final _Translations$progressPage$en_IN progressPage = _Translations$progressPage$en_IN._(_root);
  @override
  late final _Translations$webSharePage$en_IN webSharePage = _Translations$webSharePage$en_IN._(_root);
  @override
  late final _Translations$webReceivePage$en_IN webReceivePage = _Translations$webReceivePage$en_IN._(_root);
  @override
  late final _Translations$aboutPage$en_IN aboutPage = _Translations$aboutPage$en_IN._(_root);
  @override
  late final _Translations$donationPage$en_IN donationPage = _Translations$donationPage$en_IN._(_root);
  @override
  late final _Translations$diagnostics$en_IN diagnostics = _Translations$diagnostics$en_IN._(_root);
  @override
  late final _Translations$changelogPage$en_IN changelogPage = _Translations$changelogPage$en_IN._(_root);
  @override
  late final _Translations$whatsNewPage$en_IN whatsNewPage = _Translations$whatsNewPage$en_IN._(_root);
  @override
  late final _Translations$aliasGenerator$en_IN aliasGenerator = _Translations$aliasGenerator$en_IN._(_root);
  @override
  late final _Translations$dialogs$en_IN dialogs = _Translations$dialogs$en_IN._(_root);
  @override
  late final _Translations$sanitization$en_IN sanitization = _Translations$sanitization$en_IN._(_root);
  @override
  late final _Translations$tray$en_IN tray = _Translations$tray$en_IN._(_root);
  @override
  late final _Translations$web$en_IN web = _Translations$web$en_IN._(_root);
  @override
  late final _Translations$assetPicker$en_IN assetPicker = _Translations$assetPicker$en_IN._(_root);
}

// Path: safety
class _Translations$safety$en_IN extends Translations$safety$en {
  _Translations$safety$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Unverified device';
  @override
  String get review => 'Check the source before accepting';
  @override
  String get manual => 'Open from your file manager';
  @override
  String get manualHint => 'Kaze saved this file but won’t launch it. Check its name and source before opening it.';
}

// Path: failures
class _Translations$failures$en_IN extends Translations$failures$en {
  _Translations$failures$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Couldn’t update the history. Try again.';
  @override
  String get deviceName => 'Couldn’t get the device name. Enter a name or generate one.';
  @override
  String get setting => 'Couldn’t save this setting. Try again.';
  @override
  String get pinLimit => 'Ask the recipient to check the PIN and restart receiving before sending again.';
  @override
  String get clipboardRead => 'Couldn’t read the clipboard. Copy the item again and retry.';
  @override
  String get clipboardWrite => 'Couldn\'t update the clipboard';
  @override
  String get clipboardWriteHint => 'Received in Kaze. Copy it from the transfer instead.';
  @override
  String get clipboardRevoked => 'Clipboard sync is off for this device. Start a new transfer to send normally.';
  @override
  String get clipboardMissing => 'A copied file is no longer available. Copy it again.';
  @override
  String get unreachable => 'Can’t reach the receiving device';
  @override
  String get unreachableHint => 'Connect both devices to the same network. Open Kaze on the other device and turn on receiving.';
  @override
  String get address => 'Can’t reach this device';
  @override
  String get addressHint => 'Check the address and port, and make sure the other device is ready to receive.';
  @override
  String get localAddress => 'This address belongs to this device';
  @override
  String get localAddressHint => 'Enter the address of the device you want to connect to.';
  @override
  String get identity => 'Couldn’t verify this device';
  @override
  String get identityHint => 'Check the device details with the other person, then select the device again.';
  @override
  String get timeout => 'Connection timed out';
  @override
  String get timeoutHint => 'Check the connection on both devices and try again.';
  @override
  String get interrupted => 'Transfer interrupted';
  @override
  String get interruptedHint => 'Check which files arrived. After reconnecting, the sender can resend the missing files.';
  @override
  String get busy => 'The last transfer is still ending';
  @override
  String get busyHint => 'Try again in a moment.';
  @override
  String get expired => 'Request expired';
  @override
  String get expiredHint => 'Ask the sender to send the files again.';
  @override
  String get checksum => 'File verification failed';
  @override
  String get checksumHint => 'The received data didn’t match the original file. Try the transfer again.';
  @override
  String get storage => 'Not enough storage';
  @override
  String get storageHint => 'Free up space or choose another folder, then ask the sender to resend the missing files.';
  @override
  String get save => 'Couldn’t save the file';
  @override
  String get saveHint => 'Check the destination folder and write access, then ask the sender to try again.';
  @override
  String get unreadable => 'Can’t read the file';
  @override
  String get unreadableHint => 'Check that the file is still there and select it again.';
  @override
  String get send => 'Couldn’t finish sending';
  @override
  String get sendHint => 'Check the selected files and the receiving device, then try again.';
  @override
  String get receive => 'Couldn’t finish receiving';
  @override
  String get receiveHint => 'Check the destination folder and the network, then ask the sender to try again.';
  @override
  String get notSent => 'Not sent';
  @override
  String get notReceived => 'Not received';
  @override
  String get unconfirmed => 'Couldn’t confirm delivery';
  @override
  String get unconfirmedHint => 'Check the receiving device for the files before sending them again.';
  @override
  String get startup => 'Kaze couldn’t start';
  @override
  String get startupHint => 'Close Kaze and open it again.';
  @override
  String get receiver => 'Couldn’t start receiving. Check your network and port settings and try again.';
  @override
  String get folder => 'Couldn’t open the folder. Check that it’s still there.';
  @override
  String get gallery => 'Couldn’t open your photos. Open your gallery app to see the saved items.';
  @override
  String get destination => 'Can’t save to this folder. Choose another one.';
  @override
  String get copy => 'Couldn’t copy to the clipboard. Try again.';
  @override
  String get openLink => 'Couldn’t open the link. Check the address or copy it into your browser.';
  @override
  String get logs => 'Couldn’t load connection history';
  @override
  String get refreshLogs => 'Couldn’t refresh. Showing the previous records.';
  @override
  String get shareLink => 'Check your network and make sure receiving is on, then try again.';
  @override
  String get share => 'Couldn’t share these items. Select the files or device again.';
  @override
  String get favorite => 'Couldn’t update favourites. Try again.';
  @override
  String get nickname => 'Couldn’t save the nickname. Try again.';
  @override
  String get summary => 'Transfer incomplete';
}

// Path: general
class _Translations$general$en_IN extends Translations$general$en {
  _Translations$general$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Accept';
  @override
  String get accepted => 'Accepted';
  @override
  String get add => 'Add';
  @override
  String get advanced => 'Advanced';
  @override
  String get cancel => 'Cancel';
  @override
  String get close => 'Close';
  @override
  String get confirm => 'Confirm';
  @override
  String get continueStr => 'Continue';
  @override
  String get copy => 'Copy';
  @override
  String get copiedToClipboard => 'Copied to Clipboard';
  @override
  String get decline => 'Decline';
  @override
  String get done => 'Done';
  @override
  String get delete => 'Delete';
  @override
  String get edit => 'Edit';
  @override
  String get error => 'Error';
  @override
  String get example => 'Example';
  @override
  String get files => 'Files';
  @override
  String get finished => 'Finished';
  @override
  String get hide => 'Hide';
  @override
  String get off => 'Off';
  @override
  String get offline => 'Offline';
  @override
  String get on => 'On';
  @override
  String get online => 'Online';
  @override
  String get open => 'Open';
  @override
  String get queue => 'Queue';
  @override
  String get quickSave => 'Quick Save';
  @override
  String get quickSaveFromFavorites => 'Quick Save from favourites';
  @override
  String get renamed => 'Renamed';
  @override
  String get reset => 'Undo changes';
  @override
  String get restart => 'Restart';
  @override
  String get settings => 'Settings';
  @override
  String get skipped => 'Skipped';
  @override
  String get start => 'Start';
  @override
  String get stop => 'Stop';
  @override
  String get save => 'Save';
  @override
  String get unchanged => 'Unchanged';
  @override
  String get unknown => 'Unknown';
  @override
  String get noItemInClipboard => 'No items in Clipboard.';
}

// Path: receiveTab
class _Translations$receiveTab$en_IN extends Translations$receiveTab$en {
  _Translations$receiveTab$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Receive';
  @override
  late final _Translations$receiveTab$infoBox$en_IN infoBox = _Translations$receiveTab$infoBox$en_IN._(_root);
  @override
  late final _Translations$receiveTab$quickSave$en_IN quickSave = _Translations$receiveTab$quickSave$en_IN._(_root);
  @override
  String get link => 'Receive via link';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$en_IN extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favourites';
  @override
  String get other => 'Other devices';
  @override
  String get missing => 'Not found';
  @override
  String offlineGroup({required Object n}) => 'Unavailable favourites (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Couldn’t connect to ${n} devices';
  @override
  String get reconnect => 'Reconnect';
  @override
  String get refresh => 'Refresh unavailable favourites';
  @override
  String get remembered => 'This device will be selected again when it reconnects';
  @override
  String get connect => 'Connect';
  @override
  String get save => 'Also add to favourites';
  @override
  String get update => 'Update and select';
  @override
  String get removeFavorite => 'Remove from favourites';
  @override
  String get ipRequired => 'Enter an IP address.';
  @override
  String get sticky => 'When reconnecting, Kaze checks that it’s the same device even if the address has changed.';
  @override
  String get fullAddress => 'Enter the full IP address';
  @override
  String get shortAddress => 'Enter only the last octet';
  @override
  String get editAddress => 'Edit address';
  @override
  String get saveAndSelect => 'Save and select';
  @override
  String get check => 'Review device';
  @override
  String get checkHint => 'Check the name and address before adding this device to your favourites.';
  @override
  String get updateHint => 'This device is already in your favourites. Updating the address keeps the device’s nickname.';
}

// Path: sendTab
class _Translations$sendTab$en_IN extends Translations$sendTab$en {
  _Translations$sendTab$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Not enough space to add these items. Free up space on this device and try again.';
  @override
  String get readFailed => 'Couldn’t read the selected items. Check that they’re still available and select them again.';
  @override
  String get mediaFailed => 'Couldn’t open the photo library. Try again or choose a file.';
  @override
  late final _Translations$sendTab$mobile$en_IN mobile = _Translations$sendTab$mobile$en_IN._(_root);
  @override
  String get ready => 'Ready to receive';
  @override
  String get startingReceiver => 'Starting receiver';
  @override
  String get replaceContent => 'Replace selection';
  @override
  String get dropToReplace => 'Drop to replace the current selection';
  @override
  String get noDevices => 'No nearby devices';
  @override
  String get chooseDevice => 'Choose a device';
  @override
  String get connectByIp => 'Connect by IP';
  @override
  String get preparingShare => 'Preparing shared items';
  @override
  String get connecting => 'Connecting to device';
  @override
  String get scanning => 'Looking for nearby devices…';
  @override
  String get discoveryHint => 'Open Kaze on both devices and connect them to the same network.';
  @override
  String sendTo({required Object device}) => 'Send to ${device}';
  @override
  String get ipSuffix => 'Last octet';
  @override
  String get dropHere => 'Drop files or folders here';
  @override
  String get selectFiles => 'Select files';
  @override
  String get receiveHere => 'Receive next batch here';
  @override
  String get currentBatch => 'Last received';
  @override
  String get nextBatch => 'The next batch will be saved to';
  @override
  String get restoreFolder => 'Use default folder';
  @override
  String get invalidFolder => 'Choose one existing folder for the next transfer.';
  @override
  String get shareFailed => 'Some shared files could not be opened. Select them again in Kaze.';
  @override
  String get pickerFailed => 'Couldn\'t open the system picker. Try sharing the files to Kaze from your file manager.';
  @override
  String get unreadableSelection => 'Some selected files couldn\'t be read. Select them again.';
  @override
  String get cameraFailed => 'Could not take a photo. Try again or choose one from Albums.';
  @override
  String get transfers => 'Transfers';
  @override
  String get chooseContent => 'Choose what to send';
  @override
  String get transfer => 'Transfer';
  @override
  String get attribution => 'Cedarflake maintains Kaze independently. It is based on LocalSend.';
  @override
  String get title => 'Send';
  @override
  late final _Translations$sendTab$selection$en_IN selection = _Translations$sendTab$selection$en_IN._(_root);
  @override
  late final _Translations$sendTab$picker$en_IN picker = _Translations$sendTab$picker$en_IN._(_root);
  @override
  String get shareIntentInfo => 'You can also use the "Share" feature of your mobile device to select files more easily.';
  @override
  String get nearbyDevices => 'Nearby devices';
  @override
  String get thisDevice => 'This Device';
  @override
  String get scan => 'Search devices';
  @override
  String get manualSending => 'Send manually';
  @override
  String get sendMode => 'Send mode';
  @override
  late final _Translations$sendTab$sendModes$en_IN sendModes = _Translations$sendTab$sendModes$en_IN._(_root);
  @override
  String get sendModeHelp => 'Explanation';
  @override
  String get help => 'Check that both devices are on the same network.';
  @override
  String get placeItems => 'Place items to share.';
}

// Path: settingsTab
class _Translations$settingsTab$en_IN extends Translations$settingsTab$en {
  _Translations$settingsTab$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Settings';
  @override
  late final _Translations$settingsTab$general$en_IN general = _Translations$settingsTab$general$en_IN._(_root);
  @override
  late final _Translations$settingsTab$receive$en_IN receive = _Translations$settingsTab$receive$en_IN._(_root);
  @override
  late final _Translations$settingsTab$send$en_IN send = _Translations$settingsTab$send$en_IN._(_root);
  @override
  late final _Translations$settingsTab$network$en_IN network = _Translations$settingsTab$network$en_IN._(_root);
  @override
  late final _Translations$settingsTab$other$en_IN other = _Translations$settingsTab$other$en_IN._(_root);
  @override
  String get advancedSettings => 'Advanced settings';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$en_IN extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Troubleshoot';
  @override
  String get subTitle => 'Compare these settings on both devices.';
  @override
  String get solution => 'Solution:';
  @override
  String get fixButton => 'Allow incoming connections';
  @override
  late final _Translations$troubleshootPage$firewall$en_IN firewall = _Translations$troubleshootPage$firewall$en_IN._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$en_IN noDiscovery = _Translations$troubleshootPage$noDiscovery$en_IN._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$en_IN noConnection = _Translations$troubleshootPage$noConnection$en_IN._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$en_IN extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Network Interfaces';
  @override
  String get info => 'Kaze uses all available networks by default. Choose which ones to exclude, then restart the receiver to apply your changes.';
  @override
  String get preview => 'Preview';
  @override
  String get whitelist => 'Whitelist';
  @override
  String get blacklist => 'Blacklist';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$en_IN extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Partially completed';
  @override
  String get timedOut => 'Timed out';
  @override
  String get declined => 'Declined';
  @override
  String get withdrawn => 'Withdrawn';
  @override
  String get canceled => 'Cancelled';
  @override
  String get failed => 'Failed';
  @override
  String get clipboardFile => 'Clipboard file';
  @override
  String get clipboardExpired => 'Clipboard file expired';
  @override
  String get earlier => 'Earlier records';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: '1 item',
    other: '${n} items',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: '1 transfer',
    other: '${n} transfers',
  );
  @override
  String get title => 'History';
  @override
  String get openFolder => 'Open folder';
  @override
  String get deleteHistory => 'Delete history';
  @override
  String get empty => 'No transfers yet';
  @override
  String get hint => 'Sent and received files and messages will appear here.';
  @override
  String get disabledHint => 'Turn on “Save to history” in Settings to keep a record of new transfers.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$en_IN entryActions = _Translations$receiveHistoryPage$entryActions$en_IN._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$en_IN extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Apps (APK)';
  @override
  String get excludeSystemApps => 'Exclude system apps';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Exclude non-launchable apps';
  @override
  String get filters => 'Filter apps';
  @override
  String get noResults => 'No matching apps';
  @override
  String get loadFailed => 'Couldn\'t load apps';
  @override
  String apps({required Object n}) => '${n} Apps';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$en_IN extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Sync clipboard';
  @override
  String get clipboardSyncHint =>
      'When sync is on for both devices, sending from Clipboard replaces the other device’s clipboard contents. Kaze keeps the files for 24 hours.';
  @override
  String get clipboardNotSaved => 'Couldn’t save this setting. Sync is off.';
  @override
  String get clipboardRevokePending => 'Sync is off for now. Retry saving before restarting Kaze.';
  @override
  String get clipboardUnavailable => 'Requires a verified encrypted connection.';
  @override
  String get title => 'Device Details';
  @override
  String get nickname => 'Nickname';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Only visible on this device. Leave blank to use the device name.';
  @override
  String get favorite => 'Favourite';
  @override
  String get verify => 'Verify device identity';
  @override
  String get verifyHint => 'Check that the icons or fingerprints match on both devices.';
  @override
  late final _Translations$deviceDetailsPage$info$en_IN info = _Translations$deviceDetailsPage$info$en_IN._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$en_IN channels = _Translations$deviceDetailsPage$channels$en_IN._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$en_IN logs = _Translations$deviceDetailsPage$logs$en_IN._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$en_IN extends Translations$verifyPage$en {
  _Translations$verifyPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verify';
  @override
  String get icons => 'Icons';
  @override
  String get text => 'Text';
  @override
  String get question => 'Does it look the same on the other device?';
}

// Path: receivePage
class _Translations$receivePage$en_IN extends Translations$receivePage$en {
  _Translations$receivePage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Couldn’t confirm receipt. Restart the file receiver and ask the sender to try again.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: 'wants to send you a file',
    other: 'wants to send you ${n} files',
  );
  @override
  String get subTitleMessage => 'sent you a message:';
  @override
  String get subTitleLink => 'sent you a link:';
  @override
  String get canceled => 'The sender has cancelled the request.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$en_IN extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Won’t receive';
  @override
  String selected({required Object selected, required Object total}) => '${selected} of ${total} selected';
  @override
  String get title => 'Receive options';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'App folder';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Turned off automatically because there are folders.';
}

// Path: sendPage
class _Translations$sendPage$en_IN extends Translations$sendPage$en {
  _Translations$sendPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Calculating checksum (${curr} / ${n})';
  @override
  String get waiting => 'Waiting for the recipient';
  @override
  String get rejected => 'The recipient has rejected the request.';
  @override
  String get tooManyAttempts => 'Too many PIN attempts';
  @override
  String get busy => 'The recipient is busy with another request.';
}

// Path: progressPage
class _Translations$progressPage$en_IN extends Translations$progressPage$en {
  _Translations$progressPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Files received';
  @override
  String get sent => 'Files sent';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: '1 file',
    other: '${n} files',
  );
  @override
  String get retry => 'Retry';
  @override
  String get titleSending => 'Sending files';
  @override
  String get titleReceiving => 'Receiving files';
  @override
  String get savedToGallery => 'Saved in Photos';
  @override
  late final _Translations$progressPage$total$en_IN total = _Translations$progressPage$total$en_IN._(_root);
  @override
  late final _Translations$progressPage$remainingTime$en_IN remainingTime = _Translations$progressPage$remainingTime$en_IN._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$en_IN extends Translations$webSharePage$en {
  _Translations$webSharePage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Share via link';
  @override
  String get loading => 'Preparing the download link';
  @override
  String get stopping => 'Stopping link sharing';
  @override
  String get error => 'Couldn’t prepare the download link';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    n,
    one: 'Open this link in your browser',
    other: 'Open one of these links in your browser',
  );
  @override
  String get requests => 'Requests';
  @override
  String get noRequests => 'No requests yet.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Automatically accept requests';
  @override
  String get requirePin => 'Require PIN';
  @override
  String pinHint({required Object pin}) => 'The PIN is "${pin}"';
  @override
  String get encryptionHint => 'Kaze uses a self-signed certificate. Your browser may ask you to confirm it.';
  @override
  String pendingRequests({required Object n}) => 'Pending requests: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$en_IN extends Translations$webReceivePage$en {
  _Translations$webReceivePage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Receive via link';
}

// Path: aboutPage
class _Translations$aboutPage$en_IN extends Translations$aboutPage$en {
  _Translations$aboutPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'About Kaze';
  @override
  List<String> get description => [
    'Kaze sends files, folders and text between devices on the same local network. You don’t need an account or an internet connection.',
  ];
  @override
  String get author => 'Author';
  @override
  String get contributors => 'Contributors';
  @override
  String get packagers => 'Packagers';
  @override
  String get translators => 'Translators';
  @override
  String get licenses => 'Open source licences';
  @override
  String get diagnostics => 'Diagnostics';
  @override
  String get project => 'Kaze on GitHub';
  @override
  String get credits => 'LocalSend credits';
}

// Path: donationPage
class _Translations$donationPage$en_IN extends Translations$donationPage$en {
  _Translations$donationPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Donate';
  @override
  String get info => 'LocalSend is free, open-source and without any ads. If you like the app, you can support the development with a donation.';
  @override
  String donate({required Object amount}) => 'Donate ${amount}';
  @override
  String get thanks => 'Thank you very much!';
  @override
  String get restore => 'Restore purchase';
}

// Path: diagnostics
class _Translations$diagnostics$en_IN extends Translations$diagnostics$en {
  _Translations$diagnostics$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Debug mode';
  @override
  String get portableMode => 'Portable mode';
  @override
  String get executable => 'Executable path';
  @override
  String get workingDirectory => 'Working directory';
  @override
  String get settingsPath => 'Settings file';
  @override
  String get arguments => 'Launch arguments';
  @override
  String get discovery => 'Device discovery';
  @override
  String get httpLogs => 'HTTP logs';
  @override
  String get copyLogs => 'Copy all logs';
  @override
  String get clearLogs => 'Clear logs';
  @override
  String get clearSettings => 'Clear settings';
  @override
  String get clearWarning => 'This removes your preferences, favourites, history and device identity. Restart Kaze afterwards.';
  @override
  String get resetIdentity => 'Reset device identity';
  @override
  String get resetWarning => 'Kaze will create a new identity for this device. Other devices will need to verify it again.';
  @override
  String get fingerprint => 'Certificate fingerprint (SHA-256)';
  @override
  String get certificate => 'Certificate';
  @override
  String get publicKey => 'Public key';
}

// Path: changelogPage
class _Translations$changelogPage$en_IN extends Translations$changelogPage$en {
  _Translations$changelogPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Couldn’t load the changelog.';
  @override
  String get translation => 'Translation';
  @override
  String get mobile => 'Mobile';
  @override
  String get desktop => 'Desktop';
  @override
  String get breaking => 'Breaking change';
  @override
  String get other => 'Other changes';
  @override
  String get fixes => 'Bug fixes';
  @override
  String get performance => 'Performance';
  @override
  String get security => 'Security';
  @override
  String get features => 'New features';
  @override
  String get title => 'Changelog';
  @override
  String get preview => 'Kaze preview';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Choose a folder in File Explorer to receive the next batch of files.',
      'Share from an Android app or select files in Kaze and send them to several devices.',
      'Kaze preserves the original modification time when the source and destination support it.',
    ],
    '0.1.0-beta.1': [
      'Favourite devices stay visible when offline. Kaze sends files only to the selected devices that are online.',
      'When connecting by IP address, select the star to review the device and add it to your favourites.',
      'On a phone or tablet, tap the arrow next to the recipient to change devices without losing your file selection.',
      'If Kaze can’t open some shared files, it warns you and keeps the rest ready to send.',
    ],
    '0.1.0-alpha.8': [
      'On your phone, tap the device icon at the top to see your network details or turn receiving on or off.',
      'On each device, open the other device’s details and turn on Sync clipboard. Send text or supported files from Clipboard, then paste on the other device. Copying alone never sends anything.',
      'On Windows, check or cancel the folder chosen for the next batch from the receiver menu. Your default folder stays the same.',
      'Open a transfer in History to see which files arrived, even if the transfer was cancelled or only part of the batch arrived.',
      'If a transfer fails, Kaze now explains what happened and what you can do next.',
      'Download the standalone Kaze CLI for Windows, macOS or Linux to send files, folders and text from a terminal.',
    ],
    '0.1.0-alpha.7': [
      'On single-pane tablets, choose files and media above the device list. Nearby devices appear below the controls as they come online.',
      'In two-pane layouts, tap a device row to select it. Use the star to manage favourites and the info button to view details.',
      'On a tablet with two panes, tap Send before selecting a device to open the recipient sheet. Pick one or more devices, or dismiss the sheet to keep your draft.',
      'Keep your files and recipients when you rotate the tablet, even with Favourites open.',
    ],
    '0.1.0-alpha.6': [
      'Click Send on your computer to choose one or more devices. If devices are already selected, the transfer starts right away. Kaze remembers your choice for the next batch.',
      'Click a device row on your computer to select it. The star and info buttons let you manage favourites or view details without changing your selection.',
      'Device details, history and settings now use the same page transitions and respect reduced motion.',
      'Follow each file as it transfers. When you close the results, any unsent selection is still there.',
      'Open a transfer in History to see its files. Older receipts without a batch number appear separately.',
      'Save incoming files to the system Downloads folder on Android. Photos shared from the gallery keep their modification times when available.',
      'Download selected files or the entire batch as a ZIP from a shared link.',
      'Choose the Android APK for your device to download a smaller update.',
    ],
    '0.1.0-alpha.5': [
      'Look for the chipmunk icon on your computer and phone.',
      'Try the new chestnut palette in light or dark mode. Choose Kaze under Settings → Colour to switch from system or custom colours.',
      'See the chipmunk in Android themed icons, Quick Settings and transfer notifications.',
      'On macOS, the Dock icon clears the previous result when you dismiss a transfer or start a new one.',
    ],
    '0.1.0-alpha.4': [
      'See files and nearby devices side by side on a phone in landscape. Scroll through the files while the send button stays in reach.',
      'Rotate a tablet or resize a split view without losing your files or selected devices. Wide windows show two panes.',
      'Scroll through photos shared from Android while smaller previews load in the background.',
      'Dismiss a share sheet without briefly showing a different device or an empty Kaze screen.',
      'Keep long filenames on one line when reviewing incoming files.',
    ],
    '0.1.0-alpha.3': [
      'Follow progress in the transfer workspace and open the destination folder from the device row.',
      'Review incoming files, messages and links without leaving the workspace. Return to your previous selection when finished.',
      'Share from another Android app with the original app visible behind the Kaze sheet.',
      'Find Kaze in File Explorer under Send to.',
    ],
    '0.1.0-alpha.2': [
      'Resize, maximize and restore the desktop window while keeping nearby devices and selected files side by side.',
      'Turn on Remember window size and position in Settings to reopen Kaze at its last normal size.',
    ],
    '0.1.0-alpha.1': [
      'Send files from your computer or choose a folder for the next incoming batch.',
      'Share from an app on your phone, review the selection and choose one or more devices.',
      'Keep original modification times when both the source and destination support them.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$en_IN extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'What’s new in ${version}';
  @override
  late final _Translations$whatsNewPage$changes$en_IN changes = _Translations$whatsNewPage$changes$en_IN._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$en_IN extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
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
  @override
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
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$en_IN extends Translations$dialogs$en {
  _Translations$dialogs$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$en_IN addFile = _Translations$dialogs$addFile$en_IN._(_root);
  @override
  late final _Translations$dialogs$openFile$en_IN openFile = _Translations$dialogs$openFile$en_IN._(_root);
  @override
  late final _Translations$dialogs$addressInput$en_IN addressInput = _Translations$dialogs$addressInput$en_IN._(_root);
  @override
  late final _Translations$dialogs$cancelSession$en_IN cancelSession = _Translations$dialogs$cancelSession$en_IN._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$en_IN cannotOpenFile = _Translations$dialogs$cannotOpenFile$en_IN._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$en_IN encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$en_IN._(
    _root,
  );
  @override
  late final _Translations$dialogs$errorDialog$en_IN errorDialog = _Translations$dialogs$errorDialog$en_IN._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$en_IN favoriteDialog = _Translations$dialogs$favoriteDialog$en_IN._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$en_IN favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$en_IN._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$en_IN favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$en_IN._(_root);
  @override
  late final _Translations$dialogs$fileInfo$en_IN fileInfo = _Translations$dialogs$fileInfo$en_IN._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$en_IN fileNameInput = _Translations$dialogs$fileNameInput$en_IN._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$en_IN historyClearDialog = _Translations$dialogs$historyClearDialog$en_IN._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$en_IN localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$en_IN._(
    _root,
  );
  @override
  late final _Translations$dialogs$messageInput$en_IN messageInput = _Translations$dialogs$messageInput$en_IN._(_root);
  @override
  late final _Translations$dialogs$noFiles$en_IN noFiles = _Translations$dialogs$noFiles$en_IN._(_root);
  @override
  late final _Translations$dialogs$noPermission$en_IN noPermission = _Translations$dialogs$noPermission$en_IN._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$en_IN notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$en_IN._(_root);
  @override
  late final _Translations$dialogs$qr$en_IN qr = _Translations$dialogs$qr$en_IN._(_root);
  @override
  late final _Translations$dialogs$quickActions$en_IN quickActions = _Translations$dialogs$quickActions$en_IN._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$en_IN quickSaveNotice = _Translations$dialogs$quickSaveNotice$en_IN._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$en_IN quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$en_IN._(_root);
  @override
  late final _Translations$dialogs$pin$en_IN pin = _Translations$dialogs$pin$en_IN._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$en_IN sendModeHelp = _Translations$dialogs$sendModeHelp$en_IN._(_root);
  @override
  late final _Translations$dialogs$zoom$en_IN zoom = _Translations$dialogs$zoom$en_IN._(_root);
}

// Path: sanitization
class _Translations$sanitization$en_IN extends Translations$sanitization$en {
  _Translations$sanitization$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Filename cannot be empty';
  @override
  String get invalid => 'Filename contains invalid characters';
}

// Path: tray
class _Translations$tray$en_IN extends Translations$tray$en {
  _Translations$tray$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Quit Kaze';
  @override
  String get closeWindows => 'Exit';
}

// Path: web
class _Translations$web$en_IN extends Translations$web$en {
  _Translations$web$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Enter PIN';
  @override
  String get invalidPin => 'Invalid PIN';
  @override
  String get tooManyAttempts => 'Too many attempts';
  @override
  String get rejected => 'Rejected';
  @override
  String get files => 'Files';
  @override
  String get fileName => 'File name';
  @override
  String get size => 'Size';
}

// Path: assetPicker
class _Translations$assetPicker$en_IN extends Translations$assetPicker$en {
  _Translations$assetPicker$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Confirm';
  @override
  String get cancel => 'Cancel';
  @override
  String get edit => 'Edit';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Load failed';
  @override
  String get original => 'Origin';
  @override
  String get preview => 'Preview';
  @override
  String get select => 'Select';
  @override
  String get emptyList => 'Empty list';
  @override
  String get unSupportedAssetType => 'Unsupported file type.';
  @override
  String get unableToAccessAll => 'Unable to access all files on the device';
  @override
  String get viewingLimitedAssetsTip => 'Only view files and albums accessible to the app.';
  @override
  String get changeAccessibleLimitedAssets => 'Click to update accessible files';
  @override
  String get accessAllTip =>
      'App can only access some files on the device. Go to system settings and allow the app to access all media on the device.';
  @override
  String get goToSystemSettings => 'Go to system settings';
  @override
  String get accessLimitedAssets => 'Continue with limited access';
  @override
  String get accessiblePathName => 'Accessible files';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Image';
  @override
  String get sTypeVideoLabel => 'Video';
  @override
  String get sTypeOtherLabel => 'Other media';
  @override
  String get sActionPlayHint => 'play';
  @override
  String get sActionPreviewHint => 'preview';
  @override
  String get sActionSelectHint => 'select';
  @override
  String get sActionSwitchPathLabel => 'change path';
  @override
  String get sActionUseCameraHint => 'use camera';
  @override
  String get sNameDurationLabel => 'duration';
  @override
  String get sUnitAssetCountLabel => 'count';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$en_IN extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Port:';
  @override
  String get alias => 'Device name:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$en_IN extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Ask every time';
  @override
  String get favorites => 'Favourites only';
  @override
  String get on => 'All devices';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$en_IN extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Choose content';
  @override
  String get contentHint => 'Files, folders, photos, or text';
  @override
  String get receiverOff => 'Receiving is off';
  @override
  String get stoppingReceiver => 'Stopping the receiver';
  @override
  String get receiverInUse => 'You can change this once transfers and sharing have finished.';
  @override
  String get receiverChanged => 'Receiving status changed. Check it and try again.';
  @override
  String get receiverStopFailed => 'Couldn’t confirm that receiving stopped.';
  @override
  String selected({required Object n}) => '${n} selected';
  @override
  String get clear => 'Clear';
  @override
  String get cleared => 'Selection cleared';
  @override
  String get undo => 'Undo';
  @override
  String get newDevice => 'Add a device';
  @override
  String get to => 'Send to';
  @override
  String several({required Object n}) => 'Send to ${n} devices';
  @override
  String get link => 'Link';
  @override
  String get browse => 'Browse files';
  @override
  String get browseHint => 'Select multiple files in the system file picker';
  @override
  String get folder => 'Choose a folder';
  @override
  String get folderHint => 'Include files in subfolders';
  @override
  String get emptyFolder => 'This folder has no files to send.';
  @override
  String get receive => 'Receive files?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$en_IN extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Ready to send';
  @override
  String get empty => 'Nothing selected yet';
  @override
  String pasteHint({required Object shortcut}) => 'Press ${shortcut} to paste files, images or text';
  @override
  String get remove => 'Remove from selection';
  @override
  String get clear => 'Clear selection';
  @override
  String get title => 'Selection';
  @override
  String files({required Object files}) => '${files} selected';
  @override
  String size({required Object size}) => 'Size: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$en_IN extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Camera';
  @override
  String get albums => 'Albums';
  @override
  String get images => 'Images';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Videos';
  @override
  String get otherFiles => 'Other files';
  @override
  String get file => 'File';
  @override
  String get folder => 'Folder';
  @override
  String get media => 'Media';
  @override
  String get text => 'Text';
  @override
  String get app => 'App';
  @override
  String get clipboard => 'Clipboard';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$en_IN extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Single recipient';
  @override
  String get multiple => 'Multiple recipients';
  @override
  String get link => 'Share via link';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$en_IN extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'General';
  @override
  String get brightness => 'Theme';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$en_IN brightnessOptions =
      _Translations$settingsTab$general$brightnessOptions$en_IN._(_root);
  @override
  String get color => 'Colour';
  @override
  late final _Translations$settingsTab$general$colorOptions$en_IN colorOptions = _Translations$settingsTab$general$colorOptions$en_IN._(_root);
  @override
  String get language => 'Language';
  @override
  late final _Translations$settingsTab$general$languageOptions$en_IN languageOptions = _Translations$settingsTab$general$languageOptions$en_IN._(
    _root,
  );
  @override
  String get saveWindowPlacement => 'Save window position after quit';
  @override
  String get saveWindowPlacementWindows => 'Remember window size and position';
  @override
  String get alwaysOnTop => 'Always on top';
  @override
  String get alwaysOnTopUnavailable => 'Not supported on Wayland';
  @override
  String get minimizeToTray => 'Minimise to the System Tray/Menu Bar when closing';
  @override
  String get launchAtStartup => 'Autostart after login';
  @override
  String get launchMinimized => 'Autostart: Start hidden';
  @override
  String get showInContextMenu => 'Show Kaze in File Explorer menus';
  @override
  String get contextMenuHint => 'Right-click files and choose Send to → Kaze. Right-click empty space in a folder to receive there.';
  @override
  String get softwareRendering => 'Software rendering';
  @override
  String get softwareRenderingDescription => 'Use if the window stays blank, glitches or closes on start. Takes effect after a restart.';
  @override
  String get animations => 'Animations';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$en_IN extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Receive';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Auto Finish';
  @override
  String get destination => 'Save to folder';
  @override
  String get downloads => 'Downloads';
  @override
  String get saveToGallery => 'Save media to gallery';
  @override
  String get saveToHistory => 'Save to history';
  @override
  String get verifyChecksums => 'Verify checksums when receiving files';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$en_IN extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Send';
  @override
  String get shareViaLinkAutoAccept => 'Automatically accept requests in "Share via link" mode';
  @override
  String get createChecksums => 'Create checksums when sending files';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$en_IN extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Network';
  @override
  String get needRestart => 'Restart the receiver to apply changes';
  @override
  String get server => 'File receiver';
  @override
  String get alias => 'Device name';
  @override
  String get deviceType => 'Device type';
  @override
  late final _Translations$settingsTab$network$deviceTypes$en_IN deviceTypes = _Translations$settingsTab$network$deviceTypes$en_IN._(_root);
  @override
  String get deviceModel => 'Device model';
  @override
  String get port => 'Port';
  @override
  String get network => 'Network';
  @override
  late final _Translations$settingsTab$network$networkOptions$en_IN networkOptions = _Translations$settingsTab$network$networkOptions$en_IN._(_root);
  @override
  String get discoveryTimeout => 'Discovery timeout (ms)';
  @override
  String get invalidTimeout => 'Enter a positive whole number of milliseconds.';
  @override
  String get useSystemName => 'Use system name';
  @override
  String get generateRandomAlias => 'Generate a device name';
  @override
  String portWarning({required Object defaultPort}) =>
      'You might not be detected by other devices because you are using a custom port. (default: ${defaultPort})';
  @override
  String get encryption => 'Encryption';
  @override
  String get multicastGroup => 'Multicast address';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'You might not be detected by other devices because you are using a custom multicast address. (default: ${defaultMulticast})';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$en_IN extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Other';
  @override
  String get support => 'Support LocalSend';
  @override
  String get donate => 'Donate';
  @override
  String get privacyPolicy => 'Privacy Policy';
  @override
  String get termsOfUse => 'Terms of Use';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$en_IN extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Couldn’t complete this action. Check your permissions or review the firewall settings manually.';
  @override
  String confirm({required Object port}) =>
      'These rules allow incoming TCP and UDP connections on port ${port} across network profiles. Windows will request administrator permission.';
  @override
  String get preview => 'Review firewall commands';
  @override
  String get symptom => 'Can send but can’t receive';
  @override
  String solution({required Object port}) => 'Check whether the firewall allows Kaze to receive TCP and UDP connections on port ${port}.';
  @override
  String get openFirewall => 'Open firewall settings';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$en_IN extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Can’t find a device';
  @override
  String get solution =>
      'Connect both devices to the same local network. Compare the port, multicast address and encryption settings. You can also connect by IP address from the device list.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$en_IN extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Neither device can connect';
  @override
  String get solution =>
      'Make sure receiving is on for both devices. Some guest networks isolate devices. Try a network that allows them to communicate.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$en_IN extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Open file';
  @override
  String get showInFolder => 'Show in folder';
  @override
  String get info => 'Information';
  @override
  String get deleteFromHistory => 'Delete from history';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$en_IN extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Name';
  @override
  String get version => 'Version';
  @override
  String protocol({required Object version}) => 'Protocol v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$en_IN extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Connection details';
  @override
  String get copy => 'Copy address and port';
  @override
  String get encrypted => 'Encrypted connection';
  @override
  String get unencrypted => 'Unencrypted connection';
  @override
  String get mixed => 'Some addresses are unencrypted';
  @override
  String get unavailable => 'No local address available';
  @override
  String get you => 'You';
  @override
  String get outgoing => 'From this device';
  @override
  String get incoming => 'From the other device';
  @override
  String get unreachable => 'Couldn’t connect to any address';
  @override
  String get works => 'Works';
  @override
  String get notTested => 'Not tested';
  @override
  String get failed => 'Failed';
  @override
  String get notSeen => 'Not seen';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$en_IN extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Connection history';
  @override
  String get empty => 'No connections recorded yet.';
  @override
  String get refresh => 'Refresh history';
  @override
  String get copy => 'Copy connection history';
  @override
  String outbound({required Object protocol, required Object host}) => 'Reached via ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Could not reach via ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Reached us via ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Announcement heard (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$en_IN extends Translations$progressPage$total$en {
  _Translations$progressPage$total$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$en_IN title = _Translations$progressPage$total$title$en_IN._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Files: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Size: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Speed: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$en_IN extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    m,
    other: '${m}m',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(
    h,
    other: '${h}h',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$en_IN extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$en_IN v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$en_IN._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$en_IN extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Add to selection';
  @override
  String get content => 'What do you want to add?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$en_IN extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Open file';
  @override
  String get content => 'Do you want to open the received file?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$en_IN extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Connect to a device';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'IP Address';
  @override
  String get recentlyUsed => 'Recently used: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$en_IN extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Stop this transfer?';
  @override
  String get content => 'Files that haven’t finished transferring will need to be sent again.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$en_IN extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cannot open file';
  @override
  String content({required Object file}) => 'Check whether “${file}” was moved, renamed, or deleted.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$en_IN extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Encryption disabled';
  @override
  String get content => 'With encryption off, transfers use unencrypted HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$en_IN extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$en_IN extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favourites';
  @override
  String get noFavorites => 'No favourite devices yet.';
  @override
  String get addFavorite => 'Add';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$en_IN extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Remove from favourites';
  @override
  String content({required Object name}) => 'Remove “${name}” from your favourites?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$en_IN extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'This device is already in favourites. Save to update its details.';
  @override
  String get titleAdd => 'Add to favourites';
  @override
  String get titleEdit => 'Edit favourite';
  @override
  String get name => 'Device name';
  @override
  String get auto => '(auto)';
  @override
  String get ip => 'IP Address';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Enter a whole number between 1 and 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$en_IN extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'File information';
  @override
  String get fileName => 'File name:';
  @override
  String get path => 'Path:';
  @override
  String get size => 'Size:';
  @override
  String get sender => 'Sender:';
  @override
  String get time => 'Time:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$en_IN extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rename file';
  @override
  String original({required Object original}) => 'Original: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$en_IN extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Clear history';
  @override
  String get content => 'Do you really want to delete the entire history?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$en_IN extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Couldn’t open settings. Check Kaze’s permissions manually.';
  @override
  String get title => 'Allow local network access';
  @override
  String get description => 'To find nearby devices and transfer files, allow Kaze to access your local network in system settings.';
  @override
  String get gotoSettings => 'Open settings';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$en_IN extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Type message';
  @override
  String get multiline => 'Multiline';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$en_IN extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'No files selected';
  @override
  String get content => 'Please select at least one file.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$en_IN extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'No permission';
  @override
  String get content => 'Access denied. Check Kaze’s permissions in Settings.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$en_IN extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Not available';
  @override
  String get content => 'This feature is only available on:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$en_IN extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR Code';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$en_IN extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Batch rename';
  @override
  String get counter => 'Numbers';
  @override
  String get prefix => 'Name prefix';
  @override
  String get padZero => 'Add leading zeros';
  @override
  String get sortBeforeCount => 'Sort by name first';
  @override
  String get random => 'Random';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$en_IN extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Anyone on this network can send you files without asking first.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$en_IN extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze will automatically accept files from devices in your favourites.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$en_IN extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Anyone opening the download link will need this PIN.';
  @override
  String get receiveHint => 'Senders will need this PIN to send files to this device.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'Incorrect PIN. Try again.';
  @override
  String get setTitle => 'Set PIN';
  @override
  String get title => 'Enter PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$en_IN extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Send modes';
  @override
  String get single => 'Send to one device and clear the selection when the transfer finishes.';
  @override
  String get multiple => 'Keep the selection so you can send it to more devices.';
  @override
  String get link => 'Share a link so someone on the same network can download the selected files in a browser.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$en_IN extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Enlarge link';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$en_IN extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get dark => 'Dark';
  @override
  String get light => 'Light';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$en_IN extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Custom';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$en_IN extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'System';
  @override
  String get search => 'Search languages';
  @override
  String get noResults => 'No matching languages';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$en_IN extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobile';
  @override
  String get desktop => 'Computer';
  @override
  String get web => 'Browser';
  @override
  String get headless => 'Command line';
  @override
  String get server => 'Server';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$en_IN extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'All';
  @override
  String get filtered => 'Filtered';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$en_IN extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Total progress (${time})';
  @override
  String get finishedError => 'Finished with error';
  @override
  String get canceledSender => 'Cancelled by sender';
  @override
  String get canceledReceiver => 'Cancelled by receiver';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$en_IN extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$en_IN._(TranslationsEnIn root) : this._root = root, super.internal(root);

  final TranslationsEnIn _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Encryption no longer slows down transfers. It has been re-enabled on this device if you turned it off before.',
    'Requests from favourites are now accepted automatically. This is turned on by default and can be disabled in the settings.',
    'On Android, transfers continue while the app is in the background or the screen is off. On iOS, the app must still stay in the foreground.',
  ];
}
