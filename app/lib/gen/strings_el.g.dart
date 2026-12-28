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
class TranslationsEl extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEl({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.el,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <el>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsEl _root = this; // ignore: unused_field

  @override
  TranslationsEl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEl(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$el safety = _Translations$safety$el._(_root);
  @override
  late final _Translations$failures$el failures = _Translations$failures$el._(_root);
  @override
  late final _Translations$general$el general = _Translations$general$el._(_root);
  @override
  late final _Translations$receiveTab$el receiveTab = _Translations$receiveTab$el._(_root);
  @override
  late final _Translations$favoriteDevices$el favoriteDevices = _Translations$favoriteDevices$el._(_root);
  @override
  late final _Translations$sendTab$el sendTab = _Translations$sendTab$el._(_root);
  @override
  late final _Translations$settingsTab$el settingsTab = _Translations$settingsTab$el._(_root);
  @override
  late final _Translations$troubleshootPage$el troubleshootPage = _Translations$troubleshootPage$el._(_root);
  @override
  late final _Translations$networkInterfacesPage$el networkInterfacesPage = _Translations$networkInterfacesPage$el._(_root);
  @override
  late final _Translations$receiveHistoryPage$el receiveHistoryPage = _Translations$receiveHistoryPage$el._(_root);
  @override
  late final _Translations$apkPickerPage$el apkPickerPage = _Translations$apkPickerPage$el._(_root);
  @override
  late final _Translations$deviceDetailsPage$el deviceDetailsPage = _Translations$deviceDetailsPage$el._(_root);
  @override
  late final _Translations$verifyPage$el verifyPage = _Translations$verifyPage$el._(_root);
  @override
  late final _Translations$receivePage$el receivePage = _Translations$receivePage$el._(_root);
  @override
  late final _Translations$receiveOptionsPage$el receiveOptionsPage = _Translations$receiveOptionsPage$el._(_root);
  @override
  late final _Translations$sendPage$el sendPage = _Translations$sendPage$el._(_root);
  @override
  late final _Translations$progressPage$el progressPage = _Translations$progressPage$el._(_root);
  @override
  late final _Translations$webSharePage$el webSharePage = _Translations$webSharePage$el._(_root);
  @override
  late final _Translations$webReceivePage$el webReceivePage = _Translations$webReceivePage$el._(_root);
  @override
  late final _Translations$aboutPage$el aboutPage = _Translations$aboutPage$el._(_root);
  @override
  late final _Translations$donationPage$el donationPage = _Translations$donationPage$el._(_root);
  @override
  late final _Translations$diagnostics$el diagnostics = _Translations$diagnostics$el._(_root);
  @override
  late final _Translations$changelogPage$el changelogPage = _Translations$changelogPage$el._(_root);
  @override
  late final _Translations$whatsNewPage$el whatsNewPage = _Translations$whatsNewPage$el._(_root);
  @override
  late final _Translations$aliasGenerator$el aliasGenerator = _Translations$aliasGenerator$el._(_root);
  @override
  late final _Translations$dialogs$el dialogs = _Translations$dialogs$el._(_root);
  @override
  late final _Translations$sanitization$el sanitization = _Translations$sanitization$el._(_root);
  @override
  late final _Translations$tray$el tray = _Translations$tray$el._(_root);
  @override
  late final _Translations$web$el web = _Translations$web$el._(_root);
  @override
  late final _Translations$assetPicker$el assetPicker = _Translations$assetPicker$el._(_root);
}

// Path: safety
class _Translations$safety$el extends Translations$safety$en {
  _Translations$safety$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Μη επαληθευμένη συσκευή';
  @override
  String get review => 'Ελέγξτε την προέλευση πριν την αποδοχή';
  @override
  String get manual => 'Ανοίξτε το αρχείο από τη διαχείριση αρχείων';
  @override
  String get manualHint => 'Το Kaze αποθήκευσε το αρχείο, αλλά δεν θα το ανοίξει. Ελέγξτε το όνομα και την προέλευσή του πριν το ανοίξετε.';
}

// Path: failures
class _Translations$failures$el extends Translations$failures$en {
  _Translations$failures$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Δεν ήταν δυνατή η ενημέρωση του ιστορικού. Δοκιμάστε ξανά.';
  @override
  String get deviceName => 'Δεν βρέθηκε το όνομα της συσκευής. Πληκτρολογήστε ένα όνομα ή δημιουργήστε ένα αυτόματα.';
  @override
  String get setting => 'Η ρύθμιση δεν αποθηκεύτηκε. Δοκιμάστε ξανά.';
  @override
  String get pinLimit => 'Ζητήστε από τον παραλήπτη να ελέγξει το PIN και να επανεκκινήσει τη λήψη πριν δοκιμάσετε ξανά.';
  @override
  String get clipboardRead => 'Δεν ήταν δυνατή η ανάγνωση του προχείρου. Αντιγράψτε ξανά το στοιχείο και δοκιμάστε πάλι.';
  @override
  String get clipboardWrite => 'Το πρόχειρο δεν ενημερώθηκε';
  @override
  String get clipboardWriteHint => 'Το περιεχόμενο ελήφθη στο Kaze. Αντιγράψτε το από την οθόνη μεταφοράς.';
  @override
  String get clipboardRevoked => 'Ο συγχρονισμός του προχείρου είναι ανενεργός για αυτή τη συσκευή. Ξεκινήστε νέα μεταφορά για κανονική αποστολή.';
  @override
  String get clipboardMissing => 'Ένα αρχείο που αντιγράψατε δεν είναι πλέον διαθέσιμο. Αντιγράψτε το ξανά.';
  @override
  String get unreachable => 'Η συσκευή του παραλήπτη δεν αποκρίνεται';
  @override
  String get unreachableHint => 'Συνδέστε τις δύο συσκευές στο ίδιο δίκτυο. Ανοίξτε το Kaze στην άλλη συσκευή και ενεργοποιήστε τη λήψη.';
  @override
  String get address => 'Η συσκευή δεν είναι προσβάσιμη';
  @override
  String get addressHint => 'Ελέγξτε τη διεύθυνση και τη θύρα. Βεβαιωθείτε ότι η άλλη συσκευή είναι έτοιμη για λήψη.';
  @override
  String get localAddress => 'Η διεύθυνση ανήκει σε αυτή τη συσκευή';
  @override
  String get localAddressHint => 'Εισαγάγετε τη διεύθυνση της συσκευής στην οποία θέλετε να συνδεθείτε.';
  @override
  String get identity => 'Η επαλήθευση της συσκευής απέτυχε';
  @override
  String get identityHint => 'Συγκρίνετε τα στοιχεία της συσκευής με το άλλο άτομο και επιλέξτε ξανά τη συσκευή.';
  @override
  String get timeout => 'Έληξε το χρονικό όριο σύνδεσης';
  @override
  String get timeoutHint => 'Ελέγξτε τη σύνδεση και στις δύο συσκευές και δοκιμάστε ξανά.';
  @override
  String get interrupted => 'Η μεταφορά διακόπηκε';
  @override
  String get interruptedHint => 'Ελέγξτε ποια αρχεία έφτασαν. Μετά την επανασύνδεση, ο αποστολέας μπορεί να στείλει ξανά όσα λείπουν.';
  @override
  String get busy => 'Η προηγούμενη μεταφορά ολοκληρώνεται';
  @override
  String get busyHint => 'Δοκιμάστε ξανά σε λίγο.';
  @override
  String get expired => 'Το αίτημα έληξε';
  @override
  String get expiredHint => 'Ζητήστε από τον αποστολέα να στείλει ξανά τα αρχεία.';
  @override
  String get checksum => 'Η επαλήθευση του αρχείου απέτυχε';
  @override
  String get checksumHint => 'Τα δεδομένα που λάβατε δεν ταιριάζουν με το αρχικό αρχείο. Επαναλάβετε τη μεταφορά.';
  @override
  String get storage => 'Ανεπαρκής χώρος αποθήκευσης';
  @override
  String get storageHint => 'Ελευθερώστε χώρο ή επιλέξτε άλλο φάκελο και ζητήστε από τον αποστολέα να στείλει ξανά τα αρχεία που λείπουν.';
  @override
  String get save => 'Το αρχείο δεν αποθηκεύτηκε';
  @override
  String get saveHint => 'Ελέγξτε τον φάκελο προορισμού και τα δικαιώματα εγγραφής και ζητήστε από τον αποστολέα να δοκιμάσει ξανά.';
  @override
  String get unreadable => 'Αδυναμία ανάγνωσης του αρχείου';
  @override
  String get unreadableHint => 'Βεβαιωθείτε ότι το αρχείο υπάρχει ακόμα και επιλέξτε το ξανά.';
  @override
  String get send => 'Η αποστολή δεν ολοκληρώθηκε';
  @override
  String get sendHint => 'Ελέγξτε τα επιλεγμένα αρχεία και τη συσκευή του παραλήπτη και δοκιμάστε ξανά.';
  @override
  String get receive => 'Η λήψη δεν ολοκληρώθηκε';
  @override
  String get receiveHint => 'Ελέγξτε τον φάκελο προορισμού και το δίκτυο και ζητήστε από τον αποστολέα να δοκιμάσει ξανά.';
  @override
  String get notSent => 'Δεν στάλθηκε';
  @override
  String get notReceived => 'Δεν ελήφθη';
  @override
  String get unconfirmed => 'Η παράδοση δεν επιβεβαιώθηκε';
  @override
  String get unconfirmedHint => 'Ελέγξτε αν τα αρχεία έφτασαν στη συσκευή του παραλήπτη πριν τα στείλετε ξανά.';
  @override
  String get startup => 'Το Kaze δεν μπόρεσε να ξεκινήσει';
  @override
  String get startupHint => 'Κλείστε το Kaze και ανοίξτε το ξανά.';
  @override
  String get receiver => 'Η λήψη δεν ξεκίνησε. Ελέγξτε τις ρυθμίσεις δικτύου και θύρας και δοκιμάστε ξανά.';
  @override
  String get folder => 'Δεν ήταν δυνατό το άνοιγμα του φακέλου. Ελέγξτε αν υπάρχει ακόμα.';
  @override
  String get gallery => 'Δεν ήταν δυνατό το άνοιγμα των φωτογραφιών. Δείτε τα αποθηκευμένα στοιχεία στην εφαρμογή συλλογής.';
  @override
  String get destination => 'Δεν μπορείτε να αποθηκεύσετε σε αυτόν τον φάκελο. Επιλέξτε κάποιον άλλο.';
  @override
  String get copy => 'Η αντιγραφή στο πρόχειρο απέτυχε. Δοκιμάστε ξανά.';
  @override
  String get openLink => 'Ο σύνδεσμος δεν άνοιξε. Ελέγξτε τη διεύθυνση ή επικολλήστε την στο πρόγραμμα περιήγησης.';
  @override
  String get logs => 'Δεν φορτώθηκε το ιστορικό συνδέσεων';
  @override
  String get refreshLogs => 'Η ανανέωση απέτυχε. Εμφανίζονται οι προηγούμενες εγγραφές.';
  @override
  String get shareLink => 'Ελέγξτε το δίκτυο και βεβαιωθείτε ότι η λήψη είναι ενεργή. Δοκιμάστε ξανά.';
  @override
  String get share => 'Η κοινή χρήση απέτυχε. Επιλέξτε ξανά τα αρχεία ή τη συσκευή.';
  @override
  String get favorite => 'Τα αγαπημένα δεν ενημερώθηκαν. Δοκιμάστε ξανά.';
  @override
  String get nickname => 'Το ψευδώνυμο δεν αποθηκεύτηκε. Δοκιμάστε ξανά.';
  @override
  String get summary => 'Η μεταφορά δεν ολοκληρώθηκε';
}

// Path: general
class _Translations$general$el extends Translations$general$en {
  _Translations$general$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Αποδοχή';
  @override
  String get accepted => 'Αποδεκτό';
  @override
  String get add => 'Προσθήκη';
  @override
  String get advanced => 'Για προχωρημένους';
  @override
  String get cancel => 'Ακύρωση';
  @override
  String get close => 'Κλείσιμο';
  @override
  String get confirm => 'Επιβεβαίωση';
  @override
  String get continueStr => 'Συνέχεια';
  @override
  String get copy => 'Αντιγραφή';
  @override
  String get copiedToClipboard => 'Αντιγράφηκε στο πρόχειρο';
  @override
  String get decline => 'Απόρριψη';
  @override
  String get done => 'Έγινε';
  @override
  String get delete => 'Διαγραφή';
  @override
  String get edit => 'Επεξεργασία';
  @override
  String get error => 'Σφάλμα';
  @override
  String get example => 'Παράδειγμα';
  @override
  String get files => 'Αρχεία';
  @override
  String get finished => 'Ολοκληρώθηκε';
  @override
  String get hide => 'Απόκρυψη';
  @override
  String get off => 'Ανενεργή';
  @override
  String get offline => 'Εκτός σύνδεσης';
  @override
  String get on => 'Ενεργή';
  @override
  String get online => 'Σε σύνδεση';
  @override
  String get open => 'Άνοιγμα';
  @override
  String get queue => 'Ουρά';
  @override
  String get quickSave => 'Αυτόματη αποθήκευση';
  @override
  String get quickSaveFromFavorites => 'Αυτόματη αποθήκευση από αγαπημένα';
  @override
  String get renamed => 'Μετονομάστηκε';
  @override
  String get reset => 'Αναίρεση αλλαγών';
  @override
  String get restart => 'Επανεκκίνηση';
  @override
  String get settings => 'Ρυθμίσεις';
  @override
  String get skipped => 'Παραλείφθηκε';
  @override
  String get start => 'Έναρξη';
  @override
  String get stop => 'Διακοπή';
  @override
  String get save => 'Αποθήκευση';
  @override
  String get unchanged => 'Χωρίς αλλαγές';
  @override
  String get unknown => 'Άγνωστο';
  @override
  String get noItemInClipboard => 'Το πρόχειρο είναι κενό.';
}

// Path: receiveTab
class _Translations$receiveTab$el extends Translations$receiveTab$en {
  _Translations$receiveTab$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Λήψη';
  @override
  late final _Translations$receiveTab$infoBox$el infoBox = _Translations$receiveTab$infoBox$el._(_root);
  @override
  late final _Translations$receiveTab$quickSave$el quickSave = _Translations$receiveTab$quickSave$el._(_root);
  @override
  String get link => 'Λήψη μέσω συνδέσμου';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$el extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Αγαπημένα';
  @override
  String get other => 'Άλλες συσκευές';
  @override
  String get missing => 'Δεν βρέθηκε';
  @override
  String offlineGroup({required Object n}) => 'Μη διαθέσιμα αγαπημένα (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Αποτυχία σύνδεσης με ${n} συσκευές';
  @override
  String get reconnect => 'Επανασύνδεση';
  @override
  String get refresh => 'Νέα αναζήτηση για μη διαθέσιμα αγαπημένα';
  @override
  String get remembered => 'Η συσκευή θα επιλεγεί ξανά μόλις επανασυνδεθεί';
  @override
  String get connect => 'Σύνδεση';
  @override
  String get save => 'Και στα αγαπημένα';
  @override
  String get update => 'Ενημέρωση και επιλογή';
  @override
  String get removeFavorite => 'Αφαίρεση από τα αγαπημένα';
  @override
  String get ipRequired => 'Εισαγάγετε μια διεύθυνση IP.';
  @override
  String get sticky => 'Σε κάθε επανασύνδεση, το Kaze ελέγχει ότι πρόκειται για την ίδια συσκευή, ακόμα κι αν αλλάξετε τη διεύθυνση.';
  @override
  String get fullAddress => 'Εισαγωγή πλήρους διεύθυνσης IP';
  @override
  String get shortAddress => 'Χρήση μόνο της τελευταίας οκτάδας';
  @override
  String get editAddress => 'Επεξεργασία διεύθυνσης';
  @override
  String get saveAndSelect => 'Αποθήκευση και επιλογή';
  @override
  String get check => 'Έλεγχος συσκευής';
  @override
  String get checkHint => 'Ελέγξτε το όνομα και τη διεύθυνση της συσκευής πριν την προσθέσετε στα αγαπημένα.';
  @override
  String get updateHint => 'Η συσκευή είναι ήδη στα αγαπημένα. Το ψευδώνυμο διατηρείται αν αλλάξετε τη διεύθυνση.';
}

// Path: sendTab
class _Translations$sendTab$el extends Translations$sendTab$en {
  _Translations$sendTab$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Δεν υπάρχει αρκετός χώρος για αυτά τα στοιχεία. Ελευθερώστε χώρο στη συσκευή και δοκιμάστε ξανά.';
  @override
  String get readFailed => 'Δεν ήταν δυνατή η ανάγνωση των επιλεγμένων στοιχείων. Ελέγξτε αν είναι ακόμα διαθέσιμα και επιλέξτε τα ξανά.';
  @override
  String get mediaFailed => 'Η βιβλιοθήκη φωτογραφιών δεν άνοιξε. Δοκιμάστε ξανά ή επιλέξτε αρχείο.';
  @override
  late final _Translations$sendTab$mobile$el mobile = _Translations$sendTab$mobile$el._(_root);
  @override
  String get ready => 'Έτοιμο για λήψη';
  @override
  String get startingReceiver => 'Έναρξη λήψης…';
  @override
  String get replaceContent => 'Αντικατάσταση επιλογής';
  @override
  String get dropToReplace => 'Αφήστε εδώ για αντικατάσταση της επιλογής';
  @override
  String get noDevices => 'Δεν βρέθηκαν κοντινές συσκευές';
  @override
  String get chooseDevice => 'Επιλογή συσκευής';
  @override
  String get connectByIp => 'Σύνδεση μέσω IP';
  @override
  String get preparingShare => 'Προετοιμασία κοινής χρήσης…';
  @override
  String get connecting => 'Σύνδεση στη συσκευή…';
  @override
  String get scanning => 'Αναζήτηση κοντινών συσκευών…';
  @override
  String get discoveryHint => 'Συνδέστε και τις δύο συσκευές στο ίδιο δίκτυο και ανοίξτε το Kaze στην άλλη συσκευή.';
  @override
  String sendTo({required Object device}) => 'Αποστολή σε ${device}';
  @override
  String get ipSuffix => 'Τελευταία οκτάδα';
  @override
  String get dropHere => 'Σύρετε εδώ αρχεία ή φακέλους';
  @override
  String get selectFiles => 'Επιλογή αρχείων';
  @override
  String get receiveHere => 'Λήψη της επόμενης παρτίδας εδώ';
  @override
  String get currentBatch => 'Τελευταία λήψη';
  @override
  String get nextBatch => 'Η επόμενη παρτίδα θα αποθηκευτεί εδώ';
  @override
  String get restoreFolder => 'Χρήση προεπιλεγμένου φακέλου';
  @override
  String get invalidFolder => 'Επιλέξτε έναν υπάρχοντα φάκελο για την επόμενη μεταφορά.';
  @override
  String get shareFailed => 'Μερικά κοινόχρηστα αρχεία δεν άνοιξαν. Επιλέξτε τα ξανά στο Kaze.';
  @override
  String get pickerFailed => 'Ο επιλογέας αρχείων δεν άνοιξε. Μοιραστείτε τα αρχεία με το Kaze από τη διαχείριση αρχείων.';
  @override
  String get unreadableSelection => 'Δεν ήταν δυνατή η ανάγνωση ορισμένων αρχείων. Επιλέξτε τα ξανά.';
  @override
  String get cameraFailed => 'Δεν ήταν δυνατή η λήψη φωτογραφίας. Δοκιμάστε ξανά ή επιλέξτε μια φωτογραφία από τα άλμπουμ.';
  @override
  String get transfers => 'Μεταφορές';
  @override
  String get chooseContent => 'Επιλέξτε τι θα στείλετε';
  @override
  String get transfer => 'Μεταφορά';
  @override
  String get attribution => 'Το Kaze βασίζεται στο LocalSend και συντηρείται ανεξάρτητα από τη Cedarflake.';
  @override
  String get title => 'Αποστολή';
  @override
  late final _Translations$sendTab$selection$el selection = _Translations$sendTab$selection$el._(_root);
  @override
  late final _Translations$sendTab$picker$el picker = _Translations$sendTab$picker$el._(_root);
  @override
  String get shareIntentInfo => 'Μπορείτε επίσης να επιλέξετε αρχεία με την «Κοινή χρήση» του κινητού σας.';
  @override
  String get nearbyDevices => 'Κοντινές συσκευές';
  @override
  String get thisDevice => 'Αυτή η συσκευή';
  @override
  String get scan => 'Αναζήτηση συσκευών';
  @override
  String get manualSending => 'Χειροκίνητη αποστολή';
  @override
  String get sendMode => 'Λειτουργία αποστολής';
  @override
  late final _Translations$sendTab$sendModes$el sendModes = _Translations$sendTab$sendModes$el._(_root);
  @override
  String get sendModeHelp => 'Επεξήγηση';
  @override
  String get help => 'Βεβαιωθείτε ότι οι δύο συσκευές είναι συνδεδεμένες στο ίδιο δίκτυο.';
  @override
  String get placeItems => 'Αφήστε εδώ τα στοιχεία για κοινή χρήση.';
}

// Path: settingsTab
class _Translations$settingsTab$el extends Translations$settingsTab$en {
  _Translations$settingsTab$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ρυθμίσεις';
  @override
  late final _Translations$settingsTab$general$el general = _Translations$settingsTab$general$el._(_root);
  @override
  late final _Translations$settingsTab$receive$el receive = _Translations$settingsTab$receive$el._(_root);
  @override
  late final _Translations$settingsTab$send$el send = _Translations$settingsTab$send$el._(_root);
  @override
  late final _Translations$settingsTab$network$el network = _Translations$settingsTab$network$el._(_root);
  @override
  late final _Translations$settingsTab$other$el other = _Translations$settingsTab$other$el._(_root);
  @override
  String get advancedSettings => 'Προχωρημένες ρυθμίσεις';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$el extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Αντιμετώπιση προβλημάτων';
  @override
  String get subTitle => 'Συγκρίνετε τις ρυθμίσεις στις δύο συσκευές.';
  @override
  String get solution => 'Λύση';
  @override
  String get fixButton => 'Να επιτρέπονται οι εισερχόμενες συνδέσεις';
  @override
  late final _Translations$troubleshootPage$firewall$el firewall = _Translations$troubleshootPage$firewall$el._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$el noDiscovery = _Translations$troubleshootPage$noDiscovery$el._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$el noConnection = _Translations$troubleshootPage$noConnection$el._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$el extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Διασυνδέσεις δικτύου';
  @override
  String get info =>
      'Το Kaze χρησιμοποιεί από προεπιλογή όλα τα διαθέσιμα δίκτυα. Επιλέξτε ποια θα εξαιρεθούν και επανεκκινήστε τη λήψη για να εφαρμοστούν οι αλλαγές.';
  @override
  String get preview => 'Προεπισκόπηση';
  @override
  String get whitelist => 'Επιτρεπόμενα δίκτυα';
  @override
  String get blacklist => 'Αποκλεισμένα δίκτυα';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$el extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Μερική ολοκλήρωση';
  @override
  String get timedOut => 'Έληξε το χρονικό όριο';
  @override
  String get declined => 'Απορρίφθηκε';
  @override
  String get withdrawn => 'Ανακλήθηκε';
  @override
  String get canceled => 'Ακυρώθηκε';
  @override
  String get failed => 'Απέτυχε';
  @override
  String get clipboardFile => 'Αρχείο προχείρου';
  @override
  String get clipboardExpired => 'Το αρχείο προχείρου έληξε';
  @override
  String get earlier => 'Παλαιότερες εγγραφές';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('el'))(
    n,
    one: '${n} στοιχείο',
    other: '${n} στοιχεία',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('el'))(
    n,
    one: '${n} μεταφορά',
    other: '${n} μεταφορές',
  );
  @override
  String get title => 'Ιστορικό';
  @override
  String get openFolder => 'Άνοιγμα φακέλου';
  @override
  String get deleteHistory => 'Διαγραφή ιστορικού';
  @override
  String get empty => 'Δεν υπάρχουν ακόμα μεταφορές';
  @override
  String get hint => 'Εδώ θα εμφανίζονται τα αρχεία και τα μηνύματα που στέλνετε και λαμβάνετε.';
  @override
  String get disabledHint => 'Ενεργοποιήστε την «Αποθήκευση στο ιστορικό» στις Ρυθμίσεις για να καταγράφονται οι νέες μεταφορές.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$el entryActions = _Translations$receiveHistoryPage$entryActions$el._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$el extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Εφαρμογές (APK)';
  @override
  String get excludeSystemApps => 'Εξαίρεση εφαρμογών συστήματος';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Εξαίρεση εφαρμογών που δεν εκκινούνται';
  @override
  String get filters => 'Φίλτρα εφαρμογών';
  @override
  String get noResults => 'Δεν βρέθηκαν εφαρμογές που να ταιριάζουν';
  @override
  String get loadFailed => 'Δεν φορτώθηκαν οι εφαρμογές';
  @override
  String apps({required Object n}) => 'Εφαρμογές: ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$el extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Συγχρονισμός προχείρου';
  @override
  String get clipboardSyncHint =>
      'Αν ενεργοποιηθεί και στις δύο συσκευές, η αποστολή από το «Πρόχειρο» αντικαθιστά το περιεχόμενο του προχείρου της άλλης συσκευής. Το Kaze διατηρεί τα αρχεία για 24 ώρες.';
  @override
  String get clipboardNotSaved => 'Η ρύθμιση δεν αποθηκεύτηκε. Ο συγχρονισμός είναι ανενεργός.';
  @override
  String get clipboardRevokePending => 'Ο συγχρονισμός είναι προσωρινά ανενεργός. Δοκιμάστε ξανά να αποθηκεύσετε πριν επανεκκινήσετε το Kaze.';
  @override
  String get clipboardUnavailable => 'Απαιτείται κρυπτογραφημένη σύνδεση με επαλήθευση ταυτότητας.';
  @override
  String get title => 'Λεπτομέρειες συσκευής';
  @override
  String get nickname => 'Ψευδώνυμο';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Εμφανίζεται μόνο σε αυτή τη συσκευή. Αφήστε το κενό για να χρησιμοποιηθεί το όνομα της συσκευής.';
  @override
  String get favorite => 'Αγαπημένο';
  @override
  String get verify => 'Επαλήθευση ταυτότητας';
  @override
  String get verifyHint => 'Ελέγξτε αν τα εικονίδια ή τα αποτυπώματα ταιριάζουν στις δύο συσκευές.';
  @override
  late final _Translations$deviceDetailsPage$info$el info = _Translations$deviceDetailsPage$info$el._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$el channels = _Translations$deviceDetailsPage$channels$el._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$el logs = _Translations$deviceDetailsPage$logs$el._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$el extends Translations$verifyPage$en {
  _Translations$verifyPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Επαλήθευση';
  @override
  String get icons => 'Εικονίδια';
  @override
  String get text => 'Κείμενο';
  @override
  String get question => 'Φαίνεται το ίδιο στην άλλη συσκευή;';
}

// Path: receivePage
class _Translations$receivePage$el extends Translations$receivePage$en {
  _Translations$receivePage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed => 'Η παραλαβή δεν επιβεβαιώθηκε. Επανεκκινήστε τη λήψη αρχείων και ζητήστε από τον αποστολέα να δοκιμάσει ξανά.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('el'))(
    n,
    one: 'θέλει να σας στείλει ${n} αρχείο',
    other: 'θέλει να σας στείλει ${n} αρχεία',
  );
  @override
  String get subTitleMessage => 'σας έστειλε ένα μήνυμα:';
  @override
  String get subTitleLink => 'σας έστειλε έναν σύνδεσμο:';
  @override
  String get canceled => 'Ο αποστολέας ακύρωσε το αίτημα.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$el extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Παράλειψη λήψης';
  @override
  String selected({required Object selected, required Object total}) => 'Επιλεγμένα: ${selected} από ${total}';
  @override
  String get title => 'Επιλογές λήψης';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Φάκελος εφαρμογής';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Απενεργοποιήθηκε αυτόματα επειδή περιλαμβάνονται φάκελοι.';
}

// Path: sendPage
class _Translations$sendPage$el extends Translations$sendPage$en {
  _Translations$sendPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Υπολογισμός αθροίσματος ελέγχου (${curr} / ${n})';
  @override
  String get waiting => 'Αναμονή για τον παραλήπτη';
  @override
  String get rejected => 'Ο παραλήπτης απέρριψε το αίτημα.';
  @override
  String get tooManyAttempts => 'Υπερβολικά πολλές προσπάθειες εισαγωγής PIN';
  @override
  String get busy => 'Ο παραλήπτης είναι απασχολημένος με άλλο αίτημα.';
}

// Path: progressPage
class _Translations$progressPage$el extends Translations$progressPage$en {
  _Translations$progressPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Τα αρχεία ελήφθησαν';
  @override
  String get sent => 'Τα αρχεία στάλθηκαν';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('el'))(
    n,
    one: '${n} αρχείο',
    other: '${n} αρχεία',
  );
  @override
  String get retry => 'Επανάληψη';
  @override
  String get titleSending => 'Αποστολή αρχείων';
  @override
  String get titleReceiving => 'Λήψη αρχείων';
  @override
  String get savedToGallery => 'Αποθηκεύτηκε στις Φωτογραφίες';
  @override
  late final _Translations$progressPage$total$el total = _Translations$progressPage$total$el._(_root);
  @override
  late final _Translations$progressPage$remainingTime$el remainingTime = _Translations$progressPage$remainingTime$el._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$el extends Translations$webSharePage$en {
  _Translations$webSharePage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Κοινή χρήση με σύνδεσμο';
  @override
  String get loading => 'Προετοιμασία συνδέσμου λήψης…';
  @override
  String get stopping => 'Διακοπή κοινής χρήσης με σύνδεσμο…';
  @override
  String get error => 'Δεν δημιουργήθηκε σύνδεσμος λήψης';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('el'))(
    n,
    one: 'Ανοίξτε τον σύνδεσμο στο πρόγραμμα περιήγησης',
    other: 'Ανοίξτε έναν από αυτούς τους συνδέσμους στο πρόγραμμα περιήγησης',
  );
  @override
  String get requests => 'Αιτήματα';
  @override
  String get noRequests => 'Δεν υπάρχουν ακόμα αιτήματα.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Αυτόματη αποδοχή αιτημάτων';
  @override
  String get requirePin => 'Απαίτηση PIN';
  @override
  String pinHint({required Object pin}) => 'Το PIN είναι «${pin}»';
  @override
  String get encryptionHint => 'Το Kaze χρησιμοποιεί αυτοϋπογεγραμμένο πιστοποιητικό. Το πρόγραμμα περιήγησης μπορεί να ζητήσει επιβεβαίωση.';
  @override
  String pendingRequests({required Object n}) => 'Εκκρεμή αιτήματα: ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$el extends Translations$webReceivePage$en {
  _Translations$webReceivePage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Λήψη μέσω συνδέσμου';
}

