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
class TranslationsFr extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsFr({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, Translations>? meta,
  }) : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.fr,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ),
       super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <fr>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsFr _root = this; // ignore: unused_field

  @override
  TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'Kaze';
  @override
  late final _Translations$safety$fr safety = _Translations$safety$fr._(_root);
  @override
  late final _Translations$failures$fr failures = _Translations$failures$fr._(_root);
  @override
  late final _Translations$general$fr general = _Translations$general$fr._(_root);
  @override
  late final _Translations$receiveTab$fr receiveTab = _Translations$receiveTab$fr._(_root);
  @override
  late final _Translations$favoriteDevices$fr favoriteDevices = _Translations$favoriteDevices$fr._(_root);
  @override
  late final _Translations$sendTab$fr sendTab = _Translations$sendTab$fr._(_root);
  @override
  late final _Translations$settingsTab$fr settingsTab = _Translations$settingsTab$fr._(_root);
  @override
  late final _Translations$troubleshootPage$fr troubleshootPage = _Translations$troubleshootPage$fr._(_root);
  @override
  late final _Translations$networkInterfacesPage$fr networkInterfacesPage = _Translations$networkInterfacesPage$fr._(_root);
  @override
  late final _Translations$receiveHistoryPage$fr receiveHistoryPage = _Translations$receiveHistoryPage$fr._(_root);
  @override
  late final _Translations$apkPickerPage$fr apkPickerPage = _Translations$apkPickerPage$fr._(_root);
  @override
  late final _Translations$deviceDetailsPage$fr deviceDetailsPage = _Translations$deviceDetailsPage$fr._(_root);
  @override
  late final _Translations$verifyPage$fr verifyPage = _Translations$verifyPage$fr._(_root);
  @override
  late final _Translations$receivePage$fr receivePage = _Translations$receivePage$fr._(_root);
  @override
  late final _Translations$receiveOptionsPage$fr receiveOptionsPage = _Translations$receiveOptionsPage$fr._(_root);
  @override
  late final _Translations$sendPage$fr sendPage = _Translations$sendPage$fr._(_root);
  @override
  late final _Translations$progressPage$fr progressPage = _Translations$progressPage$fr._(_root);
  @override
  late final _Translations$webSharePage$fr webSharePage = _Translations$webSharePage$fr._(_root);
  @override
  late final _Translations$webReceivePage$fr webReceivePage = _Translations$webReceivePage$fr._(_root);
  @override
  late final _Translations$aboutPage$fr aboutPage = _Translations$aboutPage$fr._(_root);
  @override
  late final _Translations$donationPage$fr donationPage = _Translations$donationPage$fr._(_root);
  @override
  late final _Translations$diagnostics$fr diagnostics = _Translations$diagnostics$fr._(_root);
  @override
  late final _Translations$changelogPage$fr changelogPage = _Translations$changelogPage$fr._(_root);
  @override
  late final _Translations$whatsNewPage$fr whatsNewPage = _Translations$whatsNewPage$fr._(_root);
  @override
  late final _Translations$dialogs$fr dialogs = _Translations$dialogs$fr._(_root);
  @override
  late final _Translations$sanitization$fr sanitization = _Translations$sanitization$fr._(_root);
  @override
  late final _Translations$tray$fr tray = _Translations$tray$fr._(_root);
  @override
  late final _Translations$web$fr web = _Translations$web$fr._(_root);
  @override
  late final _Translations$assetPicker$fr assetPicker = _Translations$assetPicker$fr._(_root);
}

// Path: safety
class _Translations$safety$fr extends Translations$safety$en {
  _Translations$safety$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get unverified => 'Appareil non vérifié';
  @override
  String get review => 'Vérifiez la provenance avant d’accepter';
  @override
  String get manual => 'Ouvrez le fichier depuis le gestionnaire de fichiers';
  @override
  String get manualHint => 'Kaze a enregistré ce fichier sans l’ouvrir. Vérifiez son nom et sa provenance avant de l’ouvrir.';
}

// Path: failures
class _Translations$failures$fr extends Translations$failures$en {
  _Translations$failures$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get historyChange => 'Impossible de mettre à jour l’historique. Réessayez.';
  @override
  String get deviceName => 'Impossible de récupérer le nom de l’appareil. Saisissez un nom ou générez-en un.';
  @override
  String get setting => 'Impossible d’enregistrer ce réglage. Réessayez.';
  @override
  String get pinLimit => 'Avant de réessayer, demandez au destinataire de vérifier le code PIN et de redémarrer la réception.';
  @override
  String get clipboardRead => 'Impossible de lire le presse-papiers. Copiez à nouveau l’élément et réessayez.';
  @override
  String get clipboardWrite => 'Impossible de mettre à jour le presse-papiers';
  @override
  String get clipboardWriteHint => 'Le contenu est arrivé dans Kaze. Copiez-le depuis le transfert.';
  @override
  String get clipboardRevoked =>
      'La synchronisation du presse-papiers est désactivée pour cet appareil. Lancez un nouveau transfert pour un envoi classique.';
  @override
  String get clipboardMissing => 'Un fichier copié n’est plus disponible. Copiez-le à nouveau.';
  @override
  String get unreachable => 'Appareil destinataire inaccessible';
  @override
  String get unreachableHint => 'Connectez les deux appareils au même réseau. Sur l’autre appareil, ouvrez Kaze et activez la réception.';
  @override
  String get address => 'Appareil inaccessible';
  @override
  String get addressHint => 'Vérifiez l’adresse et le port. Assurez-vous que l’autre appareil est prêt à recevoir.';
  @override
  String get localAddress => 'Cette adresse est celle de votre appareil';
  @override
  String get localAddressHint => 'Saisissez l’adresse de l’appareil auquel vous voulez vous connecter.';
  @override
  String get identity => 'Impossible de vérifier cet appareil';
  @override
  String get identityHint => 'Comparez les informations de l’appareil avec votre interlocuteur, puis sélectionnez à nouveau l’appareil.';
  @override
  String get timeout => 'Délai de connexion dépassé';
  @override
  String get timeoutHint => 'Vérifiez la connexion des deux appareils et réessayez.';
  @override
  String get interrupted => 'Transfert interrompu';
  @override
  String get interruptedHint =>
      'Vérifiez quels fichiers sont arrivés. Une fois la connexion rétablie, l’expéditeur peut renvoyer les fichiers manquants.';
  @override
  String get busy => 'Le transfert précédent se termine';
  @override
  String get busyHint => 'Réessayez dans quelques instants.';
  @override
  String get expired => 'Demande expirée';
  @override
  String get expiredHint => 'Demandez à l’expéditeur de renvoyer les fichiers.';
  @override
  String get checksum => 'Échec de la vérification du fichier';
  @override
  String get checksumHint => 'Les données reçues ne correspondent pas au fichier d’origine. Relancez le transfert.';
  @override
  String get storage => 'Espace insuffisant';
  @override
  String get storageHint => 'Libérez de l’espace ou choisissez un autre dossier, puis demandez à l’expéditeur de renvoyer les fichiers manquants.';
  @override
  String get save => 'Impossible d’enregistrer le fichier';
  @override
  String get saveHint => 'Vérifiez le dossier de destination et vos droits d’écriture, puis demandez à l’expéditeur de réessayer.';
  @override
  String get unreadable => 'Impossible de lire le fichier';
  @override
  String get unreadableHint => 'Vérifiez que le fichier est toujours disponible, puis sélectionnez-le à nouveau.';
  @override
  String get send => 'Envoi incomplet';
  @override
  String get sendHint => 'Vérifiez les fichiers sélectionnés et l’appareil destinataire, puis réessayez.';
  @override
  String get receive => 'Réception incomplète';
  @override
  String get receiveHint => 'Vérifiez le dossier de destination et le réseau, puis demandez à l’expéditeur de réessayer.';
  @override
  String get notSent => 'Non envoyé';
  @override
  String get notReceived => 'Non reçu';
  @override
  String get unconfirmed => 'Réception non confirmée';
  @override
  String get unconfirmedHint => 'Vérifiez si les fichiers sont arrivés sur l’appareil destinataire avant de les renvoyer.';
  @override
  String get startup => 'Impossible de démarrer Kaze';
  @override
  String get startupHint => 'Fermez Kaze et ouvrez-le à nouveau.';
  @override
  String get receiver => 'Impossible de démarrer la réception. Vérifiez les paramètres réseau et le port, puis réessayez.';
  @override
  String get folder => 'Impossible d’ouvrir le dossier. Vérifiez qu’il existe toujours.';
  @override
  String get gallery => 'Impossible d’ouvrir vos photos. Consultez votre galerie pour voir les éléments enregistrés.';
  @override
  String get destination => 'Impossible d’enregistrer les fichiers dans ce dossier. Choisissez-en un autre.';
  @override
  String get copy => 'Impossible de copier dans le presse-papiers. Réessayez.';
  @override
  String get openLink => 'Impossible d’ouvrir le lien. Vérifiez l’adresse ou copiez-la dans votre navigateur.';
  @override
  String get logs => 'Impossible de charger l’historique des connexions';
  @override
  String get refreshLogs => 'Actualisation impossible. Les données précédentes restent affichées.';
  @override
  String get shareLink => 'Vérifiez le réseau et assurez-vous que la réception est activée, puis réessayez.';
  @override
  String get share => 'Partage impossible. Sélectionnez à nouveau les fichiers ou l’appareil.';
  @override
  String get favorite => 'Impossible de mettre à jour les favoris. Réessayez.';
  @override
  String get nickname => 'Impossible d’enregistrer le surnom. Réessayez.';
  @override
  String get summary => 'Transfert incomplet';
}

