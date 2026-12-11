// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Findy';

  @override
  String get language => 'Langue';

  @override
  String get languageSaveError =>
      'La préférence de langue n’a pas pu être enregistrée. Veuillez réessayer.';

  @override
  String get themeSaveError =>
      'La préférence de thème n’a pas pu être enregistrée. Veuillez réessayer.';

  @override
  String get languageAndTheme => 'Langue et thème';

  @override
  String get english => 'English';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'العربية';

  @override
  String get settings => 'Paramètres';

  @override
  String get profile => 'Profil';

  @override
  String get enterYourName => 'Saisissez votre nom';

  @override
  String get pleaseEnterYourName => 'Veuillez saisir votre nom';

  @override
  String get saveName => 'Enregistrer le nom';

  @override
  String get changePhoto => 'Changer la photo';

  @override
  String get theme => 'Thème';

  @override
  String get dark => 'Sombre';

  @override
  String get light => 'Clair';

  @override
  String get login => 'Connexion';

  @override
  String get signUp => 'S’inscrire';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get email => 'E-mail';

  @override
  String get emailHint => 'vous@universite.edu';

  @override
  String get password => 'Mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get forgotPasswordDescription =>
      'Saisissez l’adresse e-mail associée à votre compte pour réinitialiser votre mot de passe.';

  @override
  String get continueAsEnterprise => 'Continuer en tant qu’organisation';

  @override
  String get registerEnterprise => 'Inscrire une organisation';

  @override
  String get enterpriseLogin => 'Connexion organisation';

  @override
  String get enterpriseEmail => 'E-mail de l’organisation';

  @override
  String get enterpriseRegistration => 'Inscription d’une organisation';

  @override
  String get enterpriseName => 'Nom de l’entreprise ou de l’organisation';

  @override
  String get contactPersonName => 'Nom complet de la personne à contacter';

  @override
  String get contactName => 'Nom du contact';

  @override
  String get organisationName => 'Nom de l’organisation';

  @override
  String get phoneNumber => 'Numéro de téléphone';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String get createNewPassword => 'Créer un nouveau mot de passe';

  @override
  String get chooseNewPassword =>
      'Choisissez un nouveau mot de passe et confirmez-le ci-dessous.';

  @override
  String get resetPassword => 'Réinitialiser le mot de passe';

  @override
  String get passwordResetSuccess => 'Le mot de passe a bien été réinitialisé.';

  @override
  String get continueAction => 'Continuer';

  @override
  String get acceptPrivacyNotice =>
      'J’accepte la politique de confidentialité et consens à utiliser cette application.';

  @override
  String get acceptEnterpriseConsent =>
      'Je consens à l’envoi de cette inscription d’organisation.';

  @override
  String get pleaseAcceptPrivacy =>
      'Veuillez accepter l’avis de confidentialité et de consentement';

  @override
  String get pleaseAcceptConsent => 'Veuillez accepter l’avis de consentement';

  @override
  String get register => 'S’inscrire';

  @override
  String get lostAndFound => 'Objets perdus et trouvés';

  @override
  String requiredField(String fieldName) {
    return '$fieldName est obligatoire';
  }

  @override
  String get emailRequired => 'L’e-mail est obligatoire';

  @override
  String get validEmailRequired => 'Saisissez une adresse e-mail valide';

  @override
  String get passwordRequired => 'Le mot de passe est obligatoire';

  @override
  String get phoneRequired => 'Le numéro de téléphone est obligatoire';

  @override
  String get validPhoneRequired => 'Saisissez un numéro de téléphone valide';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get pleaseConfirmPassword =>
      'La confirmation du mot de passe est obligatoire';

  @override
  String get whatWouldYouLikeToPost => 'Que souhaitez-vous publier ?';

  @override
  String get iLostSomething => 'J’ai perdu quelque chose';

  @override
  String get iFoundSomething => 'J’ai trouvé quelque chose';

  @override
  String get home => 'Accueil';

  @override
  String get browse => 'Parcourir';

  @override
  String get browseIn => 'Parcourir dans';

  @override
  String get create => 'Créer';

  @override
  String get search => 'Rechercher';

  @override
  String get admin => 'Administration';

  @override
  String get community => 'Communauté';

  @override
  String get dashboard => 'Tableau de bord';

  @override
  String get yourCommunities => 'Vos communautés';

  @override
  String get discoverCommunities => 'Découvrir des communautés';

  @override
  String get searchCommunities => 'Rechercher des communautés';

  @override
  String get goodMorning => 'Bonjour,';

  @override
  String get goodAfternoon => 'Bon après-midi,';

  @override
  String get goodEvening => 'Bonsoir,';

  @override
  String newPostsToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouvelles publications aujourd’hui',
      one: '1 nouvelle publication aujourd’hui',
      zero: 'Aucune nouvelle publication aujourd’hui',
    );
    return '$_temp0';
  }

  @override
  String get liveNow => 'En direct';

  @override
  String get enterprise => 'Organisation';

  @override
  String get transport => 'Transport';

  @override
  String get campus => 'Campus';

  @override
  String get sportsCenter => 'Centre sportif';

  @override
  String get scientificInstitution => 'Établissement scientifique';

  @override
  String get open => 'Ouvrir';

  @override
  String get join => 'Rejoindre';

  @override
  String get lostItems => 'Objets perdus';

  @override
  String get foundItems => 'Objets trouvés';

  @override
  String get noLostItemsFound => 'Aucun objet perdu trouvé';

  @override
  String get noFoundItemsFound => 'Aucun objet trouvé';

  @override
  String get all => 'Tous';

  @override
  String get lost => 'Perdu';

  @override
  String get found => 'Trouvé';

  @override
  String get item => 'Objet';

  @override
  String statusItem(String status) {
    return 'Objet $status';
  }

  @override
  String get itemName => 'Nom de l’objet';

  @override
  String get whereDidYouLoseIt => 'Où l’avez-vous perdu ?';

  @override
  String get whereDidYouFindIt => 'Où l’avez-vous trouvé ?';

  @override
  String get communityName => 'Nom de la communauté';

  @override
  String get category => 'Catégorie';

  @override
  String get phones => 'Téléphones';

  @override
  String get accessories => 'Accessoires';

  @override
  String get keys => 'Clés';

  @override
  String get tech => 'Technologie';

  @override
  String get wallets => 'Portefeuilles';

  @override
  String get walletsAndCards => 'Portefeuilles et cartes';

  @override
  String get bags => 'Sacs';

  @override
  String get documents => 'Documents';

  @override
  String get clothing => 'Vêtements';

  @override
  String get other => 'Autre';

  @override
  String get description => 'Description';

  @override
  String get location => 'Lieu';

  @override
  String get dateLost => 'Date de perte';

  @override
  String get dateFound => 'Date de découverte';

  @override
  String get selectDate => 'Sélectionner une date';

  @override
  String get ownerContactInformation => 'Coordonnées du propriétaire';

  @override
  String get yourContactInfo => 'Vos coordonnées';

  @override
  String get name => 'Nom';

  @override
  String get phoneOrEmail => 'Numéro de téléphone ou e-mail';

  @override
  String get phoneOrEmailShort => 'Téléphone ou e-mail';

  @override
  String get postLostItem => 'Publier un objet perdu';

  @override
  String get postFoundItem => 'Publier un objet trouvé';

  @override
  String get postLostItemAction => 'Publier l’objet perdu';

  @override
  String get postFoundItemAction => 'Publier l’objet trouvé';

  @override
  String get pleaseSelectCategory => 'Veuillez sélectionner une catégorie';

  @override
  String get pleaseSelectDateLost => 'Veuillez sélectionner la date de perte';

  @override
  String get pleaseSelectDateFound =>
      'Veuillez sélectionner la date de découverte';

  @override
  String get lostItemSubmitted => 'Objet perdu envoyé avec succès en mode démo';

  @override
  String get foundItemSubmitted => 'Objet trouvé envoyé';

  @override
  String get foundItemSubmittedMessage =>
      'Le signalement de l’objet trouvé a bien été envoyé en mode démo.';

  @override
  String get ok => 'OK';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get blackSamsungPhone => 'Téléphone Samsung noir';

  @override
  String get universityLibrary => 'Bibliothèque universitaire';

  @override
  String get exampleEnsiaCampus => 'ex. : Campus Ensia';

  @override
  String get blackPhoneBlueCase => 'Téléphone noir avec une coque bleue';

  @override
  String get carKeysRedTag => 'ex. : clés de voiture avec un porte-clés rouge';

  @override
  String get communityLocationHint => 'Lieu dans cette communauté';

  @override
  String get dateFormatHint => 'JJ / MM / AAAA';

  @override
  String get itemDescriptionHint =>
      'Couleur, marque ou tout détail permettant d’identifier l’objet.';

  @override
  String get yourName => 'Votre nom';

  @override
  String get ownerContactHint => 'Comment le propriétaire peut vous joindre';

  @override
  String get createYourCommunity => 'Créer votre communauté';

  @override
  String get centralMetroStation => 'Station de métro centrale';

  @override
  String get briefCommunityDescription => 'Décrivez brièvement la communauté';

  @override
  String get addressOrArea => 'Adresse ou zone couverte';

  @override
  String get communityDescription => 'Description de la communauté';

  @override
  String get requestSubmitted => 'Demande envoyée';

  @override
  String inCommunity(String communityName) {
    return 'dans $communityName';
  }

  @override
  String get communityRequestSubmittedMessage =>
      'Votre demande a été envoyée. Cette démo ouvrira le tableau de bord de la communauté dans 10 secondes. Cela ne signifie pas qu’un administrateur a approuvé ou activé votre communauté ; une vérification manuelle reste nécessaire.';

  @override
  String get searchLostItems => 'Rechercher des objets perdus';

  @override
  String get searchFoundItems => 'Rechercher des objets trouvés';

  @override
  String get searchItems => 'Rechercher des objets';

  @override
  String get postedItems => 'Objets publiés';

  @override
  String get yourPostedItems => 'Vos objets publiés';

  @override
  String get yourLostItems => 'Vos objets perdus';

  @override
  String get backToProfile => 'Retour au profil';

  @override
  String get postedYesterday => 'Publié hier';

  @override
  String postedDaysAgo(int count) {
    return 'Publié il y a $count jours';
  }

  @override
  String postedHoursAgo(int count) {
    return 'Publié il y a $count h';
  }

  @override
  String postedMinutesAgo(int count) {
    return 'Publié il y a $count min';
  }

  @override
  String get postedJustNow => 'Publié à l’instant';

  @override
  String get now => 'à l’instant';

  @override
  String minutesAgoShort(int count) {
    return 'il y a $count min';
  }

  @override
  String hoursAgoShort(int count) {
    return 'il y a $count h';
  }

  @override
  String daysAgoShort(int count) {
    return 'il y a $count j';
  }

  @override
  String get noPhoneAvailable =>
      'Aucun numéro de téléphone n’est disponible pour cet objet.';

  @override
  String get couldNotOpenMessaging =>
      'Impossible d’ouvrir la messagerie pour cet objet.';

  @override
  String get couldNotStartCall =>
      'Impossible de lancer un appel pour cet objet.';

  @override
  String get messageTheFinder => 'Écrire à la personne qui a trouvé l’objet';

  @override
  String get messageTheReporter =>
      'Écrire à la personne ayant fait le signalement';

  @override
  String get callTheFinder => 'Appeler la personne qui a trouvé l’objet';

  @override
  String get callTheReporter => 'Appeler la personne ayant fait le signalement';

  @override
  String get finderName => 'Nom de la personne qui l’a trouvé';

  @override
  String get reporterName => 'Nom de la personne ayant fait le signalement';

  @override
  String get noAdditionalDetails =>
      'Aucun détail supplémentaire n’a été fourni.';

  @override
  String get settingsTooltip => 'Paramètres';

  @override
  String get changePhotoTooltip => 'Changer la photo';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get close => 'Fermer';

  @override
  String get delete => 'Supprimer';

  @override
  String get remove => 'Retirer';

  @override
  String get approve => 'Approuver';

  @override
  String get reject => 'Refuser';

  @override
  String get edit => 'Modifier';

  @override
  String get add => 'Ajouter';

  @override
  String get viewCommunityPage => 'Voir la page de la communauté';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get logOut => 'Se déconnecter';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get reportLostItem => 'Signaler un objet perdu';

  @override
  String get postFoundThing => 'Publier un objet trouvé';

  @override
  String get accessDenied => 'Accès refusé';

  @override
  String get noPermission =>
      'Vous n’avez pas l’autorisation d’accéder à cette page.';

  @override
  String get searchPageDescription =>
      'Parcourez et recherchez les objets perdus et trouvés par mot-clé, catégorie ou lieu.';

  @override
  String get createPageDescription =>
      'Signalez un objet perdu ou publiez un objet que vous avez trouvé.';

  @override
  String get profilePageDescription =>
      'Votre compte, vos publications et vos paramètres.';

  @override
  String get adminDashboard => 'Tableau de bord d’administration';

  @override
  String get communityAdmin => 'Administration de la communauté';

  @override
  String get adminDashboardDescription =>
      'Gérez les utilisateurs, les communautés et les signalements sur toute la plateforme.';

  @override
  String get communityAdminDescription =>
      'Modérez les objets et les membres de votre communauté.';

  @override
  String get devMockRole => 'DÉV · rôle fictif';

  @override
  String get deleteCategoryQuestion => 'Supprimer la catégorie ?';

  @override
  String categoryRemovedMessage(String name) {
    return '« $name » sera retiré de la liste.';
  }

  @override
  String get categories => 'Catégories';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catégories',
      one: '1 catégorie',
    );
    return '$_temp0';
  }

  @override
  String get categoryName => 'Nom de la catégorie';

  @override
  String get addCategory => 'Ajouter une catégorie';

  @override
  String get editCategory => 'Modifier la catégorie';

  @override
  String get nameRequired => 'Le nom est obligatoire';

  @override
  String get categoryAlreadyExists => 'Cette catégorie existe déjà';

  @override
  String get noCategoriesYet =>
      'Aucune catégorie pour le moment. Ajoutez-en une pour commencer.';

  @override
  String get retry => 'Réessayer';

  @override
  String get categoriesLoadError =>
      'Impossible de charger les catégories. Vérifiez votre connexion ou vos autorisations, puis réessayez.';

  @override
  String get categoriesPermissionDenied =>
      'Votre session actuelle ne permet pas de gérer les catégories. La gestion nécessite un compte administrateur authentifié.';

  @override
  String get categoriesActionError =>
      'Impossible d’effectuer cette modification. Vérifiez vos autorisations, puis réessayez.';

  @override
  String get categoryCreatedSuccessfully => 'Catégorie ajoutée.';

  @override
  String get categoryUpdatedSuccessfully => 'Catégorie mise à jour.';

  @override
  String get categoryDeletedSuccessfully => 'Catégorie supprimée.';

  @override
  String get categoryStatusUpdatedSuccessfully =>
      'Statut de la catégorie mis à jour.';

  @override
  String get categoryActive => 'Active';

  @override
  String get categoryInactive => 'Inactive';

  @override
  String get pending => 'En attente';

  @override
  String get accepted => 'Acceptée';

  @override
  String get rejected => 'Refusée';

  @override
  String get changeCommunityStatusQuestion =>
      'Modifier le statut de la communauté ?';

  @override
  String communityStatusChangeMessage(String communityName, String status) {
    return '« $communityName » passera au statut $status.';
  }

  @override
  String get noCommunitiesHere => 'Aucune communauté ici';

  @override
  String createdByDate(String creator, String date) {
    return 'Créée par $creator • $date';
  }

  @override
  String get clickToViewCommunityDetails =>
      'Cliquez pour voir les détails de la communauté';

  @override
  String get communityInformation => 'Informations sur la communauté';

  @override
  String get currentStatus => 'Statut actuel';

  @override
  String get communityStatistics => 'Statistiques de la communauté';

  @override
  String get changeCommunityStatus => 'Modifier le statut de la communauté';

  @override
  String get communityStatusChangeHelp =>
      'Vous pouvez modifier ce statut à tout moment, même si la communauté a déjà été refusée.';

  @override
  String get communitiesJoined => 'Communautés rejointes';

  @override
  String registeredDate(String date) {
    return 'Inscrit le $date';
  }

  @override
  String communitiesList(String names) {
    return 'Communautés : $names';
  }

  @override
  String get communities => 'Communautés';

  @override
  String communitiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communautés',
      one: '1 communauté',
    );
    return '$_temp0';
  }

  @override
  String get members => 'Membres';

  @override
  String get lostItemsLabel => 'Objets perdus';

  @override
  String get foundItemsLabel => 'Objets trouvés';

  @override
  String membersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get itemsManagement => 'Gestion des objets';

  @override
  String totalItemsCount(int count) {
    return '$count objets au total';
  }

  @override
  String get searchItemOrPlace => 'Rechercher par nom d’objet ou lieu...';

  @override
  String get resetFilters => 'Réinitialiser les filtres';

  @override
  String get noItemsMatchFilters => 'Aucun objet ne correspond à vos filtres.';

  @override
  String get whoTookThisItem => 'Qui a récupéré cet objet ?';

  @override
  String get fullName => 'Nom complet';

  @override
  String get phoneOptional => 'Téléphone (facultatif)';

  @override
  String get markAsClaimed => 'Marquer comme récupéré';

  @override
  String get markAsUnclaimedQuestion => 'Marquer comme non récupéré ?';

  @override
  String get noItemsYet => 'Aucun objet pour le moment';

  @override
  String get seeAll => 'Tout afficher';

  @override
  String get yourProfile => 'Votre profil';

  @override
  String get itemDetails => 'Détails de l’objet';

  @override
  String get lostItemDetails => 'Détails de l’objet perdu';

  @override
  String get date => 'Date';

  @override
  String get role => 'Rôle';

  @override
  String get user => 'Utilisateur';

  @override
  String get administrator => 'Administrateur';

  @override
  String get status => 'Statut';

  @override
  String get active => 'Actif';

  @override
  String get adminAccount => 'Compte administrateur';

  @override
  String get goodMorningGreeting => 'Bonjour,';

  @override
  String get goodAfternoonGreeting => 'Bon après-midi,';

  @override
  String get goodEveningGreeting => 'Bonsoir,';

  @override
  String get communityItemListTitle => 'Objets perdus et trouvés';

  @override
  String get browseSubtitle => 'Parcourir';

  @override
  String get reportDetails => 'Détails du signalement';

  @override
  String dateLabel(String date) {
    return 'Date : $date';
  }

  @override
  String get whoRecoveredThisItem => 'Qui a retrouvé cet objet ?';

  @override
  String get receiverFullName => 'Nom complet du destinataire';

  @override
  String get recordHandover => 'Enregistrer la remise';

  @override
  String get markAsResolved => 'Marquer comme résolu';

  @override
  String get rejectReturnReportQuestion =>
      'Refuser le signalement de restitution ?';

  @override
  String get removeThisReportQuestion => 'Supprimer ce signalement ?';

  @override
  String get addPhotoAction => 'Ajouter une photo';

  @override
  String get verify => 'Vérifier';

  @override
  String get unpin => 'Désépingler';

  @override
  String get pinToTop => 'Épingler en haut';

  @override
  String get removeReport => 'Supprimer le signalement';

  @override
  String get removeMemberQuestion => 'Retirer ce membre ?';

  @override
  String get approveRequestQuestion => 'Approuver la demande ?';

  @override
  String get rejectRequestQuestion => 'Refuser la demande ?';

  @override
  String get searchMembers => 'Rechercher des membres';

  @override
  String communityMembersCount(int count) {
    return '$count dans la communauté';
  }

  @override
  String get communityInformationSaved =>
      'Les informations de la communauté ont été enregistrées';

  @override
  String get deleteCommunityQuestion => 'Supprimer la communauté ?';

  @override
  String get communitySettings => 'Paramètres de la communauté';

  @override
  String get manage => 'Gérer';

  @override
  String get address => 'Adresse';

  @override
  String get communityGuidelines => 'Règles de la communauté';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get requireApprovalToJoin => 'Exiger une approbation pour rejoindre';

  @override
  String get restoreMockCommunity => 'Restaurer la communauté fictive';

  @override
  String get couldNotOpenPhotoPicker =>
      'Impossible d’ouvrir le sélecteur de photos';

  @override
  String get pendingReview => 'En attente de vérification';

  @override
  String get newAnnouncement => 'Nouvelle annonce';

  @override
  String get messageToCommunity => 'Message à votre communauté';

  @override
  String get editCommunity => 'Modifier la communauté';

  @override
  String get communityStatusOpen => 'Ouvert';

  @override
  String get communityStatusPending => 'En attente de vérification';

  @override
  String get postAnnouncement => 'Publier l’annonce';

  @override
  String itemsCount(int count) {
    return '$count objets';
  }

  @override
  String membersInCommunity(int count) {
    return '$count dans la communauté';
  }

  @override
  String get findyAdmin => 'Findy Admin';

  @override
  String get findyCommunity => 'Findy Communauté';

  @override
  String get manageFindyPlatform => 'Gérer la plateforme Findy';

  @override
  String get welcomeToFindy => 'Bienvenue sur Findy';

  @override
  String get findyTagline => 'Aider chacun à retrouver ce qui compte.';

  @override
  String get mainApp => 'Application principale';

  @override
  String get foundItemsTitle => 'Objets trouvés';

  @override
  String get items => 'Objets';

  @override
  String get groups => 'Groupes';

  @override
  String get people => 'Personnes';

  @override
  String get totalMembers => 'Nombre total de membres';

  @override
  String get totalCommunities => 'Nombre total de communautés';

  @override
  String get totalLostItems => 'Nombre total d’objets perdus';

  @override
  String get totalFoundItems => 'Nombre total d’objets trouvés';

  @override
  String get pendingRequests => 'Demandes en attente';

  @override
  String get recentlyFoundItems => 'Objets récemment trouvés';

  @override
  String get viewAll => 'Tout afficher';

  @override
  String get pendingCommunityRequests => 'Demandes de communauté en attente';

  @override
  String get review => 'Examiner';

  @override
  String get noPendingRequests => 'Aucune demande en attente';

  @override
  String get placeholderAdminProfile =>
      'Profil provisoire. Les paramètres du compte seront ajoutés ultérieurement.';

  @override
  String get type => 'Type';

  @override
  String get claimStatus => 'Statut de récupération';

  @override
  String get allCategories => 'Toutes les catégories';

  @override
  String get allLocations => 'Tous les lieux';

  @override
  String resultsFound(int count) {
    return '$count résultats trouvés';
  }

  @override
  String get selectClaimDate => 'Sélectionner la date de récupération';

  @override
  String get claimDate => 'Date de récupération';

  @override
  String recordRecoveredPerson(String itemName) {
    return 'Indiquez qui a récupéré « $itemName ».';
  }

  @override
  String claimedBy(String name) {
    return 'Récupéré par $name';
  }

  @override
  String get claimedByLabel => 'Récupéré par';

  @override
  String get claimedOn => 'Récupéré le';

  @override
  String get markAsUnclaimed => 'Marquer comme non récupéré';

  @override
  String removeRecordedClaimerMessage(String name) {
    return 'La personne indiquée ($name) sera retirée et l’objet sera de nouveau signalé comme en attente de son propriétaire.';
  }

  @override
  String get communityDeleted => 'Communauté supprimée';

  @override
  String get communityNoLongerExists => 'Cette communauté n’existe plus.';

  @override
  String get thisFieldIsRequired => 'Ce champ est obligatoire';

  @override
  String get recentLostAndFound => 'Objets récemment perdus et trouvés';

  @override
  String get recentActivity => 'Activité récente';

  @override
  String get yourCommunity => 'Votre communauté';

  @override
  String get lostReports => 'Signalements d’objets perdus';

  @override
  String get foundReports => 'Signalements d’objets trouvés';

  @override
  String get noMembersFound => 'Aucun membre trouvé';

  @override
  String joinedDate(String date) {
    return 'A rejoint le $date';
  }

  @override
  String get removeMemberAction => 'Retirer le membre';

  @override
  String get publicCommunityApprovalHint =>
      'Cette communauté est publique : les personnes la rejoignent immédiatement. Activez « Exiger une approbation » dans les paramètres pour examiner les nouvelles demandes.';

  @override
  String requestedDate(String date) {
    return 'Demande du $date';
  }

  @override
  String memberCountTab(int count) {
    return 'Membres ($count)';
  }

  @override
  String requestCountTab(int count) {
    return 'Demandes ($count)';
  }

  @override
  String get communityPhoto => 'Photo de la communauté';

  @override
  String get nameIsRequired => 'Le nom est obligatoire';

  @override
  String get descriptionIsRequired => 'La description est obligatoire';

  @override
  String get communityGuidelinesHelper =>
      'Ce que les membres peuvent publier et le comportement attendu.';

  @override
  String get membership => 'Adhésion';

  @override
  String get privateApprovalDescription =>
      'Privée : vous approuvez ou refusez chaque demande.';

  @override
  String get publicJoinDescription =>
      'Publique : tout le monde peut la rejoindre immédiatement.';

  @override
  String get communityStatus => 'Statut de la communauté';

  @override
  String get approvedByFindyAdmin =>
      'Approuvée par Findy Admin. Visible par les utilisateurs et ouverte aux adhésions.';

  @override
  String get dangerZone => 'Zone sensible';

  @override
  String get deletingCommunityDescription =>
      'La suppression de la communauté retire ses membres et ses signalements.';

  @override
  String get noItemsMatch => 'Aucun objet ne correspond';

  @override
  String reportedByWithName(String name) {
    return 'Signalé par : $name';
  }

  @override
  String reporterPhoneLabel(String phone) {
    return 'Téléphone du déclarant : $phone';
  }

  @override
  String reportedOn(String date) {
    return 'Signalé le : $date';
  }

  @override
  String get handoverInformationRecorded =>
      'Informations de remise enregistrées';

  @override
  String recordWhoReceived(String itemName) {
    return 'Indiquez qui a reçu « $itemName ».';
  }

  @override
  String get reportDate => 'Date du signalement';

  @override
  String get returnReportedByMember => 'Restitution signalée par un membre';

  @override
  String get recoveryInformation => 'Informations de récupération';

  @override
  String get recoveryDate => 'Date de récupération';

  @override
  String get handoverInformation => 'Informations de remise';

  @override
  String get receiverPhone => 'Téléphone du destinataire';

  @override
  String get handoverDate => 'Date de remise';

  @override
  String get updateHandoverInformation => 'Modifier les informations de remise';

  @override
  String get recordWhoTookThisItem => 'Indiquer qui a pris cet objet';

  @override
  String rejectReturnDescription(String member) {
    return 'L’objet repassera à l’état « Ouvert ». $member ne sera pas enregistré comme l’ayant reçu.';
  }

  @override
  String removeReportDescription(String itemName) {
    return '« $itemName » sera retiré de la communauté. Utilisez cette option pour les signalements indésirables ou inappropriés.';
  }

  @override
  String get returningItemRecipient => 'Qui a retrouvé cet objet ?';

  @override
  String recordRecoveredItemPerson(String itemName) {
    return 'Indiquez qui a retrouvé « $itemName ».';
  }

  @override
  String get returnReceiverFullName => 'Nom complet du destinataire';

  @override
  String get lostAndFoundItems => 'Objets perdus et trouvés';

  @override
  String get browseItemsSubtitle => 'Parcourir';

  @override
  String get phoneIsRequired => 'Le téléphone est obligatoire';

  @override
  String get photoPickerError => 'Impossible d’ouvrir le sélecteur de photos';

  @override
  String get announce => 'Annoncer';

  @override
  String get youHaveNoItems => 'Vous n’avez encore aucun objet.';

  @override
  String get changeStatus => 'Modifier le statut';

  @override
  String get statusApproved => 'Approuvé';

  @override
  String get statusOpen => 'Ouvert';

  @override
  String get statusResolved => 'Résolu';

  @override
  String get statusClaimed => 'Récupéré';

  @override
  String get statusUnclaimed => 'Non récupéré';

  @override
  String get phone => 'Téléphone';

  @override
  String get creator => 'Créateur';

  @override
  String get requestDate => 'Date de la demande';

  @override
  String get registered => 'Inscrit';

  @override
  String get joined => 'A rejoint';

  @override
  String get created => 'Créé';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get communityLabel => 'Communauté';

  @override
  String get finder => 'Personne ayant trouvé l’objet';

  @override
  String get finderPhone => 'Téléphone de la personne ayant trouvé l’objet';

  @override
  String get reportedBy => 'Signalé par';

  @override
  String get reporterPhone => 'Téléphone du déclarant';

  @override
  String get receivedBy => 'Reçu par';

  @override
  String get recoveredBy => 'Retrouvé par';

  @override
  String get note => 'Note';

  @override
  String get member => 'Membre';

  @override
  String get phoneOrEmailLabel => 'Téléphone ou e-mail';

  @override
  String get viewDetails => 'Voir les détails';

  @override
  String get findy => 'Findy';

  @override
  String removeMemberConfirmation(String name) {
    return '$name sera retiré de cette communauté.';
  }

  @override
  String approveRequestConfirmation(String name) {
    return '$name deviendra membre de la communauté.';
  }

  @override
  String rejectRequestConfirmation(String name) {
    return '$name ne pourra pas rejoindre la communauté avec cette demande.';
  }

  @override
  String deleteCommunityConfirmation(String name) {
    return 'Cela supprimera « $name » ainsi que tous ses membres et signalements. Cette action est irréversible.';
  }

  @override
  String get theMember => 'Le membre';

  @override
  String get confirm => 'Confirmer';

  @override
  String get returned => 'Restitué';

  @override
  String itemAtLocation(String status, String location) {
    return '$status à $location';
  }

  @override
  String activityAnnouncement(String message) {
    return 'Annonce : $message';
  }

  @override
  String activityHandoverRecorded(String itemName) {
    return 'Remise de « $itemName » enregistrée';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name a rejoint la communauté';
  }

  @override
  String get activityCommunityApproved =>
      'Communauté approuvée par Findy Admin';

  @override
  String get activityCommunityInformationUpdated =>
      'Informations de la communauté mises à jour';

  @override
  String get activityApprovalRequired =>
      'Une approbation est désormais requise pour rejoindre la communauté';

  @override
  String get activityCommunityNowPublic =>
      'La communauté est désormais publique';

  @override
  String activityReportPinned(String itemName) {
    return '« $itemName » épinglé';
  }

  @override
  String activityReportUnpinned(String itemName) {
    return '« $itemName » désépinglé';
  }

  @override
  String activityItemRecovered(String itemName, String name) {
    return '« $itemName » retrouvé par $name';
  }

  @override
  String activityItemHandedOver(String itemName, String name) {
    return '« $itemName » remis à $name';
  }

  @override
  String activityReturnReportRejected(String itemName) {
    return 'Signalement de restitution refusé pour « $itemName »';
  }

  @override
  String activityReportRemoved(String itemName) {
    return 'Signalement supprimé : $itemName';
  }

  @override
  String activityMemberRemoved(String name) {
    return '$name a été retiré de la communauté';
  }

  @override
  String activityJoinRequestRejected(String name) {
    return 'Demande d’adhésion de $name refusée';
  }
}