// Path: aboutPage
class _Translations$aboutPage$el extends Translations$aboutPage$en {
  _Translations$aboutPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Σχετικά με το Kaze';
  @override
  List<String> get description => [
    'Με το Kaze στέλνετε αρχεία, φακέλους και κείμενο μεταξύ συσκευών στο ίδιο τοπικό δίκτυο. Δεν χρειάζεστε λογαριασμό ή σύνδεση στο διαδίκτυο.',
  ];
  @override
  String get author => 'Δημιουργός';
  @override
  String get contributors => 'Συντελεστές';
  @override
  String get packagers => 'Υπεύθυνοι πακέτων';
  @override
  String get translators => 'Μεταφραστές';
  @override
  String get licenses => 'Άδειες ανοικτού κώδικα';
  @override
  String get diagnostics => 'Διαγνωστικά';
  @override
  String get project => 'Το Kaze στο GitHub';
  @override
  String get credits => 'Συντελεστές του LocalSend';
}

// Path: donationPage
class _Translations$donationPage$el extends Translations$donationPage$en {
  _Translations$donationPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Δωρεά';
  @override
  String get info =>
      'Το LocalSend είναι δωρεάν, ανοιχτού κώδικα και χωρίς διαφημίσεις. Εάν σας αρέσει η εφαρμογή, μπορείτε να υποστηρίξετε την ανάπτυξή της με μια δωρεά.';
  @override
  String donate({required Object amount}) => 'Δωρεά ${amount}';
  @override
  String get thanks => 'Ευχαριστούμε πολύ!';
  @override
  String get restore => 'Επαναφορά αγοράς';
}