// Path: general
class _Translations$general$fr extends Translations$general$en {
  _Translations$general$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get accept => 'Accepter';
  @override
  String get accepted => 'Accepté';
  @override
  String get add => 'Ajouter';
  @override
  String get advanced => 'Avancé';
  @override
  String get cancel => 'Annuler';
  @override
  String get close => 'Fermer';
  @override
  String get confirm => 'Confirmer';
  @override
  String get continueStr => 'Continuer';
  @override
  String get copy => 'Copier';
  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';
  @override
  String get decline => 'Refuser';
  @override
  String get done => 'Terminé';
  @override
  String get delete => 'Supprimer';
  @override
  String get edit => 'Modifier';
  @override
  String get error => 'Erreur';
  @override
  String get example => 'Exemple';
  @override
  String get files => 'Fichiers';
  @override
  String get finished => 'Terminé';
  @override
  String get hide => 'Masquer';
  @override
  String get off => 'Désactivé';
  @override
  String get offline => 'Hors ligne';
  @override
  String get on => 'Activé';
  @override
  String get online => 'En ligne';
  @override
  String get open => 'Ouvrir';
  @override
  String get queue => 'File d’attente';
  @override
  String get quickSave => 'Réception automatique';
  @override
  String get quickSaveFromFavorites => 'Réception automatique des favoris';
  @override
  String get renamed => 'Renommé';
  @override
  String get reset => 'Annuler les modifications';
  @override
  String get restart => 'Redémarrer';
  @override
  String get settings => 'Paramètres';
  @override
  String get skipped => 'Ignoré';
  @override
  String get start => 'Démarrer';
  @override
  String get stop => 'Arrêter';
  @override
  String get save => 'Enregistrer';
  @override
  String get unchanged => 'Inchangé';
  @override
  String get unknown => 'Inconnu';
  @override
  String get noItemInClipboard => 'Le presse-papiers est vide.';
}

// Path: receiveTab
class _Translations$receiveTab$fr extends Translations$receiveTab$en {
  _Translations$receiveTab$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recevoir';
  @override
  late final _Translations$receiveTab$infoBox$fr infoBox = _Translations$receiveTab$infoBox$fr._(_root);
  @override
  late final _Translations$receiveTab$quickSave$fr quickSave = _Translations$receiveTab$quickSave$fr._(_root);
  @override
  String get link => 'Recevoir via un lien';
}

// Path: favoriteDevices
class _Translations$favoriteDevices$fr extends Translations$favoriteDevices$en {
  _Translations$favoriteDevices$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Favoris';
  @override
  String get other => 'Autres appareils';
  @override
  String get missing => 'Introuvable';
  @override
  String offlineGroup({required Object n}) => 'Favoris indisponibles (${n})';
  @override
  String reconnectFailed({required Object n}) => 'Connexion impossible à ${n} appareils';
  @override
  String get reconnect => 'Reconnecter';
  @override
  String get refresh => 'Rechercher à nouveau les favoris indisponibles';
  @override
  String get remembered => 'L’appareil sera de nouveau sélectionné à la reconnexion';
  @override
  String get connect => 'Se connecter';
  @override
  String get save => 'Ajouter aussi aux favoris';
  @override
  String get update => 'Mettre à jour et sélectionner';
  @override
  String get removeFavorite => 'Retirer des favoris';
  @override
  String get ipRequired => 'Saisissez une adresse IP.';
  @override
  String get sticky => 'Même si l’adresse change, Kaze vérifie à la reconnexion qu’il s’agit bien du même appareil.';
  @override
  String get fullAddress => 'Saisir l’adresse IP complète';
  @override
  String get shortAddress => 'Utiliser uniquement le dernier octet';
  @override
  String get editAddress => 'Modifier l’adresse';
  @override
  String get saveAndSelect => 'Enregistrer et sélectionner';
  @override
  String get check => 'Vérifier l’appareil';
  @override
  String get checkHint => 'Vérifiez le nom et l’adresse de l’appareil avant de l’ajouter aux favoris.';
  @override
  String get updateHint => 'Cet appareil figure déjà dans vos favoris. Si vous modifiez l’adresse, son surnom reste inchangé.';
}

// Path: sendTab
class _Translations$sendTab$fr extends Translations$sendTab$en {
  _Translations$sendTab$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get storageFull => 'Espace insuffisant pour ajouter ces éléments. Libérez de l’espace sur cet appareil et réessayez.';
  @override
  String get readFailed => 'Impossible de lire les éléments choisis. Vérifiez leur disponibilité, puis sélectionnez-les à nouveau.';
  @override
  String get mediaFailed => 'Impossible d’ouvrir la photothèque. Réessayez ou choisissez un fichier.';
  @override
  late final _Translations$sendTab$mobile$fr mobile = _Translations$sendTab$mobile$fr._(_root);
  @override
  String get ready => 'Prêt à recevoir';
  @override
  String get startingReceiver => 'Démarrage de la réception…';
  @override
  String get replaceContent => 'Remplacer la sélection';
  @override
  String get dropToReplace => 'Déposez ici pour remplacer la sélection';
  @override
  String get noDevices => 'Aucun appareil à proximité';
  @override
  String get chooseDevice => 'Choisir un appareil';
  @override
  String get connectByIp => 'Connexion par IP';
  @override
  String get preparingShare => 'Préparation du partage…';
  @override
  String get connecting => 'Connexion à l’appareil…';
  @override
  String get scanning => 'Recherche d’appareils à proximité…';
  @override
  String get discoveryHint => 'Ouvrez Kaze sur l’autre appareil et connectez les deux au même réseau.';
  @override
  String sendTo({required Object device}) => 'Envoyer à ${device}';
  @override
  String get ipSuffix => 'Dernier octet';
  @override
  String get dropHere => 'Déposez ici des fichiers ou dossiers';
  @override
  String get selectFiles => 'Choisir des fichiers';
  @override
  String get receiveHere => 'Recevoir le prochain lot ici';
  @override
  String get currentBatch => 'Dernière réception';
  @override
  String get nextBatch => 'Destination du prochain lot';
  @override
  String get restoreFolder => 'Utiliser le dossier par défaut';
  @override
  String get invalidFolder => 'Choisissez un seul dossier existant pour le prochain transfert.';
  @override
  String get shareFailed => 'Certains fichiers partagés n’ont pas pu être ouverts. Sélectionnez-les à nouveau dans Kaze.';
  @override
  String get pickerFailed => 'Impossible d’ouvrir le sélecteur du système. Partagez les fichiers avec Kaze depuis le gestionnaire de fichiers.';
  @override
  String get unreadableSelection => 'Impossible de lire certains fichiers. Sélectionnez-les à nouveau.';
  @override
  String get cameraFailed => 'Impossible de prendre une photo. Réessayez ou choisissez-en une dans Albums.';
  @override
  String get transfers => 'Transferts';
  @override
  String get chooseContent => 'Choisir le contenu à envoyer';
  @override
  String get transfer => 'Transfert';
  @override
  String get attribution => 'Kaze est basé sur LocalSend et maintenu de façon indépendante par Cedarflake.';
  @override
  String get title => 'Envoyer';
  @override
  late final _Translations$sendTab$selection$fr selection = _Translations$sendTab$selection$fr._(_root);
  @override
  late final _Translations$sendTab$picker$fr picker = _Translations$sendTab$picker$fr._(_root);
  @override
  String get shareIntentInfo => 'Vous pouvez aussi choisir des fichiers avec la fonction « Partager » de votre téléphone.';
  @override
  String get nearbyDevices => 'Appareils à proximité';
  @override
  String get thisDevice => 'Cet appareil';
  @override
  String get scan => 'Rechercher des appareils';
  @override
  String get manualSending => 'Envoi manuel';
  @override
  String get sendMode => 'Mode d’envoi';
  @override
  late final _Translations$sendTab$sendModes$fr sendModes = _Translations$sendTab$sendModes$fr._(_root);
  @override
  String get sendModeHelp => 'Aide';
  @override
  String get help => 'Vérifiez que les deux appareils sont sur le même réseau.';
  @override
  String get placeItems => 'Déposez les éléments à partager.';
}

// Path: settingsTab
class _Translations$settingsTab$fr extends Translations$settingsTab$en {
  _Translations$settingsTab$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Paramètres';
  @override
  late final _Translations$settingsTab$general$fr general = _Translations$settingsTab$general$fr._(_root);
  @override
  late final _Translations$settingsTab$receive$fr receive = _Translations$settingsTab$receive$fr._(_root);
  @override
  late final _Translations$settingsTab$send$fr send = _Translations$settingsTab$send$fr._(_root);
  @override
  late final _Translations$settingsTab$network$fr network = _Translations$settingsTab$network$fr._(_root);
  @override
  late final _Translations$settingsTab$other$fr other = _Translations$settingsTab$other$fr._(_root);
  @override
  String get advancedSettings => 'Paramètres avancés';
}