// Path: diagnostics
class _Translations$diagnostics$el extends Translations$diagnostics$en {
  _Translations$diagnostics$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Λειτουργία εντοπισμού σφαλμάτων';
  @override
  String get portableMode => 'Φορητή λειτουργία';
  @override
  String get executable => 'Διαδρομή εκτελέσιμου αρχείου';
  @override
  String get workingDirectory => 'Κατάλογος εργασίας';
  @override
  String get settingsPath => 'Αρχείο ρυθμίσεων';
  @override
  String get arguments => 'Ορίσματα εκκίνησης';
  @override
  String get discovery => 'Εντοπισμός συσκευών';
  @override
  String get httpLogs => 'Αρχεία καταγραφής HTTP';
  @override
  String get copyLogs => 'Αντιγραφή όλων των καταγραφών';
  @override
  String get clearLogs => 'Εκκαθάριση καταγραφών';
  @override
  String get clearSettings => 'Εκκαθάριση ρυθμίσεων';
  @override
  String get clearWarning => 'Θα διαγραφούν οι προτιμήσεις, τα αγαπημένα, το ιστορικό και η ταυτότητα της συσκευής. Έπειτα επανεκκινήστε το Kaze.';
  @override
  String get resetIdentity => 'Επαναφορά ταυτότητας συσκευής';
  @override
  String get resetWarning => 'Το Kaze θα δημιουργήσει μια νέα ταυτότητα για αυτή τη συσκευή. Οι άλλες συσκευές θα πρέπει να την επαληθεύσουν ξανά.';
  @override
  String get fingerprint => 'Αποτύπωμα πιστοποιητικού (SHA-256)';
  @override
  String get certificate => 'Πιστοποιητικό';
  @override
  String get publicKey => 'Δημόσιο κλειδί';
}

// Path: changelogPage
class _Translations$changelogPage$el extends Translations$changelogPage$en {
  _Translations$changelogPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Η φόρτωση του ιστορικού αλλαγών απέτυχε.';
  @override
  String get translation => 'Μετάφραση';
  @override
  String get mobile => 'Κινητά';
  @override
  String get desktop => 'Υπολογιστές';
  @override
  String get breaking => 'Αλλαγή που επηρεάζει τη συμβατότητα';
  @override
  String get other => 'Άλλες αλλαγές';
  @override
  String get fixes => 'Διορθώσεις σφαλμάτων';
  @override
  String get performance => 'Επιδόσεις';
  @override
  String get security => 'Ασφάλεια';
  @override
  String get features => 'Νέες δυνατότητες';
  @override
  String get title => 'Ιστορικό αλλαγών';
  @override
  String get preview => 'Προεπισκόπηση του Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Στην Εξερεύνηση αρχείων επιλέξτε φάκελο για την επόμενη παρτίδα αρχείων.',
      'Μοιραστείτε αρχεία από μια εφαρμογή Android ή επιλέξτε τα στο Kaze και στείλτε τα σε πολλές συσκευές.',
      'Το Kaze διατηρεί την αρχική ημερομηνία τροποποίησης, εφόσον το υποστηρίζουν η προέλευση και ο προορισμός.',
    ],
    '0.1.0-beta.1': [
      'Οι αγαπημένες συσκευές παραμένουν ορατές ακόμα και εκτός σύνδεσης. Μόνο οι επιλεγμένες συσκευές που είναι συνδεδεμένες λαμβάνουν αρχεία.',
      'Όταν συνδέεστε μέσω διεύθυνσης IP, επιλέξτε το αστέρι για να ελέγξετε τη συσκευή και να την προσθέσετε στα αγαπημένα.',
      'Στο τηλέφωνο ή το tablet, πατήστε το βέλος δίπλα στον παραλήπτη για να αλλάξετε συσκευή χωρίς να χάσετε την επιλογή αρχείων.',
      'Αν κάποια κοινόχρηστα αρχεία δεν ανοίγουν, το Kaze σας ειδοποιεί. Τα υπόλοιπα παραμένουν έτοιμα για αποστολή.',
    ],
    '0.1.0-alpha.8': [
      'Στο τηλέφωνο, πατήστε το εικονίδιο της συσκευής στο επάνω μέρος για να δείτε τα στοιχεία δικτύου ή να ενεργοποιήσετε και να απενεργοποιήσετε τη λήψη.',
      'Σε κάθε συσκευή ανοίξτε τις λεπτομέρειες της άλλης και ενεργοποιήστε την επιλογή «Συγχρονισμός προχείρου». Στείλτε κείμενο ή υποστηριζόμενα αρχεία από το «Πρόχειρο» και επικολλήστε τα στην άλλη συσκευή. Η αντιγραφή από μόνη της δεν στέλνει τίποτα.',
      'Στα Windows, από το μενού λήψης μπορείτε να ελέγξετε ή να ακυρώσετε την επιλογή φακέλου για την επόμενη παρτίδα. Ο προεπιλεγμένος φάκελος δεν αλλάζει.',
      'Ανοίξτε μια μεταφορά στο ιστορικό για να δείτε ποια αρχεία έφτασαν, ακόμα κι αν η μεταφορά ακυρώθηκε ή έφτασε μόνο μέρος της παρτίδας.',
      'Αν αποτύχει μια μεταφορά, το Kaze εξηγεί τι συνέβη και τι μπορείτε να κάνετε.',
      'Κατεβάστε το αυτόνομο Kaze CLI για Windows, macOS ή Linux για να στέλνετε αρχεία, φακέλους και κείμενο από το τερματικό.',
    ],
    '0.1.0-alpha.7': [
      'Σε tablet με μία στήλη, επιλέξτε αρχεία και πολυμέσα πάνω από τη λίστα των συσκευών. Οι κοντινές συσκευές εμφανίζονται από κάτω μόλις εντοπιστούν.',
      'Στην προβολή δύο στηλών, πατήστε τη γραμμή μιας συσκευής για να την επιλέξετε. Με το αστέρι διαχειρίζεστε τα αγαπημένα και με το κουμπί πληροφοριών βλέπετε τις λεπτομέρειες.',
      'Σε tablet με δύο στήλες, πατήστε «Αποστολή» χωρίς να επιλέξετε συσκευή. Μπορείτε να διαλέξετε έναν ή περισσότερους παραλήπτες ή να κλείσετε το πλαίσιο διατηρώντας το πρόχειρο μήνυμα και τα αρχεία σας.',
      'Όταν περιστρέφετε το tablet, τα αρχεία και οι παραλήπτες παραμένουν επιλεγμένα ακόμα και με ανοιχτά τα αγαπημένα.',
    ],
    '0.1.0-alpha.6': [
      'Στον υπολογιστή, κάντε κλικ στην «Αποστολή» για να επιλέξετε μία ή περισσότερες συσκευές. Αν έχετε ήδη επιλέξει, η αποστολή ξεκινά αμέσως. Το Kaze θυμάται την επιλογή σας για την επόμενη παρτίδα.',
      'Στον υπολογιστή, κάντε κλικ στη γραμμή μιας συσκευής για να την επιλέξετε. Το αστέρι και το κουμπί πληροφοριών δεν αλλάζουν την επιλογή σας.',
      'Οι λεπτομέρειες συσκευής, το ιστορικό και οι ρυθμίσεις χρησιμοποιούν τις ίδιες μεταβάσεις και ακολουθούν τη ρύθμιση περιορισμού κίνησης του συστήματος.',
      'Παρακολουθήστε την πρόοδο κάθε αρχείου. Όταν κλείσετε τα αποτελέσματα, τα στοιχεία που δεν έχετε στείλει παραμένουν επιλεγμένα.',
      'Ανοίξτε μια μεταφορά στο ιστορικό για να δείτε τα αρχεία της. Παλαιότερες λήψεις χωρίς αριθμό παρτίδας εμφανίζονται ξεχωριστά.',
      'Στο Android αποθηκεύστε τα αρχεία που λαμβάνετε στον φάκελο «Λήψεις» του συστήματος. Οι φωτογραφίες από τη συλλογή διατηρούν την ημερομηνία τροποποίησης όταν είναι διαθέσιμη.',
      'Από έναν κοινόχρηστο σύνδεσμο μπορείτε να κατεβάσετε τα επιλεγμένα αρχεία ή ολόκληρη την παρτίδα ως ZIP.',
      'Επιλέξτε το APK Android που ταιριάζει στη συσκευή σας για μικρότερη λήψη ενημέρωσης.',
    ],
    '0.1.0-alpha.5': [
      'Αναζητήστε το νέο εικονίδιο με το ριγωτό σκιουράκι στον υπολογιστή και το τηλέφωνό σας.',
      'Δοκιμάστε την καστανή παλέτα σε φωτεινό ή σκοτεινό θέμα. Επιλέξτε Kaze στις Ρυθμίσεις → Χρώμα.',
      'Στο Android το σκιουράκι εμφανίζεται επίσης στα θεματικά εικονίδια, στις γρήγορες ρυθμίσεις και στις ειδοποιήσεις μεταφοράς.',
      'Στο macOS, το προηγούμενο αποτέλεσμα εξαφανίζεται από το εικονίδιο στο Dock όταν κλείσετε τα αποτελέσματα ή ξεκινήσετε νέα μεταφορά.',
    ],
    '0.1.0-alpha.4': [
      'Σε οριζόντια προβολή στο τηλέφωνο, τα αρχεία και οι κοντινές συσκευές εμφανίζονται δίπλα δίπλα. Το κουμπί αποστολής παραμένει ορατό κατά την κύλιση.',
      'Περιστρέψτε το tablet ή αλλάξτε το μέγεθος της διαιρεμένης προβολής χωρίς να χάσετε τα επιλεγμένα αρχεία και τις συσκευές. Τα πλατιά παράθυρα εμφανίζουν δύο στήλες.',
      'Περιηγηθείτε στις φωτογραφίες που μοιραστήκατε από το Android ενώ οι μικρογραφίες φορτώνονται στο παρασκήνιο.',
      'Όταν κλείνετε το πλαίσιο κοινής χρήσης, δεν εμφανίζεται πλέον στιγμιαία μια άλλη συσκευή ή η κενή αρχική οθόνη του Kaze.',
      'Κατά τον έλεγχο των εισερχόμενων αρχείων, ακόμα και τα μεγάλα ονόματα μένουν σε μία γραμμή.',
    ],
    '0.1.0-alpha.3': [
      'Παρακολουθήστε την πρόοδο στην οθόνη μεταφοράς και ανοίξτε τον φάκελο προορισμού από τη γραμμή της συσκευής.',
      'Δείτε τα αρχεία, τα μηνύματα και τους συνδέσμους που λάβατε χωρίς να φύγετε από την οθόνη μεταφοράς. Όταν τελειώσετε, επιστρέφετε στην προηγούμενη επιλογή σας.',
      'Όταν μοιράζεστε κάτι από άλλη εφαρμογή Android, η αρχική εφαρμογή παραμένει ορατή πίσω από το πλαίσιο του Kaze.',
      'Βρείτε το Kaze στο μενού «Αποστολή προς» της Εξερεύνησης αρχείων των Windows.',
    ],
    '0.1.0-alpha.2': [
      'Αλλάξτε το μέγεθος, μεγιστοποιήστε ή επαναφέρετε το παράθυρο του υπολογιστή. Οι κοντινές συσκευές και τα επιλεγμένα αρχεία παραμένουν δίπλα δίπλα.',
      'Ενεργοποιήστε την «Απομνημόνευση μεγέθους και θέσης παραθύρου» στις ρυθμίσεις για να ανοίγει το Kaze στο τελευταίο μέγεθος που είχε πριν από τη μεγιστοποίηση.',
    ],
    '0.1.0-alpha.1': [
      'Στείλτε αρχεία από τον υπολογιστή ή επιλέξτε φάκελο για την επόμενη παρτίδα εισερχόμενων αρχείων.',
      'Κάντε κοινή χρήση από μια εφαρμογή στο τηλέφωνο, ελέγξτε τα επιλεγμένα στοιχεία και επιλέξτε μία ή περισσότερες συσκευές.',
      'Η αρχική ημερομηνία τροποποίησης διατηρείται αν το υποστηρίζουν η προέλευση και ο προορισμός.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$el extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Τι νέο υπάρχει στην έκδοση ${version}';
  @override
  late final _Translations$whatsNewPage$changes$el changes = _Translations$whatsNewPage$changes$el._(_root);
}