// Path: troubleshootPage
class _Translations$troubleshootPage$fr extends Translations$troubleshootPage$en {
  _Translations$troubleshootPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dépannage';
  @override
  String get subTitle => 'Comparez ces réglages sur les deux appareils.';
  @override
  String get solution => 'Solution';
  @override
  String get fixButton => 'Autoriser les connexions entrantes';
  @override
  late final _Translations$troubleshootPage$firewall$fr firewall = _Translations$troubleshootPage$firewall$fr._(_root);
  @override
  late final _Translations$troubleshootPage$noDiscovery$fr noDiscovery = _Translations$troubleshootPage$noDiscovery$fr._(_root);
  @override
  late final _Translations$troubleshootPage$noConnection$fr noConnection = _Translations$troubleshootPage$noConnection$fr._(_root);
}

// Path: networkInterfacesPage
class _Translations$networkInterfacesPage$fr extends Translations$networkInterfacesPage$en {
  _Translations$networkInterfacesPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Interfaces réseau';
  @override
  String get info =>
      'Par défaut, Kaze utilise tous les réseaux disponibles. Choisissez les réseaux à exclure, puis redémarrez la réception pour appliquer les modifications.';
  @override
  String get preview => 'Aperçu';
  @override
  String get whitelist => 'Liste des réseaux autorisés';
  @override
  String get blacklist => 'Liste des réseaux bloqués';
}

// Path: receiveHistoryPage
class _Translations$receiveHistoryPage$fr extends Translations$receiveHistoryPage$en {
  _Translations$receiveHistoryPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get partial => 'Partiellement terminé';
  @override
  String get timedOut => 'Délai dépassé';
  @override
  String get declined => 'Refusé';
  @override
  String get withdrawn => 'Retiré';
  @override
  String get canceled => 'Annulé';
  @override
  String get failed => 'Échec';
  @override
  String get clipboardFile => 'Fichier du presse-papiers';
  @override
  String get clipboardExpired => 'Fichier du presse-papiers expiré';
  @override
  String get earlier => 'Transferts antérieurs';
  @override
  String itemCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
    n,
    one: '${n} élément',
    other: '${n} éléments',
  );
  @override
  String batchCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
    n,
    one: '${n} transfert',
    other: '${n} transferts',
  );
  @override
  String get title => 'Historique';
  @override
  String get openFolder => 'Ouvrir le dossier';
  @override
  String get deleteHistory => 'Effacer l’historique';
  @override
  String get empty => 'Aucun transfert pour le moment';
  @override
  String get hint => 'Les fichiers et messages envoyés ou reçus s’afficheront ici.';
  @override
  String get disabledHint => 'Dans les paramètres, activez « Enregistrer dans l’historique » pour conserver la trace des nouveaux transferts.';
  @override
  late final _Translations$receiveHistoryPage$entryActions$fr entryActions = _Translations$receiveHistoryPage$entryActions$fr._(_root);
}

// Path: apkPickerPage
class _Translations$apkPickerPage$fr extends Translations$apkPickerPage$en {
  _Translations$apkPickerPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Applications (APK)';
  @override
  String get excludeSystemApps => 'Exclure les applications système';
  @override
  String get excludeAppsWithoutLaunchIntent => 'Exclure les applications qui ne peuvent pas être lancées';
  @override
  String get filters => 'Filtrer les applications';
  @override
  String get noResults => 'Aucune application trouvée';
  @override
  String get loadFailed => 'Impossible de charger les applications';
  @override
  String apps({required Object n}) => 'Applications : ${n}';
}

// Path: deviceDetailsPage
class _Translations$deviceDetailsPage$fr extends Translations$deviceDetailsPage$en {
  _Translations$deviceDetailsPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get clipboardSync => 'Synchroniser le presse-papiers';
  @override
  String get clipboardSyncHint =>
      'Si la synchronisation est activée sur les deux appareils, un envoi via « Presse-papiers » remplace le contenu du presse-papiers de l’autre appareil. Kaze conserve les fichiers pendant 24 h.';
  @override
  String get clipboardNotSaved => 'Réglage non enregistré. La synchronisation reste désactivée.';
  @override
  String get clipboardRevokePending => 'La synchronisation est désactivée pour l’instant. Réessayez d’enregistrer avant de relancer Kaze.';
  @override
  String get clipboardUnavailable => 'Une connexion chiffrée avec vérification de l’identité est nécessaire.';
  @override
  String get title => 'Détails de l’appareil';
  @override
  String get nickname => 'Surnom';
  @override
  String nameWithNickname({required Object nickname, required Object name}) => '${nickname} (${name})';
  @override
  String get nicknameHint => 'Visible uniquement sur cet appareil. Laissez le champ vide pour utiliser le nom de l’appareil.';
  @override
  String get favorite => 'Favori';
  @override
  String get verify => 'Vérifier l’identité';
  @override
  String get verifyHint => 'Vérifiez que les icônes ou les empreintes correspondent sur les deux appareils.';
  @override
  late final _Translations$deviceDetailsPage$info$fr info = _Translations$deviceDetailsPage$info$fr._(_root);
  @override
  late final _Translations$deviceDetailsPage$channels$fr channels = _Translations$deviceDetailsPage$channels$fr._(_root);
  @override
  late final _Translations$deviceDetailsPage$logs$fr logs = _Translations$deviceDetailsPage$logs$fr._(_root);
}

// Path: verifyPage
class _Translations$verifyPage$fr extends Translations$verifyPage$en {
  _Translations$verifyPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vérifier';
  @override
  String get icons => 'Icônes';
  @override
  String get text => 'Texte';
  @override
  String get question => 'L’affichage est-il identique sur l’autre appareil ?';
}

// Path: receivePage
class _Translations$receivePage$fr extends Translations$receivePage$en {
  _Translations$receivePage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get confirmationFailed =>
      'Impossible de confirmer la réception. Redémarrez la réception de fichiers et demandez à l’expéditeur de réessayer.';
  @override
  String subTitle({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
    n,
    one: 'souhaite vous envoyer ${n} fichier',
    other: 'souhaite vous envoyer ${n} fichiers',
  );
  @override
  String get subTitleMessage => 'vous a envoyé un message :';
  @override
  String get subTitleLink => 'vous a envoyé un lien :';
  @override
  String get canceled => 'L’expéditeur a annulé la demande.';
}

// Path: receiveOptionsPage
class _Translations$receiveOptionsPage$fr extends Translations$receiveOptionsPage$en {
  _Translations$receiveOptionsPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get skipped => 'Ignorer';
  @override
  String selected({required Object selected, required Object total}) => 'Sélection : ${selected} sur ${total}';
  @override
  String get title => 'Options de réception';
  @override
  String get destination => _root.settingsTab.receive.destination;
  @override
  String get appDirectory => 'Dossier de l’application';
  @override
  String get saveToGallery => _root.settingsTab.receive.saveToGallery;
  @override
  String get saveToGalleryOff => 'Désactivé automatiquement car le transfert contient des dossiers.';
}

// Path: sendPage
class _Translations$sendPage$fr extends Translations$sendPage$en {
  _Translations$sendPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String calculatingChecksum({required Object curr, required Object n}) => 'Calcul de la somme de contrôle (${curr} / ${n})';
  @override
  String get waiting => 'En attente du destinataire';
  @override
  String get rejected => 'Le destinataire a refusé la demande.';
  @override
  String get tooManyAttempts => 'Trop de tentatives de saisie du code PIN';
  @override
  String get busy => 'Le destinataire traite déjà une autre demande.';
}

// Path: progressPage
class _Translations$progressPage$fr extends Translations$progressPage$en {
  _Translations$progressPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get received => 'Fichiers reçus';
  @override
  String get sent => 'Fichiers envoyés';
  @override
  String fileCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
    n,
    one: '${n} fichier',
    other: '${n} fichiers',
  );
  @override
  String get retry => 'Réessayer';
  @override
  String get titleSending => 'Envoi des fichiers';
  @override
  String get titleReceiving => 'Réception des fichiers';
  @override
  String get savedToGallery => 'Enregistré dans Photos';
  @override
  late final _Translations$progressPage$total$fr total = _Translations$progressPage$total$fr._(_root);
  @override
  late final _Translations$progressPage$remainingTime$fr remainingTime = _Translations$progressPage$remainingTime$fr._(_root);
}

// Path: webSharePage
class _Translations$webSharePage$fr extends Translations$webSharePage$en {
  _Translations$webSharePage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Partager via un lien';
  @override
  String get loading => 'Préparation du lien de téléchargement…';
  @override
  String get stopping => 'Arrêt du partage par lien…';
  @override
  String get error => 'Impossible de préparer le lien de téléchargement';
  @override
  String openLink({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
    n,
    one: 'Ouvrez ce lien dans votre navigateur',
    other: 'Ouvrez l’un de ces liens dans votre navigateur',
  );
  @override
  String get requests => 'Demandes';
  @override
  String get noRequests => 'Aucune demande pour le moment.';
  @override
  String get encryption => _root.settingsTab.network.encryption;
  @override
  String get autoAccept => 'Accepter automatiquement les demandes';
  @override
  String get requirePin => 'Exiger un code PIN';
  @override
  String pinHint({required Object pin}) => 'Le code PIN est « ${pin} »';
  @override
  String get encryptionHint => 'Kaze utilise un certificat autosigné. Votre navigateur peut vous demander de le confirmer.';
  @override
  String pendingRequests({required Object n}) => 'Demandes en attente : ${n}';
}

// Path: webReceivePage
class _Translations$webReceivePage$fr extends Translations$webReceivePage$en {
  _Translations$webReceivePage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recevoir via un lien';
}

// Path: aboutPage
class _Translations$aboutPage$fr extends Translations$aboutPage$en {
  _Translations$aboutPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'À propos de Kaze';
  @override
  List<String> get description => [
    'Kaze permet d’envoyer des fichiers, des dossiers et du texte entre appareils sur un même réseau local, sans compte ni connexion Internet.',
  ];
  @override
  String get author => 'Auteur';
  @override
  String get contributors => 'Contributeurs';
  @override
  String get packagers => 'Responsables des paquets';
  @override
  String get translators => 'Traducteurs';
  @override
  String get licenses => 'Licences open source';
  @override
  String get diagnostics => 'Diagnostic';
  @override
  String get project => 'Kaze sur GitHub';
  @override
  String get credits => 'Crédits de LocalSend';
}

// Path: donationPage
class _Translations$donationPage$fr extends Translations$donationPage$en {
  _Translations$donationPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Faire une donation';
  @override
  String get info =>
      'LocalSend est gratuit, open-source et sans aucune pub. Si vous aimez ce logiciel, vous pouvez faire un don pour soutenir son développement.';
  @override
  String donate({required Object amount}) => 'Donner ${amount}';
  @override
  String get thanks => 'Merci beaucoup !';
  @override
  String get restore => 'Restaurer les achats';
}

// Path: diagnostics
class _Translations$diagnostics$fr extends Translations$diagnostics$en {
  _Translations$diagnostics$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get debugMode => 'Mode débogage';
  @override
  String get portableMode => 'Mode portable';
  @override
  String get executable => 'Chemin du fichier exécutable';
  @override
  String get workingDirectory => 'Dossier de travail';
  @override
  String get settingsPath => 'Fichier de configuration';
  @override
  String get arguments => 'Arguments de démarrage';
  @override
  String get discovery => 'Détection des appareils';
  @override
  String get httpLogs => 'Journaux HTTP';
  @override
  String get copyLogs => 'Copier tous les journaux';
  @override
  String get clearLogs => 'Effacer les journaux';
  @override
  String get clearSettings => 'Effacer les paramètres';
  @override
  String get clearWarning => 'Vos préférences, vos favoris, votre historique et l’identité de l’appareil seront supprimés. Redémarrez ensuite Kaze.';
  @override
  String get resetIdentity => 'Réinitialiser l’identité de l’appareil';
  @override
  String get resetWarning => 'Kaze créera une nouvelle identité pour cet appareil. Les autres appareils devront la vérifier à nouveau.';
  @override
  String get fingerprint => 'Empreinte du certificat (SHA-256)';
  @override
  String get certificate => 'Certificat';
  @override
  String get publicKey => 'Clé publique';
}

// Path: changelogPage
class _Translations$changelogPage$fr extends Translations$changelogPage$en {
  _Translations$changelogPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get loadFailed => 'Impossible de charger le journal des modifications.';
  @override
  String get translation => 'Traduction';
  @override
  String get mobile => 'Mobile';
  @override
  String get desktop => 'Ordinateur';
  @override
  String get breaking => 'Rupture de compatibilité';
  @override
  String get other => 'Autres changements';
  @override
  String get fixes => 'Corrections';
  @override
  String get performance => 'Performances';
  @override
  String get security => 'Sécurité';
  @override
  String get features => 'Nouveautés';
  @override
  String get title => 'Journal des modifications';
  @override
  String get preview => 'Aperçu de Kaze';
  @override
  Map<String, List<String>> get notes => {
    'preview': [
      'Dans l’Explorateur de fichiers, choisissez le dossier où recevoir le prochain lot de fichiers.',
      'Partagez des fichiers depuis une appli Android ou sélectionnez-les dans Kaze pour les envoyer à plusieurs appareils.',
      'Kaze conserve la date de modification d’origine lorsque la source et la destination le permettent.',
    ],
    '0.1.0-beta.1': [
      'Les appareils favoris restent visibles hors ligne. Seuls les appareils sélectionnés et en ligne reçoivent les fichiers.',
      'Lors de la connexion par adresse IP, sélectionnez l’étoile pour vérifier l’appareil et l’ajouter aux favoris.',
      'Sur téléphone ou tablette, touchez la flèche à côté du destinataire pour changer d’appareil sans perdre la sélection de fichiers.',
      'Si certains fichiers partagés ne peuvent pas être ouverts, Kaze vous prévient. Les autres restent prêts à être envoyés.',
    ],
    '0.1.0-alpha.8': [
      'Sur votre téléphone, touchez l’icône de l’appareil en haut de l’écran pour consulter les détails du réseau ou activer et désactiver la réception.',
      'Sur chaque appareil, ouvrez les détails de l’autre et activez « Synchroniser le presse-papiers ». Envoyez du texte ou des fichiers compatibles via « Presse-papiers », puis collez-les sur l’autre appareil. Une simple copie ne déclenche aucun envoi.',
      'Sous Windows, le menu de réception permet de vérifier ou d’annuler le choix du dossier du prochain lot. Le dossier par défaut reste inchangé.',
      'Ouvrez un transfert dans l’historique pour voir les fichiers reçus, même si le transfert a été annulé ou si le lot est incomplet.',
      'Si un transfert échoue, Kaze explique ce qui s’est passé et indique les mesures à prendre.',
      'Téléchargez la version autonome de Kaze CLI pour Windows, macOS ou Linux afin d’envoyer des fichiers, des dossiers et du texte depuis un terminal.',
    ],
    '0.1.0-alpha.7': [
      'Sur une tablette à un seul volet, choisissez les fichiers et les médias au-dessus de la liste des appareils. Les appareils à proximité apparaissent en dessous dès leur détection.',
      'Dans la vue à deux volets, touchez la ligne d’un appareil pour le sélectionner. L’étoile gère les favoris et le bouton d’information affiche les détails.',
      'Sur une tablette à deux volets, touchez « Envoyer » sans avoir sélectionné d’appareil. Choisissez un ou plusieurs destinataires ou fermez le panneau pour conserver le brouillon.',
      'La rotation de la tablette conserve les fichiers et les destinataires sélectionnés, même si les favoris sont ouverts.',
    ],
    '0.1.0-alpha.6': [
      'Sur ordinateur, cliquez sur « Envoyer » pour choisir un ou plusieurs appareils. Si des appareils sont déjà sélectionnés, l’envoi démarre immédiatement. Kaze mémorise votre choix pour le prochain lot.',
      'Sur ordinateur, cliquez sur la ligne d’un appareil pour le sélectionner. L’étoile et le bouton d’information permettent de gérer les favoris et de consulter les détails sans modifier la sélection.',
      'Les détails des appareils, l’historique et les paramètres utilisent les mêmes transitions et respectent le réglage de réduction des animations.',
      'Suivez la progression de chaque fichier. Lorsque vous fermez les résultats, les éléments qui n’ont pas encore été envoyés restent sélectionnés.',
      'Ouvrez un transfert dans l’historique pour voir ses fichiers. Les anciennes réceptions sans numéro de lot apparaissent séparément.',
      'Sur Android, enregistrez les fichiers reçus dans le dossier Téléchargements du système. Les photos partagées depuis la galerie conservent leur date de modification si elle est disponible.',
      'Depuis un lien de partage, téléchargez les fichiers de votre choix ou le lot complet au format ZIP.',
      'Choisissez l’APK Android adapté à votre appareil pour réduire la taille de la mise à jour.',
    ],
    '0.1.0-alpha.5': [
      'Retrouvez la nouvelle icône de tamia sur votre ordinateur et votre téléphone.',
      'Essayez la palette châtaigne en mode clair ou sombre. Sélectionnez Kaze dans Paramètres → Couleur.',
      'Le tamia apparaît aussi dans les icônes thématiques, les réglages rapides et les notifications de transfert d’Android.',
      'Sur macOS, l’icône du Dock efface le résultat précédent quand vous fermez le bilan d’un transfert ou en démarrez un autre.',
    ],
    '0.1.0-alpha.4': [
      'En mode paysage sur téléphone, les fichiers et les appareils à proximité s’affichent côte à côte. Le bouton d’envoi reste accessible pendant le défilement.',
      'Faites pivoter la tablette ou redimensionnez la vue partagée sans perdre votre sélection de fichiers et d’appareils. Les fenêtres larges affichent deux volets.',
      'Faites défiler les photos partagées depuis Android pendant que les miniatures se chargent en arrière-plan.',
      'Le panneau de partage se ferme sans afficher brièvement un autre appareil ou un écran vide de Kaze.',
      'Lors de la vérification des fichiers entrants, les noms longs tiennent sur une seule ligne.',
    ],
    '0.1.0-alpha.3': [
      'Suivez la progression sur l’écran des transferts et ouvrez le dossier de destination depuis la ligne de l’appareil.',
      'Consultez les fichiers, messages et liens reçus depuis l’écran des transferts. Retrouvez ensuite votre sélection précédente.',
      'Lors d’un partage depuis une autre appli Android, celle-ci reste visible derrière le panneau de Kaze.',
      'Retrouvez Kaze dans le menu « Envoyer vers » de l’Explorateur de fichiers Windows.',
    ],
    '0.1.0-alpha.2': [
      'Redimensionnez, agrandissez ou restaurez la fenêtre sur ordinateur. Les appareils à proximité et les fichiers sélectionnés restent côte à côte.',
      'Dans les paramètres, activez « Mémoriser la taille et la position de la fenêtre » pour rouvrir Kaze à la dernière taille utilisée hors du mode agrandi.',
    ],
    '0.1.0-alpha.1': [
      'Envoyez des fichiers depuis votre ordinateur ou choisissez un dossier pour la prochaine réception.',
      'Partagez depuis une appli sur votre téléphone, vérifiez la sélection et choisissez un ou plusieurs appareils.',
      'Les fichiers conservent leur date de modification d’origine lorsque la source et la destination le permettent.',
    ],
  };
}

// Path: whatsNewPage
class _Translations$whatsNewPage$fr extends Translations$whatsNewPage$en {
  _Translations$whatsNewPage$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object version}) => 'Nouveautés de la version ${version}';
  @override
  late final _Translations$whatsNewPage$changes$fr changes = _Translations$whatsNewPage$changes$fr._(_root);
}