// Path: aliasGenerator
class _Translations$aliasGenerator$el extends Translations$aliasGenerator$en {
  _Translations$aliasGenerator$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get adjectives => [
    'Λατρευτό',
    'Πανεμορφο',
    'Μεγάλο',
    'Λαμπερό',
    'Ζουμερό',
    'Καλοπροαίρετο',
    'Δροσερό',
    'Χαριτωμένο',
    'Πονηρό',
    'Καταχθώνιο',
    'Ενεργητικό',
    'Αποτελεσματικό',
    'Φανταστικό',
    'Γρήγορο',
    'Ντροπαλό',
    'Φρέσκο',
    'Καλό',
    'Υπέροχο',
    'Εξαιρετικό',
    'Τεμπέλικο',
    'Θερμό',
    'Ψυχρό',
    'Νευρικό',
    'Ήρεμο',
    'Καθαρό',
    'Ομορφο',
    'Υπομονετικο',
    'Αρκετά',
    'Χαρούμενο',
    'Πλούσιο',
    'Μυστικό',
    'Έξυπνο',
    'Ανυπόμονο',
    'Οκνηρό',
    'Νυσταγμένο',
    'Ισχυρό',
    'Τακτοποιημένο',
    'Σοφό',
  ];
  @override
  List<String> get fruits => [
    'Μήλο',
    'Αβοκάντο',
    'Μανταρίνι',
    'Βατόμουρο',
    'Σκόρδο',
    'Μπρόκολο',
    'Καρότο',
    'Κεράσι',
    'Μαρούλι',
    'Σταφύλι',
    'Λεμόνι',
    'Λάχανο',
    'Μάνγκο',
    'Πεπόνι',
    'Μανιτάρι',
    'Κρεμμύδι',
    'Πορτοκάλι',
    'Κολοκύθι',
    'Ροδάκινο',
    'Αχλάδι',
    'Καρπούζι',
    'Κάστανο',
    'Πράσο',
    'Ακτινίδιο',
    'Σύκο',
    'Αγγούρι',
  ];