// Path: dialogs
class _Translations$dialogs$fr extends Translations$dialogs$en {
  _Translations$dialogs$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$dialogs$addFile$fr addFile = _Translations$dialogs$addFile$fr._(_root);
  @override
  late final _Translations$dialogs$openFile$fr openFile = _Translations$dialogs$openFile$fr._(_root);
  @override
  late final _Translations$dialogs$addressInput$fr addressInput = _Translations$dialogs$addressInput$fr._(_root);
  @override
  late final _Translations$dialogs$cancelSession$fr cancelSession = _Translations$dialogs$cancelSession$fr._(_root);
  @override
  late final _Translations$dialogs$cannotOpenFile$fr cannotOpenFile = _Translations$dialogs$cannotOpenFile$fr._(_root);
  @override
  late final _Translations$dialogs$encryptionDisabledNotice$fr encryptionDisabledNotice = _Translations$dialogs$encryptionDisabledNotice$fr._(_root);
  @override
  late final _Translations$dialogs$errorDialog$fr errorDialog = _Translations$dialogs$errorDialog$fr._(_root);
  @override
  late final _Translations$dialogs$favoriteDialog$fr favoriteDialog = _Translations$dialogs$favoriteDialog$fr._(_root);
  @override
  late final _Translations$dialogs$favoriteDeleteDialog$fr favoriteDeleteDialog = _Translations$dialogs$favoriteDeleteDialog$fr._(_root);
  @override
  late final _Translations$dialogs$favoriteEditDialog$fr favoriteEditDialog = _Translations$dialogs$favoriteEditDialog$fr._(_root);
  @override
  late final _Translations$dialogs$fileInfo$fr fileInfo = _Translations$dialogs$fileInfo$fr._(_root);
  @override
  late final _Translations$dialogs$fileNameInput$fr fileNameInput = _Translations$dialogs$fileNameInput$fr._(_root);
  @override
  late final _Translations$dialogs$historyClearDialog$fr historyClearDialog = _Translations$dialogs$historyClearDialog$fr._(_root);
  @override
  late final _Translations$dialogs$localNetworkUnauthorized$fr localNetworkUnauthorized = _Translations$dialogs$localNetworkUnauthorized$fr._(_root);
  @override
  late final _Translations$dialogs$messageInput$fr messageInput = _Translations$dialogs$messageInput$fr._(_root);
  @override
  late final _Translations$dialogs$noFiles$fr noFiles = _Translations$dialogs$noFiles$fr._(_root);
  @override
  late final _Translations$dialogs$noPermission$fr noPermission = _Translations$dialogs$noPermission$fr._(_root);
  @override
  late final _Translations$dialogs$notAvailableOnPlatform$fr notAvailableOnPlatform = _Translations$dialogs$notAvailableOnPlatform$fr._(_root);
  @override
  late final _Translations$dialogs$qr$fr qr = _Translations$dialogs$qr$fr._(_root);
  @override
  late final _Translations$dialogs$quickActions$fr quickActions = _Translations$dialogs$quickActions$fr._(_root);
  @override
  late final _Translations$dialogs$quickSaveNotice$fr quickSaveNotice = _Translations$dialogs$quickSaveNotice$fr._(_root);
  @override
  late final _Translations$dialogs$quickSaveFromFavoritesNotice$fr quickSaveFromFavoritesNotice =
      _Translations$dialogs$quickSaveFromFavoritesNotice$fr._(_root);
  @override
  late final _Translations$dialogs$pin$fr pin = _Translations$dialogs$pin$fr._(_root);
  @override
  late final _Translations$dialogs$sendModeHelp$fr sendModeHelp = _Translations$dialogs$sendModeHelp$fr._(_root);
  @override
  late final _Translations$dialogs$zoom$fr zoom = _Translations$dialogs$zoom$fr._(_root);
}

// Path: sanitization
class _Translations$sanitization$fr extends Translations$sanitization$en {
  _Translations$sanitization$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Le nom du fichier ne peut pas être vide';
  @override
  String get invalid => 'Le nom du fichier contient des caractères non valides';
}

// Path: tray
class _Translations$tray$fr extends Translations$tray$en {
  _Translations$tray$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get open => _root.general.open;
  @override
  String get close => 'Quitter Kaze';
  @override
  String get closeWindows => 'Quitter';
}

// Path: web
class _Translations$web$fr extends Translations$web$en {
  _Translations$web$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get waiting => _root.sendPage.waiting;
  @override
  String get enterPin => 'Saisissez le code PIN';
  @override
  String get invalidPin => 'Code PIN incorrect';
  @override
  String get tooManyAttempts => 'Trop de tentatives';
  @override
  String get rejected => 'Refusé';
  @override
  String get files => 'Fichiers';
  @override
  String get fileName => 'Nom du fichier';
  @override
  String get size => 'Taille';
}

// Path: assetPicker
class _Translations$assetPicker$fr extends Translations$assetPicker$en {
  _Translations$assetPicker$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get confirm => 'Confirmer';
  @override
  String get cancel => 'Annuler';
  @override
  String get edit => 'Modifier';
  @override
  String get gifIndicator => 'GIF';
  @override
  String get loadFailed => 'Échec du chargement';
  @override
  String get original => 'Original';
  @override
  String get preview => 'Aperçu';
  @override
  String get select => 'Choisir';
  @override
  String get emptyList => 'Liste vide';
  @override
  String get unSupportedAssetType => 'Type de fichier non pris en charge.';
  @override
  String get unableToAccessAll => 'Impossible d’accéder à tous les fichiers de l’appareil';
  @override
  String get viewingLimitedAssetsTip => 'Seuls les fichiers et albums accessibles à l’application sont affichés.';
  @override
  String get changeAccessibleLimitedAssets => 'Modifier les fichiers accessibles';
  @override
  String get accessAllTip =>
      'L’application n’a accès qu’à certains fichiers. Pour lui donner accès à tous les médias, modifiez les autorisations dans les paramètres du système.';
  @override
  String get goToSystemSettings => 'Ouvrir les paramètres du système';
  @override
  String get accessLimitedAssets => 'Continuer avec un accès limité';
  @override
  String get accessiblePathName => 'Fichiers accessibles';
  @override
  String get sTypeAudioLabel => 'Audio';
  @override
  String get sTypeImageLabel => 'Image';
  @override
  String get sTypeVideoLabel => 'Vidéo';
  @override
  String get sTypeOtherLabel => 'Autres médias';
  @override
  String get sActionPlayHint => 'lire';
  @override
  String get sActionPreviewHint => 'aperçu';
  @override
  String get sActionSelectHint => 'choisir';
  @override
  String get sActionSwitchPathLabel => 'changer le dossier';
  @override
  String get sActionUseCameraHint => 'utiliser l’appareil photo';
  @override
  String get sNameDurationLabel => 'durée';
  @override
  String get sUnitAssetCountLabel => 'quantité';
}

// Path: receiveTab.infoBox
class _Translations$receiveTab$infoBox$fr extends Translations$receiveTab$infoBox$en {
  _Translations$receiveTab$infoBox$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get ip => 'IP :';
  @override
  String get port => 'Port :';
  @override
  String get alias => 'Nom de l’appareil :';
}

// Path: receiveTab.quickSave
class _Translations$receiveTab$quickSave$fr extends Translations$receiveTab$quickSave$en {
  _Translations$receiveTab$quickSave$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get off => 'Toujours demander';
  @override
  String get favorites => 'Favoris uniquement';
  @override
  String get on => 'Tous les appareils';
}

// Path: sendTab.mobile
class _Translations$sendTab$mobile$fr extends Translations$sendTab$mobile$en {
  _Translations$sendTab$mobile$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get chooseContent => 'Choisir le contenu';
  @override
  String get contentHint => 'Fichiers, dossiers, photos ou texte';
  @override
  String get receiverOff => 'Réception désactivée';
  @override
  String get stoppingReceiver => 'Arrêt de la réception…';
  @override
  String get receiverInUse => 'Vous pourrez modifier ce réglage une fois les transferts et les partages terminés.';
  @override
  String get receiverChanged => 'L’état de la réception a changé. Vérifiez-le et réessayez.';
  @override
  String get receiverStopFailed => 'Impossible de confirmer l’arrêt de la réception.';
  @override
  String selected({required Object n}) => 'Sélection : ${n}';
  @override
  String get clear => 'Effacer';
  @override
  String get cleared => 'Sélection effacée';
  @override
  String get undo => 'Annuler';
  @override
  String get newDevice => 'Ajouter un appareil';
  @override
  String get to => 'Envoyer à';
  @override
  String several({required Object n}) => 'Envoyer à ${n} appareils';
  @override
  String get link => 'Lien';
  @override
  String get browse => 'Parcourir les fichiers';
  @override
  String get browseHint => 'Sélectionnez plusieurs fichiers dans le sélecteur du système';
  @override
  String get folder => 'Choisir un dossier';
  @override
  String get folderHint => 'Inclut les fichiers des sous-dossiers';
  @override
  String get emptyFolder => 'Ce dossier ne contient aucun fichier à envoyer.';
  @override
  String get receive => 'Recevoir les fichiers ?';
}

// Path: sendTab.selection
class _Translations$sendTab$selection$fr extends Translations$sendTab$selection$en {
  _Translations$sendTab$selection$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get pending => 'Prêt à envoyer';
  @override
  String get empty => 'Aucune sélection';
  @override
  String pasteHint({required Object shortcut}) => 'Appuyez sur ${shortcut} pour coller des fichiers, des images ou du texte';
  @override
  String get remove => 'Retirer de la sélection';
  @override
  String get clear => 'Effacer la sélection';
  @override
  String get title => 'Sélection';
  @override
  String files({required Object files}) => 'Sélection : ${files}';
  @override
  String size({required Object size}) => 'Taille : ${size}';
}

// Path: sendTab.picker
class _Translations$sendTab$picker$fr extends Translations$sendTab$picker$en {
  _Translations$sendTab$picker$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get camera => 'Appareil photo';
  @override
  String get albums => 'Albums';
  @override
  String get images => 'Images';
  @override
  String get audio => 'Audio';
  @override
  String get videos => 'Vidéos';
  @override
  String get otherFiles => 'Autres fichiers';
  @override
  String get file => 'Fichier';
  @override
  String get folder => 'Dossier';
  @override
  String get media => 'Médias';
  @override
  String get text => 'Texte';
  @override
  String get app => 'Appli';
  @override
  String get clipboard => 'Presse-papiers';
}

// Path: sendTab.sendModes
class _Translations$sendTab$sendModes$fr extends Translations$sendTab$sendModes$en {
  _Translations$sendTab$sendModes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get single => 'Destinataire unique';
  @override
  String get multiple => 'Destinataires multiples';
  @override
  String get link => 'Partager via un lien';
}

// Path: settingsTab.general
class _Translations$settingsTab$general$fr extends Translations$settingsTab$general$en {
  _Translations$settingsTab$general$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Général';
  @override
  String get brightness => 'Thème';
  @override
  late final _Translations$settingsTab$general$brightnessOptions$fr brightnessOptions = _Translations$settingsTab$general$brightnessOptions$fr._(
    _root,
  );
  @override
  String get color => 'Couleur';
  @override
  late final _Translations$settingsTab$general$colorOptions$fr colorOptions = _Translations$settingsTab$general$colorOptions$fr._(_root);
  @override
  String get language => 'Langue';
  @override
  late final _Translations$settingsTab$general$languageOptions$fr languageOptions = _Translations$settingsTab$general$languageOptions$fr._(_root);
  @override
  String get saveWindowPlacement => 'Mémoriser la position de la fenêtre à la fermeture';
  @override
  String get saveWindowPlacementWindows => 'Mémoriser la taille et la position de la fenêtre';
  @override
  String get alwaysOnTop => 'Toujours au premier plan';
  @override
  String get alwaysOnTopUnavailable => 'Non pris en charge sous Wayland';
  @override
  String get minimizeToTray => 'Réduire dans la zone de notification ou la barre des menus à la fermeture';
  @override
  String get launchAtStartup => 'Lancer à l’ouverture de session';
  @override
  String get launchMinimized => 'Démarrer en arrière-plan';
  @override
  String get showInContextMenu => 'Afficher Kaze dans les menus de l’Explorateur de fichiers';
  @override
  String get contextMenuHint =>
      'Faites un clic droit sur les fichiers et choisissez « Envoyer vers » → Kaze. Pour recevoir dans un dossier, faites un clic droit dans un espace vide de ce dossier.';
  @override
  String get softwareRendering => 'Rendu logiciel';
  @override
  String get softwareRenderingDescription =>
      'À utiliser si la fenêtre reste vide, présente des défauts d\'affichage ou se ferme au démarrage. Prend effet après un redémarrage.';
  @override
  String get animations => 'Animations';
}

// Path: settingsTab.receive
class _Translations$settingsTab$receive$fr extends Translations$settingsTab$receive$en {
  _Translations$settingsTab$receive$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Réception';
  @override
  String get quickSave => _root.general.quickSave;
  @override
  String get quickSaveFromFavorites => _root.general.quickSaveFromFavorites;
  @override
  String get requirePin => _root.webSharePage.requirePin;
  @override
  String get autoFinish => 'Fermer à la fin du transfert';
  @override
  String get destination => 'Dossier de destination';
  @override
  String get downloads => 'Téléchargements';
  @override
  String get saveToGallery => 'Enregistrer les médias dans la galerie';
  @override
  String get saveToHistory => 'Enregistrer dans l’historique';
  @override
  String get verifyChecksums => 'Vérifier les sommes de contrôle à la réception';
}

// Path: settingsTab.send
class _Translations$settingsTab$send$fr extends Translations$settingsTab$send$en {
  _Translations$settingsTab$send$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Envoi';
  @override
  String get shareViaLinkAutoAccept => 'Accepter automatiquement les demandes de partage par lien';
  @override
  String get createChecksums => 'Calculer les sommes de contrôle à l’envoi';
}

// Path: settingsTab.network
class _Translations$settingsTab$network$fr extends Translations$settingsTab$network$en {
  _Translations$settingsTab$network$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Réseau';
  @override
  String get needRestart => 'Redémarrez la réception pour appliquer les modifications';
  @override
  String get server => 'Réception de fichiers';
  @override
  String get alias => 'Nom de l’appareil';
  @override
  String get deviceType => 'Type d’appareil';
  @override
  late final _Translations$settingsTab$network$deviceTypes$fr deviceTypes = _Translations$settingsTab$network$deviceTypes$fr._(_root);
  @override
  String get deviceModel => 'Modèle de l’appareil';
  @override
  String get port => 'Port';
  @override
  String get network => 'Réseau';
  @override
  late final _Translations$settingsTab$network$networkOptions$fr networkOptions = _Translations$settingsTab$network$networkOptions$fr._(_root);
  @override
  String get discoveryTimeout => 'Délai de recherche (ms)';
  @override
  String get invalidTimeout => 'Saisissez un nombre entier de millisecondes supérieur à zéro.';
  @override
  String get useSystemName => 'Utiliser le nom du système';
  @override
  String get generateRandomAlias => 'Générer un nom d’appareil';
  @override
  String portWarning({required Object defaultPort}) =>
      'Avec un port personnalisé, les autres appareils risquent de ne pas vous détecter. Port par défaut : ${defaultPort}.';
  @override
  String get encryption => 'Chiffrement';
  @override
  String get multicastGroup => 'Adresse de multidiffusion';
  @override
  String multicastGroupWarning({required Object defaultMulticast}) =>
      'Une adresse de multidiffusion personnalisée peut empêcher la détection de votre appareil. Adresse par défaut : ${defaultMulticast}.';
}

// Path: settingsTab.other
class _Translations$settingsTab$other$fr extends Translations$settingsTab$other$en {
  _Translations$settingsTab$other$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Autre';
  @override
  String get support => 'Soutenir LocalSend';
  @override
  String get donate => 'Faire une donation';
  @override
  String get privacyPolicy => 'Politique de confidentialité';
  @override
  String get termsOfUse => 'Conditions d\'utilisation';
}