  /// In some languages, the adjective must be last.
  @override
  String combination({required Object adjective, required Object fruit}) => '${adjective} ${fruit}';
}

// Path: dialogs
class _Translations$dialogs$el extends Translations$dialogs$en {
  _Translations$dialogs$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$el addFile = _Translations$dialogs$addFile$el._(_root);
  @override
  late final _Translations$dialogs$openFile$el openFile = _Translations$dialogs$openFile$el._(_root);
  @override
  late final _Translations$dialogs$addressInput$el addressInput = _Translations$dialogs$addressInput$el._(_root);
  @override
  late final _Translations$dialogs$cancelSession$el cancelSession = _Translations$dialogs$cancelSession$el._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$el cannotOpenFile = _Translations$dialogs$cannotOpenFile$el._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$el encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$el._(_root);
  @override
  late final _Translations$dialogs$errorDialog$el errorDialog = _Translations$dialogs$errorDialog$el._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$el favoriteDialog = _Translations$dialogs$favoriteDialog$el._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$el favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$el._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$el favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$el._(_root);
  @override
  late final _Translations$dialogs$fileInfo$el fileInfo = _Translations$dialogs$fileInfo$el._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$el fileNameInput = _Translations$dialogs$fileNameInput$el._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$el historyClearDialog = _Translations$dialogs$historyClearDialog$el._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$el localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$el._(_root);
  @override
  late final _Translations$dialogs$messageInput$el messageInput = _Translations$dialogs$messageInput$el._(_root);
  @override
  late final _Translations$dialogs$noFiles$el noFiles = _Translations$dialogs$noFiles$el._(_root);
  @override
  late final _Translations$dialogs$noPermission$el noPermission = _Translations$dialogs$noPermission$el._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$el notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$el._(_root);
  @override
  late final _Translations$dialogs$qr$el qr = _Translations$dialogs$qr$el._(_root);
  @override
  late final _Translations$dialogs$quickActions$el quickActions = _Translations$dialogs$quickActions$el._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$el quickSaveNotice = _Translations$dialogs$quickSaveNotice$el._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$el quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$el._(_root);
  @override
  late final _Translations$dialogs$pin$el pin = _Translations$dialogs$pin$el._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$el sendModeHelp = _Translations$dialogs$sendModeHelp$el._(_root);
  @override
  late final _Translations$dialogs$zoom$el zoom = _Translations$dialogs$zoom$el._(_root);
}

// Path: sanitization
class _Translations$sanitization$el extends Translations$sanitization$en {
  _Translations$sanitization$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Το όνομα του αρχείου δεν μπορεί να είναι κενό';
  @override
  String get invalid => 'Το όνομα του αρχείου περιέχει μη έγκυρους χαρακτήρες';
}

// Path: tray
class _Translations$tray$el extends Translations$tray$en {
  _Translations$tray$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Έξοδος από το Kaze';
  @override
  String get closeWindows => 'Έξοδος';
}

// Path: web
class _Translations$web$el extends Translations$web$en {
  _Translations$web$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Εισαγωγή PIN';
  @override
  String get invalidPin => 'Μη έγκυρο PIN';
  @override
  String get tooManyAttempts => 'Πάρα πολλές προσπάθειες';
  @override
  String get rejected => 'Απορρίφθηκε';
  @override
  String get files => 'Αρχεία';
  @override
  String get fileName => 'Όνομα αρχείου';
  @override
  String get size => 'Μέγεθος';
}