// Path: troubleshootPage.firewall
class _Translations$troubleshootPage$firewall$fr extends Translations$troubleshootPage$firewall$en {
  _Translations$troubleshootPage$firewall$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get failed => 'Opération impossible. Vérifiez vos autorisations ou contrôlez les paramètres du pare-feu manuellement.';
  @override
  String confirm({required Object port}) =>
      'Ces règles autorisent les connexions entrantes TCP et UDP sur le port ${port} pour tous les profils réseau. Windows demandera les droits d’administrateur.';
  @override
  String get preview => 'Examiner les commandes du pare-feu';
  @override
  String get symptom => 'L’envoi fonctionne, mais pas la réception';
  @override
  String solution({required Object port}) => 'Vérifiez que le pare-feu autorise Kaze à recevoir les connexions TCP et UDP sur le port ${port}.';
  @override
  String get openFirewall => 'Ouvrir les paramètres du pare-feu';
}

// Path: troubleshootPage.noDiscovery
class _Translations$troubleshootPage$noDiscovery$fr extends Translations$troubleshootPage$noDiscovery$en {
  _Translations$troubleshootPage$noDiscovery$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Appareil introuvable';
  @override
  String get solution =>
      'Connectez les deux appareils au même réseau local. Comparez le port, l’adresse de multidiffusion et les paramètres de chiffrement. Vous pouvez aussi vous connecter par adresse IP depuis la liste des appareils.';
}

// Path: troubleshootPage.noConnection
class _Translations$troubleshootPage$noConnection$fr extends Translations$troubleshootPage$noConnection$en {
  _Translations$troubleshootPage$noConnection$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get symptom => 'Aucun des deux appareils ne peut se connecter';
  @override
  String get solution =>
      'Vérifiez que la réception est activée sur les deux appareils. Certains réseaux invités isolent les appareils. Essayez un réseau qui leur permet de communiquer.';
}

// Path: receiveHistoryPage.entryActions
class _Translations$receiveHistoryPage$entryActions$fr extends Translations$receiveHistoryPage$entryActions$en {
  _Translations$receiveHistoryPage$entryActions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Ouvrir le fichier';
  @override
  String get showInFolder => 'Afficher dans le dossier';
  @override
  String get info => 'Informations';
  @override
  String get deleteFromHistory => 'Supprimer de l’historique';
}

// Path: deviceDetailsPage.info
class _Translations$deviceDetailsPage$info$fr extends Translations$deviceDetailsPage$info$en {
  _Translations$deviceDetailsPage$info$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nom';
  @override
  String get version => 'Version';
  @override
  String protocol({required Object version}) => 'Protocole v${version}';
}

// Path: deviceDetailsPage.channels
class _Translations$deviceDetailsPage$channels$fr extends Translations$deviceDetailsPage$channels$en {
  _Translations$deviceDetailsPage$channels$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Détails de la connexion';
  @override
  String get copy => 'Copier l’adresse et le port';
  @override
  String get encrypted => 'Connexion chiffrée';
  @override
  String get unencrypted => 'Connexion non chiffrée';
  @override
  String get mixed => 'Certaines adresses utilisent une connexion non chiffrée';
  @override
  String get unavailable => 'Aucune adresse locale disponible';
  @override
  String get you => 'Vous';
  @override
  String get outgoing => 'Depuis cet appareil';
  @override
  String get incoming => 'Depuis l’autre appareil';
  @override
  String get unreachable => 'Impossible de joindre une adresse';
  @override
  String get works => 'Fonctionne';
  @override
  String get notTested => 'Non testé';
  @override
  String get failed => 'Échec';
  @override
  String get notSeen => 'Non détecté';
}

// Path: deviceDetailsPage.logs
class _Translations$deviceDetailsPage$logs$fr extends Translations$deviceDetailsPage$logs$en {
  _Translations$deviceDetailsPage$logs$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Historique des connexions';
  @override
  String get empty => 'Aucune connexion enregistrée.';
  @override
  String get refresh => 'Actualiser l’historique';
  @override
  String get copy => 'Copier l’historique des connexions';
  @override
  String outbound({required Object protocol, required Object host}) => 'Connexion établie via ${protocol} (${host})';
  @override
  String outboundFailed({required Object protocol, required Object host, required Object error}) =>
      'Échec de la connexion via ${protocol} (${host}) : ${error}';
  @override
  String inbound({required Object protocol, required Object host}) => 'Connexion reçue via ${protocol} (${host})';
  @override
  String multicastInbound({required Object host}) => 'Annonce de multidiffusion reçue (${host})';
}

// Path: progressPage.total
class _Translations$progressPage$total$fr extends Translations$progressPage$total$en {
  _Translations$progressPage$total$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$progressPage$total$title$fr title = _Translations$progressPage$total$title$fr._(_root);
  @override
  String count({required Object curr, required Object n}) => 'Fichiers : ${curr} / ${n}';
  @override
  String size({required Object curr, required Object n}) => 'Taille : ${curr} / ${n}';
  @override
  String speed({required Object speed}) => 'Vitesse : ${speed}/s';
}

// Path: progressPage.remainingTime
class _Translations$progressPage$remainingTime$fr extends Translations$progressPage$remainingTime$en {
  _Translations$progressPage$remainingTime$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String minutesUnit({required num m}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
    m,
    other: '${m} min',
  );
  @override
  String hoursUnit({required num h}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
    h,
    other: '${h} h',
  );
  @override
  String minutes({required Object m, required Object ss}) => '${m}:${ss}';
  @override
  String hours({required num h, required num m}) =>
      '${_root.progressPage.remainingTime.hoursUnit(h: h)} ${_root.progressPage.remainingTime.minutesUnit(m: m)}';
}

// Path: whatsNewPage.changes
class _Translations$whatsNewPage$changes$fr extends Translations$whatsNewPage$changes$en {
  _Translations$whatsNewPage$changes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$whatsNewPage$changes$v1_18_0$fr v1_18_0 = _Translations$whatsNewPage$changes$v1_18_0$fr._(_root);
}

// Path: dialogs.addFile
class _Translations$dialogs$addFile$fr extends Translations$dialogs$addFile$en {
  _Translations$dialogs$addFile$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ajouter à la sélection';
  @override
  String get content => 'Que voulez-vous ajouter ?';
}

// Path: dialogs.openFile
class _Translations$dialogs$openFile$fr extends Translations$dialogs$openFile$en {
  _Translations$dialogs$openFile$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ouvrir le fichier';
  @override
  String get content => 'Ouvrir le fichier reçu ?';
}

// Path: dialogs.addressInput
class _Translations$dialogs$addressInput$fr extends Translations$dialogs$addressInput$en {
  _Translations$dialogs$addressInput$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Se connecter à un appareil';
  @override
  String get hashtag => 'Hashtag';
  @override
  String get ip => 'Adresse IP';
  @override
  String get recentlyUsed => 'Récemment utilisé : ';
}

// Path: dialogs.cancelSession
class _Translations$dialogs$cancelSession$fr extends Translations$dialogs$cancelSession$en {
  _Translations$dialogs$cancelSession$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Arrêter ce transfert ?';
  @override
  String get content => 'Il faudra renvoyer les fichiers dont le transfert n’est pas terminé.';
}

// Path: dialogs.cannotOpenFile
class _Translations$dialogs$cannotOpenFile$fr extends Translations$dialogs$cannotOpenFile$en {
  _Translations$dialogs$cannotOpenFile$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Impossible d’ouvrir le fichier';
  @override
  String content({required Object file}) => 'Vérifiez si « ${file} » a été déplacé, renommé ou supprimé.';
}

// Path: dialogs.encryptionDisabledNotice
class _Translations$dialogs$encryptionDisabledNotice$fr extends Translations$dialogs$encryptionDisabledNotice$en {
  _Translations$dialogs$encryptionDisabledNotice$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Chiffrement désactivé';
  @override
  String get content => 'Si vous désactivez le chiffrement, les transferts passent par HTTP en clair.';
}

// Path: dialogs.errorDialog
class _Translations$dialogs$errorDialog$fr extends Translations$dialogs$errorDialog$en {
  _Translations$dialogs$errorDialog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.error;
}

// Path: dialogs.favoriteDialog
class _Translations$dialogs$favoriteDialog$fr extends Translations$dialogs$favoriteDialog$en {
  _Translations$dialogs$favoriteDialog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Favoris';
  @override
  String get noFavorites => 'Aucun appareil favori pour le moment.';
  @override
  String get addFavorite => 'Ajouter';
}

// Path: dialogs.favoriteDeleteDialog
class _Translations$dialogs$favoriteDeleteDialog$fr extends Translations$dialogs$favoriteDeleteDialog$en {
  _Translations$dialogs$favoriteDeleteDialog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Retirer des favoris';
  @override
  String content({required Object name}) => 'Retirer « ${name} » des favoris ?';
}

// Path: dialogs.favoriteEditDialog
class _Translations$dialogs$favoriteEditDialog$fr extends Translations$dialogs$favoriteEditDialog$en {
  _Translations$dialogs$favoriteEditDialog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get alreadySaved => 'Cet appareil figure déjà dans vos favoris. Enregistrez pour mettre à jour ses informations.';
  @override
  String get titleAdd => 'Ajouter aux favoris';
  @override
  String get titleEdit => 'Modifier le favori';
  @override
  String get name => 'Nom de l’appareil';
  @override
  String get auto => '(automatique)';
  @override
  String get ip => 'Adresse IP';
  @override
  String get port => 'Port';
  @override
  String get invalidPort => 'Saisissez un entier compris entre 1 et 65 535.';
}

// Path: dialogs.fileInfo
class _Translations$dialogs$fileInfo$fr extends Translations$dialogs$fileInfo$en {
  _Translations$dialogs$fileInfo$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Informations sur le fichier';
  @override
  String get fileName => 'Nom du fichier :';
  @override
  String get path => 'Chemin :';
  @override
  String get size => 'Taille :';
  @override
  String get sender => 'Expéditeur :';
  @override
  String get time => 'Heure :';
}

// Path: dialogs.fileNameInput
class _Translations$dialogs$fileNameInput$fr extends Translations$dialogs$fileNameInput$en {
  _Translations$dialogs$fileNameInput$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Renommer le fichier';
  @override
  String original({required Object original}) => 'Original : ${original}';
}

// Path: dialogs.historyClearDialog
class _Translations$dialogs$historyClearDialog$fr extends Translations$dialogs$historyClearDialog$en {
  _Translations$dialogs$historyClearDialog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Effacer l’historique';
  @override
  String get content => 'Effacer tout l’historique ?';
}

// Path: dialogs.localNetworkUnauthorized
class _Translations$dialogs$localNetworkUnauthorized$fr extends Translations$dialogs$localNetworkUnauthorized$en {
  _Translations$dialogs$localNetworkUnauthorized$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get openFailed => 'Impossible d’ouvrir les paramètres. Vérifiez manuellement les autorisations de Kaze.';
  @override
  String get title => 'Autoriser l’accès au réseau local';
  @override
  String get description =>
      'Pour trouver les appareils à proximité et transférer des fichiers, autorisez Kaze à accéder au réseau local dans les paramètres du système.';
  @override
  String get gotoSettings => 'Ouvrir les paramètres';
}

// Path: dialogs.messageInput
class _Translations$dialogs$messageInput$fr extends Translations$dialogs$messageInput$en {
  _Translations$dialogs$messageInput$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Saisir un message';
  @override
  String get multiline => 'Multiligne';
}

// Path: dialogs.noFiles
class _Translations$dialogs$noFiles$fr extends Translations$dialogs$noFiles$en {
  _Translations$dialogs$noFiles$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aucun fichier sélectionné';
  @override
  String get content => 'Veuillez sélectionner au moins un fichier.';
}

// Path: dialogs.noPermission
class _Translations$dialogs$noPermission$fr extends Translations$dialogs$noPermission$en {
  _Translations$dialogs$noPermission$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Autorisation manquante';
  @override
  String get content => 'Accès refusé. Vérifiez les autorisations de Kaze dans les paramètres.';
}

// Path: dialogs.notAvailableOnPlatform
class _Translations$dialogs$notAvailableOnPlatform$fr extends Translations$dialogs$notAvailableOnPlatform$en {
  _Translations$dialogs$notAvailableOnPlatform$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Non disponible';
  @override
  String get content => 'Cette fonctionnalité est disponible uniquement sur :';
}

// Path: dialogs.qr
class _Translations$dialogs$qr$fr extends Translations$dialogs$qr$en {
  _Translations$dialogs$qr$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Code QR';
}

// Path: dialogs.quickActions
class _Translations$dialogs$quickActions$fr extends Translations$dialogs$quickActions$en {
  _Translations$dialogs$quickActions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Renommer par lot';
  @override
  String get counter => 'Numérotation';
  @override
  String get prefix => 'Préfixe du nom';
  @override
  String get padZero => 'Ajouter des zéros à gauche';
  @override
  String get sortBeforeCount => 'Trier d’abord par nom';
  @override
  String get random => 'Aléatoire';
}

// Path: dialogs.quickSaveNotice
class _Translations$dialogs$quickSaveNotice$fr extends Translations$dialogs$quickSaveNotice$en {
  _Translations$dialogs$quickSaveNotice$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSave;
  @override
  String get content => 'Toute personne sur ce réseau pourra vous envoyer des fichiers sans demander votre accord.';
}

// Path: dialogs.quickSaveFromFavoritesNotice
class _Translations$dialogs$quickSaveFromFavoritesNotice$fr extends Translations$dialogs$quickSaveFromFavoritesNotice$en {
  _Translations$dialogs$quickSaveFromFavoritesNotice$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => _root.general.quickSaveFromFavorites;
  @override
  List<String> get content => [
    'Kaze acceptera automatiquement les fichiers envoyés par vos appareils favoris.',
  ];
}

// Path: dialogs.pin
class _Translations$dialogs$pin$fr extends Translations$dialogs$pin$en {
  _Translations$dialogs$pin$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get webHint => 'Ce code PIN sera demandé à toute personne qui ouvre le lien de téléchargement.';
  @override
  String get receiveHint => 'Les expéditeurs devront saisir ce code PIN pour envoyer des fichiers à cet appareil.';
  @override
  String get field => 'Code PIN';
  @override
  String get retry => 'Code PIN incorrect. Réessayez.';
  @override
  String get setTitle => 'Définir un code PIN';
  @override
  String get title => 'Saisir le code PIN';
}

// Path: dialogs.sendModeHelp
class _Translations$dialogs$sendModeHelp$fr extends Translations$dialogs$sendModeHelp$en {
  _Translations$dialogs$sendModeHelp$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modes d’envoi';
  @override
  String get single => 'Envoyer à un seul appareil et effacer la sélection à la fin du transfert.';
  @override
  String get multiple => 'Garder la sélection pour pouvoir l’envoyer à d’autres appareils.';
  @override
  String get link => 'Partagez un lien pour permettre à une personne sur le même réseau de télécharger les fichiers sélectionnés dans un navigateur.';
}

// Path: dialogs.zoom
class _Translations$dialogs$zoom$fr extends Translations$dialogs$zoom$en {
  _Translations$dialogs$zoom$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Agrandir le lien';
}

// Path: settingsTab.general.brightnessOptions
class _Translations$settingsTab$general$brightnessOptions$fr extends Translations$settingsTab$general$brightnessOptions$en {
  _Translations$settingsTab$general$brightnessOptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Système';
  @override
  String get dark => 'Sombre';
  @override
  String get light => 'Clair';
}

// Path: settingsTab.general.colorOptions
class _Translations$settingsTab$general$colorOptions$fr extends Translations$settingsTab$general$colorOptions$en {
  _Translations$settingsTab$general$colorOptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Système';
  @override
  String get oled => 'OLED';
  @override
  String get custom => 'Personnalisé';
}

// Path: settingsTab.general.languageOptions
class _Translations$settingsTab$general$languageOptions$fr extends Translations$settingsTab$general$languageOptions$en {
  _Translations$settingsTab$general$languageOptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get system => 'Système';
  @override
  String get search => 'Rechercher une langue';
  @override
  String get noResults => 'Aucune langue trouvée';
}

// Path: settingsTab.network.deviceTypes
class _Translations$settingsTab$network$deviceTypes$fr extends Translations$settingsTab$network$deviceTypes$en {
  _Translations$settingsTab$network$deviceTypes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get mobile => 'Mobile';
  @override
  String get desktop => 'Ordinateur';
  @override
  String get web => 'Navigateur';
  @override
  String get headless => 'Ligne de commande';
  @override
  String get server => 'Serveur';
}

// Path: settingsTab.network.networkOptions
class _Translations$settingsTab$network$networkOptions$fr extends Translations$settingsTab$network$networkOptions$en {
  _Translations$settingsTab$network$networkOptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Tous';
  @override
  String get filtered => 'Filtrés';
}

// Path: progressPage.total.title
class _Translations$progressPage$total$title$fr extends Translations$progressPage$total$title$en {
  _Translations$progressPage$total$title$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String sending({required Object time}) => 'Progression totale (${time})';
  @override
  String get finishedError => 'Terminé avec une erreur';
  @override
  String get canceledSender => 'Annulé par l’expéditeur';
  @override
  String get canceledReceiver => 'Annulé par le destinataire';
}

// Path: whatsNewPage.changes.v1_18_0
class _Translations$whatsNewPage$changes$v1_18_0$fr extends Translations$whatsNewPage$changes$v1_18_0$en with WhatsNewStrings {
  _Translations$whatsNewPage$changes$v1_18_0$fr._(TranslationsFr root) : this._root = root, super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  List<String> get changes => [
    'Le chiffrement ne ralentit plus les transferts. Il a été réactivé sur cet appareil si vous l\'aviez désactivé auparavant.',
    'Les demandes des favoris sont désormais acceptées automatiquement. Cette option est activée par défaut et peut être désactivée dans les paramètres.',
    'Sur Android, les transferts continuent lorsque l\'application est en arrière-plan ou que l\'écran est éteint. Sur iOS, l\'application doit toujours rester au premier plan.',
  ];
}