// Path: assetPicker
class _Translations$assetPicker$el extends Translations$assetPicker$en {
  _Translations$assetPicker$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Επιβεβαίωση';
  @override
  String get cancel => 'Ακύρωση';
  @override
  String get edit => 'Επεξεργασία';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Η φόρτωση απέτυχε';
  @override
  String get original => 'Πρωτότυπο';
  @override
  String get preview => 'Προεπισκόπηση';
  @override
  String get select => 'Επιλογή';
  @override
  String get emptyList => 'Κενή λίστα';
  @override
  String get unSupportedAssetType => 'Μη υποστηριζόμενος τύπος αρχείου.';
  @override
  String get unableToAccessAll => 'Δεν είναι δυνατή η πρόσβαση σε όλα τα αρχεία της συσκευής';
  @override
  String get viewingLimitedAssetsTip => 'Προβολή μόνο των αρχείων και άλμπουμ που είναι προσβάσιμα από την εφαρμογή.';
  @override
  String get changeAccessibleLimitedAssets => 'Αλλαγή προσβάσιμων αρχείων';
  @override
  String get accessAllTip =>
      'Η εφαρμογή μπορεί να έχει πρόσβαση μόνο σε ορισμένα αρχεία στη συσκευή. Μεταβείτε στις ρυθμίσεις συστήματος και επιτρέψτε στην εφαρμογή να έχει πρόσβαση σε όλα τα μέσα της συσκευής.';
  @override
  String get goToSystemSettings => 'Μεταβείτε στις ρυθμίσεις συστήματος';
  @override
  String get accessLimitedAssets => 'Συνεχίστε με περιορισμένη πρόσβαση';
  @override
  String get accessiblePathName => 'Προσβάσιμα αρχεία';
  @override
  String get sTypeAudioLabel => 'Ήχος';
  @override
  String get sTypeImageLabel => 'Εικόνα';
  @override
  String get sTypeVideoLabel => 'Βίντεο';
  @override
  String get sTypeOtherLabel => 'Άλλα μέσα';
  @override
  String get sActionPlayHint => 'αναπαραγωγή';
  @override
  String get sActionPreviewHint => 'προεπισκόπηση';
  @override
  String get sActionSelectHint => 'επιλογή';
  @override
  String get sActionSwitchPathLabel => 'αλλαγή διαδρομής';
  @override
  String get sActionUseCameraHint => 'χρήση κάμερας';
  @override
  String get sNameDurationLabel => 'διάρκεια';
  @override
  String get sUnitAssetCountLabel => 'πλήθος';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$el extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP:';
  @override
  String get port => 'Θύρα:';
  @override
  String get alias => 'Όνομα συσκευής:';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$el extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Ερώτηση κάθε φορά';
  @override
  String get favorites => 'Μόνο αγαπημένα';
  @override
  String get on => 'Όλες οι συσκευές';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$el extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Επιλογή περιεχομένου';
  @override
  String get contentHint => 'Αρχεία, φάκελοι, φωτογραφίες ή κείμενο';
  @override
  String get receiverOff => 'Η λήψη είναι ανενεργή';
  @override
  String get stoppingReceiver => 'Διακοπή λήψης…';
  @override
  String get receiverInUse => 'Μπορείτε να αλλάξετε τη ρύθμιση όταν τελειώσουν οι μεταφορές και η κοινή χρήση.';
  @override
  String get receiverChanged => 'Η κατάσταση λήψης άλλαξε. Ελέγξτε την και δοκιμάστε ξανά.';
  @override
  String get receiverStopFailed => 'Δεν επιβεβαιώθηκε η διακοπή λήψης.';
  @override
  String selected({required Object n}) => 'Επιλεγμένα: ${n}';
  @override
  String get clear => 'Εκκαθάριση';
  @override
  String get cleared => 'Η επιλογή εκκαθαρίστηκε';
  @override
  String get undo => 'Αναίρεση';
  @override
  String get newDevice => 'Προσθήκη συσκευής';
  @override
  String get to => 'Αποστολή σε';
  @override
  String several({required Object n}) => 'Αποστολή σε ${n} συσκευές';
  @override
  String get link => 'Σύνδεσμος';
  @override
  String get browse => 'Αναζήτηση αρχείων';
  @override
  String get browseHint => 'Επιλέξτε πολλά αρχεία από τον διάλογο του συστήματος';
  @override
  String get folder => 'Επιλογή φακέλου';
  @override
  String get folderHint => 'Περιλαμβάνει και τα αρχεία των υποφακέλων';
  @override
  String get emptyFolder => 'Δεν υπάρχουν αρχεία για αποστολή σε αυτόν τον φάκελο.';
  @override
  String get receive => 'Να γίνει λήψη των αρχείων;';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$el extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Προς αποστολή';
  @override
  String get empty => 'Δεν έχετε επιλέξει κάτι ακόμα';
  @override
  String pasteHint({required Object shortcut}) => 'Πατήστε ${shortcut} για επικόλληση αρχείων, εικόνων ή κειμένου';
  @override
  String get remove => 'Αφαίρεση από την επιλογή';
  @override
  String get clear => 'Εκκαθάριση επιλογής';
  @override
  String get title => 'Επιλογή';
  @override
  String files({required Object files}) => 'Επιλεγμένα: ${files}';
  @override
  String size({required Object size}) => 'Μέγεθος: ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$el extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Κάμερα';
  @override
  String get albums => 'Άλμπουμ';
  @override
  String get images => 'Εικόνες';
  @override
  String get audio => 'Ήχος';
  @override
  String get videos => 'Βίντεο';
  @override
  String get otherFiles => 'Άλλα αρχεία';
  @override
  String get file => 'Αρχείο';
  @override
  String get folder => 'Φάκελος';
  @override
  String get media => 'Μέσα';
  @override
  String get text => 'Κείμενο';
  @override
  String get app => 'Εφαρμογή';
  @override
  String get clipboard => 'Πρόχειρο';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$el extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Ένας παραλήπτης';
  @override
  String get multiple => 'Πολλαπλοί παραλήπτες';
  @override
  String get link => 'Κοινή χρήση με σύνδεσμο';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$el extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Γενικά';
  @override
  String get brightness => 'Θέμα';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$el brightnessOptions = _Translations$settingsTab$general$brightnessOptions$el._(
    _root,
  );
  @override
  String get color => 'Χρώμα';
  @override
  late final _Translations$settingsTab$general$colorOptions$el colorOptions = _Translations$settingsTab$general$colorOptions$el._(_root);
  @override
  String get language => 'Γλώσσα';
  @override
  late final _Translations$settingsTab$general$languageOptions$el languageOptions = _Translations$settingsTab$general$languageOptions$el._(_root);
  @override
  String get saveWindowPlacement => 'Αποθήκευση θέσης παραθύρου κατά την έξοδο';
  @override
  String get saveWindowPlacementWindows => 'Απομνημόνευση μεγέθους και θέσης παραθύρου';
  @override
  String get alwaysOnTop => 'Πάντα σε πρώτο πλάνο';
  @override
  String get alwaysOnTopUnavailable => 'Δεν υποστηρίζεται στο Wayland';
  @override
  String get minimizeToTray => 'Ελαχιστοποίηση στην περιοχή ειδοποιήσεων ή στη γραμμή μενού κατά το κλείσιμο';
  @override
  String get launchAtStartup => 'Αυτόματη εκκίνηση μετά τη σύνδεση';
  @override
  String get launchMinimized => 'Κρυφή εκκίνηση κατά τη σύνδεση';
  @override
  String get showInContextMenu => 'Εμφάνιση του Kaze στα μενού της Εξερεύνησης αρχείων';
  @override
  String get contextMenuHint =>
      'Κάντε δεξί κλικ στα αρχεία και επιλέξτε «Αποστολή προς» → Kaze. Για λήψη σε έναν φάκελο, κάντε δεξί κλικ σε κενό σημείο του.';
  @override
  String get softwareRendering => 'Απόδοση μέσω λογισμικού';
  @override
  String get softwareRenderingDescription =>
      'Χρησιμοποιήστε το αν το παράθυρο μένει κενό, εμφανίζει σφάλματα ή κλείνει κατά την εκκίνηση. Ισχύει μετά από επανεκκίνηση.';
  @override
  String get animations => 'Κινήσεις';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$el extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Λήψη';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Αυτόματο κλείσιμο μετά τη μεταφορά';
  @override
  String get destination => 'Φάκελος αποθήκευσης';
  @override
  String get downloads => 'Λήψεις';
  @override
  String get saveToGallery => 'Αποθήκευση πολυμέσων στη συλλογή';
  @override
  String get saveToHistory => 'Αποθήκευση στο ιστορικό';
  @override
  String get verifyChecksums => 'Επαλήθευση αθροισμάτων ελέγχου κατά τη λήψη αρχείων';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$el extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Αποστολή';
  @override
  String get shareViaLinkAutoAccept => 'Αυτόματη αποδοχή αιτημάτων κοινής χρήσης με σύνδεσμο';
  @override
  String get createChecksums => 'Δημιουργία αθροισμάτων ελέγχου κατά την αποστολή αρχείων';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$el extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Δίκτυο';
  @override
  String get needRestart => 'Επανεκκινήστε τη λήψη για να εφαρμοστούν οι αλλαγές';
  @override
  String get server => 'Λήψη αρχείων';
  @override
  String get alias => 'Όνομα συσκευής';
  @override
  String get deviceType => 'Τύπος συσκευής';
  @override
  late final _Translations$settingsTab$network$deviceTypes$el deviceTypes = _Translations$settingsTab$network$deviceTypes$el._(_root);
  @override
  String get deviceModel => 'Μοντέλο συσκευής';
  @override
  String get port => 'Θύρα';
  @override
  String get network => 'Δίκτυο';
  @override
  late final _Translations$settingsTab$network$networkOptions$el networkOptions = _Translations$settingsTab$network$networkOptions$el._(_root);
  @override
  String get discoveryTimeout => 'Χρονικό όριο αναζήτησης (ms)';
  @override
  String get invalidTimeout => 'Εισαγάγετε έναν θετικό ακέραιο αριθμό χιλιοστών του δευτερολέπτου.';
  @override
  String get useSystemName => 'Χρήση του ονόματος του συστήματος';
  @override
  String get generateRandomAlias => 'Δημιουργία ονόματος συσκευής';
  @override
  String portWarning({required Object defaultPort}) => 'Αν αλλάξετε θύρα, άλλες συσκευές ενδέχεται να μη σας εντοπίζουν. Προεπιλογή: ${defaultPort}.';
  @override
  String get encryption => 'Κρυπτογράφηση';
  @override
  String get multicastGroup => 'Διεύθυνση πολυεκπομπής';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Αν αλλάξετε τη διεύθυνση πολυεκπομπής, άλλες συσκευές ενδέχεται να μη σας εντοπίζουν. Προεπιλογή: ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$el extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Άλλα';
  @override
  String get support => 'Υποστηρίξτε το LocalSend';
  @override
  String get donate => 'Δωρεά';
  @override
  String get privacyPolicy => 'Πολιτική Απορρήτου';
  @override
  String get termsOfUse => 'Όροι Χρήσης';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$el extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Η ενέργεια δεν ολοκληρώθηκε. Ελέγξτε τα δικαιώματά σας ή εξετάστε τις ρυθμίσεις του τείχους προστασίας.';
  @override
  String confirm({required Object port}) =>
      'Οι κανόνες επιτρέπουν εισερχόμενες συνδέσεις TCP και UDP στη θύρα ${port} σε όλα τα προφίλ δικτύου. Τα Windows θα ζητήσουν δικαιώματα διαχειριστή.';
  @override
  String get preview => 'Έλεγχος εντολών τείχους προστασίας';
  @override
  String get symptom => 'Μπορώ να στείλω αλλά όχι να λάβω';
  @override
  String solution({required Object port}) => 'Ελέγξτε αν το τείχος προστασίας επιτρέπει στο Kaze να δέχεται συνδέσεις TCP και UDP στη θύρα ${port}.';
  @override
  String get openFirewall => 'Άνοιγμα ρυθμίσεων τείχους προστασίας';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$el extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Δεν βρίσκω μια συσκευή';
  @override
  String get solution =>
      'Συνδέστε τις δύο συσκευές στο ίδιο τοπικό δίκτυο. Συγκρίνετε τη θύρα, τη διεύθυνση πολυεκπομπής και την κρυπτογράφηση. Μπορείτε επίσης να συνδεθείτε μέσω IP από τη λίστα συσκευών.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$el extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Καμία συσκευή δεν μπορεί να συνδεθεί';
  @override
  String get solution =>
      'Βεβαιωθείτε ότι η λήψη είναι ενεργή και στις δύο συσκευές. Μερικά δίκτυα επισκεπτών απομονώνουν τις συσκευές. Δοκιμάστε ένα δίκτυο που επιτρέπει την επικοινωνία μεταξύ τους.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$el extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Άνοιγμα αρχείου';
  @override
  String get showInFolder => 'Προβολή στον φάκελο';
  @override
  String get info => 'Πληροφορίες';
  @override
  String get deleteFromHistory => 'Διαγραφή από το ιστορικό';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$el extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Όνομα';
  @override
  String get version => 'Έκδοση';
  @override
  String protocol({required Object version}) => 'Πρωτόκολλο v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$el extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Στοιχεία σύνδεσης';
  @override
  String get copy => 'Αντιγραφή διεύθυνσης και θύρας';
  @override
  String get encrypted => 'Κρυπτογραφημένη σύνδεση';
  @override
  String get unencrypted => 'Μη κρυπτογραφημένη σύνδεση';
  @override
  String get mixed => 'Μερικές διευθύνσεις δεν χρησιμοποιούν κρυπτογράφηση';
  @override
  String get unavailable => 'Δεν υπάρχει διαθέσιμη τοπική διεύθυνση';
  @override
  String get you => 'Εσείς';
  @override
  String get outgoing => 'Από αυτή τη συσκευή';
  @override
  String get incoming => 'Από την άλλη συσκευή';
  @override
  String get unreachable => 'Δεν ήταν δυνατή η σύνδεση σε καμία διεύθυνση';
  @override
  String get works => 'Λειτουργεί';
  @override
  String get notTested => 'Δεν δοκιμάστηκε';
  @override
  String get failed => 'Απέτυχε';
  @override
  String get notSeen => 'Δεν εντοπίστηκε';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$el extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ιστορικό συνδέσεων';
  @override
  String get empty => 'Δεν έχουν καταγραφεί ακόμα συνδέσεις.';
  @override
  String get refresh => 'Ανανέωση ιστορικού';
  @override
  String get copy => 'Αντιγραφή ιστορικού συνδέσεων';
  @override
  String outbound({required Object protocol, required Object host}) => 'Σύνδεση μέσω ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Αποτυχία σύνδεσης μέσω ${protocol} (${host}): ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Εισερχόμενη σύνδεση μέσω ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Λήψη ανακοίνωσης πολυεκπομπής (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$el extends Translations$progressPage$total$en {
  _Translations$progressPage$total$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$el title = _Translations$progressPage$total$title$el._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Αρχεία: ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Μέγεθος: ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Ταχύτητα: ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$el extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('el'))(
    m,
    other: '${m} λ.',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('el'))(
    h,
    other: '${h} ώ.',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$el extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$el v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$el._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$el extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Προσθήκη στην επιλογή';
  @override
  String get content => 'Τι θέλετε να προσθέσετε;';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$el extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Άνοιγμα αρχείου';
  @override
  String get content => 'Να ανοίξει το αρχείο που λάβατε;';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$el extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Σύνδεση σε συσκευή';
  @override
  String get hashtag => 'Χάσταγκ';
  @override
  String get ip => 'Διεύθυνση IP';
  @override
  String get recentlyUsed => 'Χρησιμοποιήθηκε πρόσφατα: ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$el extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Να διακοπεί η μεταφορά;';
  @override
  String get content => 'Τα αρχεία που δεν έχουν μεταφερθεί πλήρως θα πρέπει να σταλούν ξανά.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$el extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Το αρχείο δεν ανοίγει';
  @override
  String content({required Object file}) => 'Ελέγξτε αν το αρχείο «${file}» μετακινήθηκε, μετονομάστηκε ή διαγράφηκε.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$el extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Η κρυπτογράφηση απενεργοποιήθηκε';
  @override
  String get content => 'Με την κρυπτογράφηση απενεργοποιημένη, οι μεταφορές γίνονται μέσω μη κρυπτογραφημένου HTTP.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$el extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$el extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Αγαπημένα';
  @override
  String get noFavorites => 'Καμία αγαπημένη συσκευή προς το παρόν.';
  @override
  String get addFavorite => 'Προσθήκη';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$el extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Αφαίρεση από τα αγαπημένα';
  @override
  String content({required Object name}) => 'Να αφαιρεθεί η συσκευή «${name}» από τα αγαπημένα;';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$el extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Η συσκευή υπάρχει ήδη στα αγαπημένα. Αποθηκεύστε για να ενημερώσετε τα στοιχεία της.';
  @override
  String get titleAdd => 'Προσθήκη στα αγαπημένα';
  @override
  String get titleEdit => 'Επεξεργασία αγαπημένου';
  @override
  String get name => 'Όνομα συσκευής';
  @override
  String get auto => '(αυτόματα)';
  @override
  String get ip => 'Διεύθυνση IP';
  @override
  String get port => 'Θύρα';
  @override
  String get invalidPort => 'Εισαγάγετε έναν ακέραιο αριθμό από 1 έως 65535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$el extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Πληροφορίες αρχείου';
  @override
  String get fileName => 'Όνομα αρχείου:';
  @override
  String get path => 'Διαδρομή:';
  @override
  String get size => 'Μέγεθος:';
  @override
  String get sender => 'Αποστολέας:';
  @override
  String get time => 'Ώρα:';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$el extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Μετονομασία αρχείου';
  @override
  String original({required Object original}) => 'Πρωτότυπο: ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$el extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Εκκαθάριση ιστορικού';
  @override
  String get content => 'Να διαγραφεί όλο το ιστορικό;';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$el extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Οι ρυθμίσεις δεν άνοιξαν. Ελέγξτε χειροκίνητα τα δικαιώματα του Kaze.';
  @override
  String get title => 'Να επιτρέπεται η πρόσβαση στο τοπικό δίκτυο';
  @override
  String get description =>
      'Για να εντοπίζετε κοντινές συσκευές και να μεταφέρετε αρχεία, επιτρέψτε στο Kaze την πρόσβαση στο τοπικό δίκτυο από τις ρυθμίσεις συστήματος.';
  @override
  String get gotoSettings => 'Άνοιγμα ρυθμίσεων';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$el extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Πληκτρολογήστε το μήνυμα';
  @override
  String get multiline => 'Πολλαπλών γραμμών';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$el extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Κανένα αρχείο δεν επιλέχθηκε';
  @override
  String get content => 'Παρακαλώ επιλέξτε τουλάχιστον ένα αρχείο.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$el extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Χωρίς άδεια';
  @override
  String get content => 'Δεν επιτρέπεται η πρόσβαση. Ελέγξτε τα δικαιώματα του Kaze στις ρυθμίσεις.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$el extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Μη διαθέσιμο';
  @override
  String get content => 'Αυτό το χαρακτηριστικό είναι διαθέσιμο μόνο σε:';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$el extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Κώδικας QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$el extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Μαζική μετονομασία';
  @override
  String get counter => 'Αρίθμηση';
  @override
  String get prefix => 'Πρόθεμα ονόματος';
  @override
  String get padZero => 'Προσθήκη μηδενικών στην αρχή';
  @override
  String get sortBeforeCount => 'Ταξινόμηση πρώτα κατά όνομα';
  @override
  String get random => 'Τυχαία';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$el extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Οποιοσδήποτε στο δίκτυο μπορεί να σας στείλει αρχεία χωρίς προηγούμενη έγκριση.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$el extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Το Kaze θα δέχεται αυτόματα αρχεία από τις αγαπημένες σας συσκευές.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$el extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Όποιος ανοίγει τον σύνδεσμο λήψης θα χρειαστεί αυτό το PIN.';
  @override
  String get receiveHint => 'Για να στείλει κάποιος αρχεία σε αυτή τη συσκευή, θα χρειαστεί αυτό το PIN.';
  @override
  String get field => 'PIN';
  @override
  String get retry => 'Λάθος PIN. Δοκιμάστε ξανά.';
  @override
  String get setTitle => 'Ορισμός PIN';
  @override
  String get title => 'Εισαγωγή PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$el extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Λειτουργίες αποστολής';
  @override
  String get single => 'Αποστολή σε μία συσκευή και εκκαθάριση της επιλογής μόλις τελειώσει η μεταφορά.';
  @override
  String get multiple => 'Διατήρηση της επιλογής για αποστολή και σε άλλες συσκευές.';
  @override
  String get link => 'Μοιραστείτε έναν σύνδεσμο για να κατεβάσει κάποιος στο ίδιο δίκτυο τα επιλεγμένα αρχεία μέσω του προγράμματος περιήγησης.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$el extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Μεγέθυνση συνδέσμου';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$el extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Σύστημα';
  @override
  String get dark => 'Σκοτεινό';
  @override
  String get light => 'Φωτεινό';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$el extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Σύστημα';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Προσαρμοσμένο';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$el extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Σύστημα';
  @override
  String get search => 'Αναζήτηση γλώσσας';
  @override
  String get noResults => 'Δεν βρέθηκε αντίστοιχη γλώσσα';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$el extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Κινητή συσκευή';
  @override
  String get desktop => 'Υπολογιστής';
  @override
  String get web => 'Πρόγραμμα περιήγησης';
  @override
  String get headless => 'Γραμμή εντολών';
  @override
  String get server => 'Διακομιστής';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$el extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Όλα';
  @override
  String get filtered => 'Με φίλτρο';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$el extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Συνολική πρόοδος (${time})';
  @override
  String get finishedError => 'Ολοκληρώθηκε με σφάλμα';
  @override
  String get canceledSender => 'Ακυρώθηκε από τον αποστολέα';
  @override
  String get canceledReceiver => 'Ακυρώθηκε από τον παραλήπτη';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$el extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$el._(TranslationsEl root) : this._root = root, super.internal(root);

  final TranslationsEl _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Η κρυπτογράφηση δεν επιβραδύνει πλέον τις μεταφορές. Έχει ενεργοποιηθεί ξανά σε αυτή τη συσκευή εάν την είχατε απενεργοποιήσει.',
    'Τα αιτήματα από αγαπημένα γίνονται πλέον αποδεκτά αυτόματα. Αυτό είναι ενεργοποιημένο από προεπιλογή και μπορεί να απενεργοποιηθεί στις ρυθμίσεις.',
    'Στο Android, οι μεταφορές συνεχίζονται ενώ η εφαρμογή βρίσκεται στο παρασκήνιο ή η οθόνη είναι σβηστή. Στο iOS, η εφαρμογή πρέπει ακόμα να παραμένει στο προσκήνιο.',
  ];
}
