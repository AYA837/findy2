import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Findy'**
  String get appTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSaveError.
  ///
  /// In en, this message translates to:
  /// **'Your language preference could not be saved. Please try again.'**
  String get languageSaveError;

  /// No description provided for @themeSaveError.
  ///
  /// In en, this message translates to:
  /// **'Your theme preference could not be saved. Please try again.'**
  String get themeSaveError;

  /// No description provided for @languageAndTheme.
  ///
  /// In en, this message translates to:
  /// **'Language and theme'**
  String get languageAndTheme;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get french;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// No description provided for @pleaseEnterYourName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get pleaseEnterYourName;

  /// No description provided for @saveName.
  ///
  /// In en, this message translates to:
  /// **'Save name'**
  String get saveName;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@university.edu'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the email address associated with your account to reset your password.'**
  String get forgotPasswordDescription;

  /// No description provided for @continueAsEnterprise.
  ///
  /// In en, this message translates to:
  /// **'Continue as an enterprise'**
  String get continueAsEnterprise;

  /// No description provided for @registerEnterprise.
  ///
  /// In en, this message translates to:
  /// **'Register an enterprise'**
  String get registerEnterprise;

  /// No description provided for @enterpriseLogin.
  ///
  /// In en, this message translates to:
  /// **'Enterprise login'**
  String get enterpriseLogin;

  /// No description provided for @enterpriseEmail.
  ///
  /// In en, this message translates to:
  /// **'Enterprise email'**
  String get enterpriseEmail;

  /// No description provided for @enterpriseRegistration.
  ///
  /// In en, this message translates to:
  /// **'Enterprise registration'**
  String get enterpriseRegistration;

  /// No description provided for @enterpriseName.
  ///
  /// In en, this message translates to:
  /// **'Enterprise / organisation name'**
  String get enterpriseName;

  /// No description provided for @contactPersonName.
  ///
  /// In en, this message translates to:
  /// **'Contact person\'\'s full name'**
  String get contactPersonName;

  /// No description provided for @contactName.
  ///
  /// In en, this message translates to:
  /// **'Contact name'**
  String get contactName;

  /// No description provided for @organisationName.
  ///
  /// In en, this message translates to:
  /// **'Organisation name'**
  String get organisationName;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get createNewPassword;

  /// No description provided for @chooseNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password and confirm it below.'**
  String get chooseNewPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @passwordResetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password reset successfully.'**
  String get passwordResetSuccess;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @acceptPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'I accept the privacy notice and consent to use this app.'**
  String get acceptPrivacyNotice;

  /// No description provided for @acceptEnterpriseConsent.
  ///
  /// In en, this message translates to:
  /// **'I consent to submitting this enterprise registration.'**
  String get acceptEnterpriseConsent;

  /// No description provided for @pleaseAcceptPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Please accept the privacy and consent notice'**
  String get pleaseAcceptPrivacy;

  /// No description provided for @pleaseAcceptConsent.
  ///
  /// In en, this message translates to:
  /// **'Please accept the consent notice'**
  String get pleaseAcceptConsent;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @lostAndFound.
  ///
  /// In en, this message translates to:
  /// **'Lost & Found'**
  String get lostAndFound;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} is required'**
  String requiredField(String fieldName);

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @validEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get validEmailRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @phoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get phoneRequired;

  /// No description provided for @validPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get validPhoneRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @pleaseConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password is required'**
  String get pleaseConfirmPassword;

  /// No description provided for @whatWouldYouLikeToPost.
  ///
  /// In en, this message translates to:
  /// **'What would you like to post?'**
  String get whatWouldYouLikeToPost;

  /// No description provided for @iLostSomething.
  ///
  /// In en, this message translates to:
  /// **'I lost something'**
  String get iLostSomething;

  /// No description provided for @iFoundSomething.
  ///
  /// In en, this message translates to:
  /// **'I found something'**
  String get iFoundSomething;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @browse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browse;

  /// No description provided for @browseIn.
  ///
  /// In en, this message translates to:
  /// **'Browse in'**
  String get browseIn;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @yourCommunities.
  ///
  /// In en, this message translates to:
  /// **'Your communities'**
  String get yourCommunities;

  /// No description provided for @discoverCommunities.
  ///
  /// In en, this message translates to:
  /// **'Discover communities'**
  String get discoverCommunities;

  /// No description provided for @searchCommunities.
  ///
  /// In en, this message translates to:
  /// **'Search communities'**
  String get searchCommunities;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning,'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon,'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening,'**
  String get goodEvening;

  /// No description provided for @newPostsToday.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new posts today} =1{1 new post today} other{{count} new posts today}}'**
  String newPostsToday(int count);

  /// No description provided for @liveNow.
  ///
  /// In en, this message translates to:
  /// **'Live now'**
  String get liveNow;

  /// No description provided for @enterprise.
  ///
  /// In en, this message translates to:
  /// **'Enterprise'**
  String get enterprise;

  /// No description provided for @transport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get transport;

  /// No description provided for @campus.
  ///
  /// In en, this message translates to:
  /// **'Campus'**
  String get campus;

  /// No description provided for @sportsCenter.
  ///
  /// In en, this message translates to:
  /// **'Sports Center'**
  String get sportsCenter;

  /// No description provided for @scientificInstitution.
  ///
  /// In en, this message translates to:
  /// **'Scientific institution'**
  String get scientificInstitution;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @join.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// No description provided for @lostItems.
  ///
  /// In en, this message translates to:
  /// **'Lost items'**
  String get lostItems;

  /// No description provided for @foundItems.
  ///
  /// In en, this message translates to:
  /// **'Found items'**
  String get foundItems;

  /// No description provided for @noLostItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No lost items found'**
  String get noLostItemsFound;

  /// No description provided for @noFoundItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No found items found'**
  String get noFoundItemsFound;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @lost.
  ///
  /// In en, this message translates to:
  /// **'Lost'**
  String get lost;

  /// No description provided for @found.
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get found;

  /// No description provided for @item.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get item;

  /// No description provided for @statusItem.
  ///
  /// In en, this message translates to:
  /// **'{status} item'**
  String statusItem(String status);

  /// No description provided for @itemName.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get itemName;

  /// No description provided for @whereDidYouLoseIt.
  ///
  /// In en, this message translates to:
  /// **'Where did you lose it?'**
  String get whereDidYouLoseIt;

  /// No description provided for @whereDidYouFindIt.
  ///
  /// In en, this message translates to:
  /// **'Where did you find it?'**
  String get whereDidYouFindIt;

  /// No description provided for @communityName.
  ///
  /// In en, this message translates to:
  /// **'Community name'**
  String get communityName;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @phones.
  ///
  /// In en, this message translates to:
  /// **'Phones'**
  String get phones;

  /// No description provided for @accessories.
  ///
  /// In en, this message translates to:
  /// **'Accessories'**
  String get accessories;

  /// No description provided for @keys.
  ///
  /// In en, this message translates to:
  /// **'Keys'**
  String get keys;

  /// No description provided for @tech.
  ///
  /// In en, this message translates to:
  /// **'Tech'**
  String get tech;

  /// No description provided for @wallets.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get wallets;

  /// No description provided for @walletsAndCards.
  ///
  /// In en, this message translates to:
  /// **'Wallets and cards'**
  String get walletsAndCards;

  /// No description provided for @bags.
  ///
  /// In en, this message translates to:
  /// **'Bags'**
  String get bags;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @clothing.
  ///
  /// In en, this message translates to:
  /// **'Clothing'**
  String get clothing;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @dateLost.
  ///
  /// In en, this message translates to:
  /// **'Date lost'**
  String get dateLost;

  /// No description provided for @dateFound.
  ///
  /// In en, this message translates to:
  /// **'Date found'**
  String get dateFound;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// No description provided for @ownerContactInformation.
  ///
  /// In en, this message translates to:
  /// **'Owner\'\'s contact information'**
  String get ownerContactInformation;

  /// No description provided for @yourContactInfo.
  ///
  /// In en, this message translates to:
  /// **'Your contact info'**
  String get yourContactInfo;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @phoneOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Phone number or email'**
  String get phoneOrEmail;

  /// No description provided for @phoneOrEmailShort.
  ///
  /// In en, this message translates to:
  /// **'Phone or email'**
  String get phoneOrEmailShort;

  /// No description provided for @postLostItem.
  ///
  /// In en, this message translates to:
  /// **'Post a lost item'**
  String get postLostItem;

  /// No description provided for @postFoundItem.
  ///
  /// In en, this message translates to:
  /// **'Post a found item'**
  String get postFoundItem;

  /// No description provided for @postLostItemAction.
  ///
  /// In en, this message translates to:
  /// **'Post lost item'**
  String get postLostItemAction;

  /// No description provided for @postFoundItemAction.
  ///
  /// In en, this message translates to:
  /// **'Post found item'**
  String get postFoundItemAction;

  /// No description provided for @pleaseSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get pleaseSelectCategory;

  /// No description provided for @pleaseSelectDateLost.
  ///
  /// In en, this message translates to:
  /// **'Please select the date lost'**
  String get pleaseSelectDateLost;

  /// No description provided for @pleaseSelectDateFound.
  ///
  /// In en, this message translates to:
  /// **'Please select the date found'**
  String get pleaseSelectDateFound;

  /// No description provided for @lostItemSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Lost item submitted successfully in demo mode'**
  String get lostItemSubmitted;

  /// No description provided for @foundItemSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Found item submitted'**
  String get foundItemSubmitted;

  /// No description provided for @foundItemSubmittedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your found-item report was submitted successfully in demo mode.'**
  String get foundItemSubmittedMessage;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get addPhoto;

  /// No description provided for @blackSamsungPhone.
  ///
  /// In en, this message translates to:
  /// **'Black Samsung phone'**
  String get blackSamsungPhone;

  /// No description provided for @universityLibrary.
  ///
  /// In en, this message translates to:
  /// **'University Library'**
  String get universityLibrary;

  /// No description provided for @exampleEnsiaCampus.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ensia Campus'**
  String get exampleEnsiaCampus;

  /// No description provided for @blackPhoneBlueCase.
  ///
  /// In en, this message translates to:
  /// **'Black phone with a blue case'**
  String get blackPhoneBlueCase;

  /// No description provided for @carKeysRedTag.
  ///
  /// In en, this message translates to:
  /// **'e.g. Car keys with red tag'**
  String get carKeysRedTag;

  /// No description provided for @communityLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Location in this community'**
  String get communityLocationHint;

  /// No description provided for @dateFormatHint.
  ///
  /// In en, this message translates to:
  /// **'DD / MM / YYYY'**
  String get dateFormatHint;

  /// No description provided for @itemDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Colour, brand, anything that helps identify the item.'**
  String get itemDescriptionHint;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get yourName;

  /// No description provided for @ownerContactHint.
  ///
  /// In en, this message translates to:
  /// **'How the owner can reach you'**
  String get ownerContactHint;

  /// No description provided for @createYourCommunity.
  ///
  /// In en, this message translates to:
  /// **'Create your community'**
  String get createYourCommunity;

  /// No description provided for @centralMetroStation.
  ///
  /// In en, this message translates to:
  /// **'Central Metro Station'**
  String get centralMetroStation;

  /// No description provided for @briefCommunityDescription.
  ///
  /// In en, this message translates to:
  /// **'Briefly describe the community'**
  String get briefCommunityDescription;

  /// No description provided for @addressOrArea.
  ///
  /// In en, this message translates to:
  /// **'Address or area covered'**
  String get addressOrArea;

  /// No description provided for @communityDescription.
  ///
  /// In en, this message translates to:
  /// **'Community description'**
  String get communityDescription;

  /// No description provided for @requestSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Request submitted'**
  String get requestSubmitted;

  /// No description provided for @inCommunity.
  ///
  /// In en, this message translates to:
  /// **'in {communityName}'**
  String inCommunity(String communityName);

  /// No description provided for @communityRequestSubmittedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your request has been submitted. This demo will continue to the Community Dashboard in 10 seconds. This does not mean an administrator has approved or activated your community; manual verification is still required.'**
  String get communityRequestSubmittedMessage;

  /// No description provided for @searchLostItems.
  ///
  /// In en, this message translates to:
  /// **'Search lost items'**
  String get searchLostItems;

  /// No description provided for @searchFoundItems.
  ///
  /// In en, this message translates to:
  /// **'Search found items'**
  String get searchFoundItems;

  /// No description provided for @searchItems.
  ///
  /// In en, this message translates to:
  /// **'Search items'**
  String get searchItems;

  /// No description provided for @postedItems.
  ///
  /// In en, this message translates to:
  /// **'Posted items'**
  String get postedItems;

  /// No description provided for @yourPostedItems.
  ///
  /// In en, this message translates to:
  /// **'Your posted items'**
  String get yourPostedItems;

  /// No description provided for @yourLostItems.
  ///
  /// In en, this message translates to:
  /// **'Your lost items'**
  String get yourLostItems;

  /// No description provided for @backToProfile.
  ///
  /// In en, this message translates to:
  /// **'Back to profile'**
  String get backToProfile;

  /// No description provided for @postedYesterday.
  ///
  /// In en, this message translates to:
  /// **'Posted yesterday'**
  String get postedYesterday;

  /// No description provided for @postedDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'Posted {count} days ago'**
  String postedDaysAgo(int count);

  /// No description provided for @postedHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'Posted {count}h ago'**
  String postedHoursAgo(int count);

  /// No description provided for @postedMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'Posted {count}m ago'**
  String postedMinutesAgo(int count);

  /// No description provided for @postedJustNow.
  ///
  /// In en, this message translates to:
  /// **'Posted just now'**
  String get postedJustNow;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get now;

  /// No description provided for @minutesAgoShort.
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String minutesAgoShort(int count);

  /// No description provided for @hoursAgoShort.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String hoursAgoShort(int count);

  /// No description provided for @daysAgoShort.
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String daysAgoShort(int count);

  /// No description provided for @noPhoneAvailable.
  ///
  /// In en, this message translates to:
  /// **'No phone number is available for this item.'**
  String get noPhoneAvailable;

  /// No description provided for @couldNotOpenMessaging.
  ///
  /// In en, this message translates to:
  /// **'Could not open messaging for this item.'**
  String get couldNotOpenMessaging;

  /// No description provided for @couldNotStartCall.
  ///
  /// In en, this message translates to:
  /// **'Could not start a call for this item.'**
  String get couldNotStartCall;

  /// No description provided for @messageTheFinder.
  ///
  /// In en, this message translates to:
  /// **'Message the finder'**
  String get messageTheFinder;

  /// No description provided for @messageTheReporter.
  ///
  /// In en, this message translates to:
  /// **'Message the reporter'**
  String get messageTheReporter;

  /// No description provided for @callTheFinder.
  ///
  /// In en, this message translates to:
  /// **'Call the finder'**
  String get callTheFinder;

  /// No description provided for @callTheReporter.
  ///
  /// In en, this message translates to:
  /// **'Call the reporter'**
  String get callTheReporter;

  /// No description provided for @finderName.
  ///
  /// In en, this message translates to:
  /// **'Finder name'**
  String get finderName;

  /// No description provided for @reporterName.
  ///
  /// In en, this message translates to:
  /// **'Reporter name'**
  String get reporterName;

  /// No description provided for @noAdditionalDetails.
  ///
  /// In en, this message translates to:
  /// **'No additional details were provided.'**
  String get noAdditionalDetails;

  /// No description provided for @settingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTooltip;

  /// No description provided for @changePhotoTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhotoTooltip;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @viewCommunityPage.
  ///
  /// In en, this message translates to:
  /// **'View Community Page'**
  String get viewCommunityPage;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @reportLostItem.
  ///
  /// In en, this message translates to:
  /// **'Report a lost item'**
  String get reportLostItem;

  /// No description provided for @postFoundThing.
  ///
  /// In en, this message translates to:
  /// **'Post a found item'**
  String get postFoundThing;

  /// No description provided for @accessDenied.
  ///
  /// In en, this message translates to:
  /// **'Access denied'**
  String get accessDenied;

  /// No description provided for @noPermission.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view this page.'**
  String get noPermission;

  /// No description provided for @searchPageDescription.
  ///
  /// In en, this message translates to:
  /// **'Browse and search lost and found items by keyword, category or place.'**
  String get searchPageDescription;

  /// No description provided for @createPageDescription.
  ///
  /// In en, this message translates to:
  /// **'Report a lost item or post something you found.'**
  String get createPageDescription;

  /// No description provided for @profilePageDescription.
  ///
  /// In en, this message translates to:
  /// **'Your account, your posts and your settings.'**
  String get profilePageDescription;

  /// No description provided for @adminDashboard.
  ///
  /// In en, this message translates to:
  /// **'Admin Dashboard'**
  String get adminDashboard;

  /// No description provided for @communityAdmin.
  ///
  /// In en, this message translates to:
  /// **'Community Admin'**
  String get communityAdmin;

  /// No description provided for @adminDashboardDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage users, communities and reported content across the whole platform.'**
  String get adminDashboardDescription;

  /// No description provided for @communityAdminDescription.
  ///
  /// In en, this message translates to:
  /// **'Moderate items and members of your community.'**
  String get communityAdminDescription;

  /// No description provided for @devMockRole.
  ///
  /// In en, this message translates to:
  /// **'DEV · mock role'**
  String get devMockRole;

  /// No description provided for @deleteCategoryQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete category?'**
  String get deleteCategoryQuestion;

  /// No description provided for @categoryRemovedMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed from the list.'**
  String categoryRemovedMessage(String name);

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @categoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 category} other{{count} categories}}'**
  String categoriesCount(int count);

  /// No description provided for @categoryName.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get categoryName;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addCategory;

  /// No description provided for @editCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get editCategory;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameRequired;

  /// No description provided for @categoryAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This category already exists'**
  String get categoryAlreadyExists;

  /// No description provided for @noCategoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No categories yet. Add one to get started.'**
  String get noCategoriesYet;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @categoriesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories. Check your connection or permissions and try again.'**
  String get categoriesLoadError;

  /// No description provided for @categoriesPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Your current session is not permitted to manage categories. Management requires an authenticated user with admin access.'**
  String get categoriesPermissionDenied;

  /// No description provided for @categoriesActionError.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the category change. Check your permissions and try again.'**
  String get categoriesActionError;

  /// No description provided for @categoryCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Category added.'**
  String get categoryCreatedSuccessfully;

  /// No description provided for @categoryUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Category updated.'**
  String get categoryUpdatedSuccessfully;

  /// No description provided for @categoryDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Category deleted.'**
  String get categoryDeletedSuccessfully;

  /// No description provided for @categoryStatusUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Category status updated.'**
  String get categoryStatusUpdatedSuccessfully;

  /// No description provided for @categoryActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get categoryActive;

  /// No description provided for @categoryInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get categoryInactive;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @changeCommunityStatusQuestion.
  ///
  /// In en, this message translates to:
  /// **'Change community status?'**
  String get changeCommunityStatusQuestion;

  /// No description provided for @communityStatusChangeMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{communityName}\" will be changed to {status}.'**
  String communityStatusChangeMessage(String communityName, String status);

  /// No description provided for @noCommunitiesHere.
  ///
  /// In en, this message translates to:
  /// **'No communities here'**
  String get noCommunitiesHere;

  /// No description provided for @createdByDate.
  ///
  /// In en, this message translates to:
  /// **'Created by {creator} • {date}'**
  String createdByDate(String creator, String date);

  /// No description provided for @clickToViewCommunityDetails.
  ///
  /// In en, this message translates to:
  /// **'Click to view community details'**
  String get clickToViewCommunityDetails;

  /// No description provided for @communityInformation.
  ///
  /// In en, this message translates to:
  /// **'Community information'**
  String get communityInformation;

  /// No description provided for @currentStatus.
  ///
  /// In en, this message translates to:
  /// **'Current status'**
  String get currentStatus;

  /// No description provided for @communityStatistics.
  ///
  /// In en, this message translates to:
  /// **'Community statistics'**
  String get communityStatistics;

  /// No description provided for @changeCommunityStatus.
  ///
  /// In en, this message translates to:
  /// **'Change community status'**
  String get changeCommunityStatus;

  /// No description provided for @communityStatusChangeHelp.
  ///
  /// In en, this message translates to:
  /// **'You can change this status at any time, even if the community was previously rejected.'**
  String get communityStatusChangeHelp;

  /// No description provided for @communitiesJoined.
  ///
  /// In en, this message translates to:
  /// **'Communities joined'**
  String get communitiesJoined;

  /// No description provided for @registeredDate.
  ///
  /// In en, this message translates to:
  /// **'Registered {date}'**
  String registeredDate(String date);

  /// No description provided for @communitiesList.
  ///
  /// In en, this message translates to:
  /// **'Communities: {names}'**
  String communitiesList(String names);

  /// No description provided for @communities.
  ///
  /// In en, this message translates to:
  /// **'Communities'**
  String get communities;

  /// No description provided for @communitiesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 community} other{{count} communities}}'**
  String communitiesCount(int count);

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @lostItemsLabel.
  ///
  /// In en, this message translates to:
  /// **'Lost items'**
  String get lostItemsLabel;

  /// No description provided for @foundItemsLabel.
  ///
  /// In en, this message translates to:
  /// **'Found items'**
  String get foundItemsLabel;

  /// No description provided for @membersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 member} other{{count} members}}'**
  String membersCount(int count);

  /// No description provided for @itemsManagement.
  ///
  /// In en, this message translates to:
  /// **'Items Management'**
  String get itemsManagement;

  /// No description provided for @totalItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} total items'**
  String totalItemsCount(int count);

  /// No description provided for @searchItemOrPlace.
  ///
  /// In en, this message translates to:
  /// **'Search by item name or place...'**
  String get searchItemOrPlace;

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get resetFilters;

  /// No description provided for @noItemsMatchFilters.
  ///
  /// In en, this message translates to:
  /// **'No items match your filters.'**
  String get noItemsMatchFilters;

  /// No description provided for @whoTookThisItem.
  ///
  /// In en, this message translates to:
  /// **'Who took this item?'**
  String get whoTookThisItem;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @phoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get phoneOptional;

  /// No description provided for @markAsClaimed.
  ///
  /// In en, this message translates to:
  /// **'Mark as claimed'**
  String get markAsClaimed;

  /// No description provided for @markAsUnclaimedQuestion.
  ///
  /// In en, this message translates to:
  /// **'Mark as unclaimed?'**
  String get markAsUnclaimedQuestion;

  /// No description provided for @noItemsYet.
  ///
  /// In en, this message translates to:
  /// **'No items yet'**
  String get noItemsYet;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get yourProfile;

  /// No description provided for @itemDetails.
  ///
  /// In en, this message translates to:
  /// **'Item details'**
  String get itemDetails;

  /// No description provided for @lostItemDetails.
  ///
  /// In en, this message translates to:
  /// **'Lost item details'**
  String get lostItemDetails;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @administrator.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get administrator;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @adminAccount.
  ///
  /// In en, this message translates to:
  /// **'Admin account'**
  String get adminAccount;

  /// No description provided for @goodMorningGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good morning,'**
  String get goodMorningGreeting;

  /// No description provided for @goodAfternoonGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon,'**
  String get goodAfternoonGreeting;

  /// No description provided for @goodEveningGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good evening,'**
  String get goodEveningGreeting;

  /// No description provided for @communityItemListTitle.
  ///
  /// In en, this message translates to:
  /// **'Lost & Found Items'**
  String get communityItemListTitle;

  /// No description provided for @browseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browseSubtitle;

  /// No description provided for @reportDetails.
  ///
  /// In en, this message translates to:
  /// **'Report details'**
  String get reportDetails;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date: {date}'**
  String dateLabel(String date);

  /// No description provided for @whoRecoveredThisItem.
  ///
  /// In en, this message translates to:
  /// **'Who recovered this item?'**
  String get whoRecoveredThisItem;

  /// No description provided for @receiverFullName.
  ///
  /// In en, this message translates to:
  /// **'Receiver full name'**
  String get receiverFullName;

  /// No description provided for @recordHandover.
  ///
  /// In en, this message translates to:
  /// **'Record handover'**
  String get recordHandover;

  /// No description provided for @markAsResolved.
  ///
  /// In en, this message translates to:
  /// **'Mark as resolved'**
  String get markAsResolved;

  /// No description provided for @rejectReturnReportQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reject return report?'**
  String get rejectReturnReportQuestion;

  /// No description provided for @removeThisReportQuestion.
  ///
  /// In en, this message translates to:
  /// **'Remove this report?'**
  String get removeThisReportQuestion;

  /// No description provided for @addPhotoAction.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addPhotoAction;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpin;

  /// No description provided for @pinToTop.
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get pinToTop;

  /// No description provided for @removeReport.
  ///
  /// In en, this message translates to:
  /// **'Remove report'**
  String get removeReport;

  /// No description provided for @removeMemberQuestion.
  ///
  /// In en, this message translates to:
  /// **'Remove member?'**
  String get removeMemberQuestion;

  /// No description provided for @approveRequestQuestion.
  ///
  /// In en, this message translates to:
  /// **'Approve request?'**
  String get approveRequestQuestion;

  /// No description provided for @rejectRequestQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reject request?'**
  String get rejectRequestQuestion;

  /// No description provided for @searchMembers.
  ///
  /// In en, this message translates to:
  /// **'Search members'**
  String get searchMembers;

  /// No description provided for @communityMembersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} in the community'**
  String communityMembersCount(int count);

  /// No description provided for @communityInformationSaved.
  ///
  /// In en, this message translates to:
  /// **'Community information saved'**
  String get communityInformationSaved;

  /// No description provided for @deleteCommunityQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete community?'**
  String get deleteCommunityQuestion;

  /// No description provided for @communitySettings.
  ///
  /// In en, this message translates to:
  /// **'Community settings'**
  String get communitySettings;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @communityGuidelines.
  ///
  /// In en, this message translates to:
  /// **'Community guidelines'**
  String get communityGuidelines;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @requireApprovalToJoin.
  ///
  /// In en, this message translates to:
  /// **'Require approval to join'**
  String get requireApprovalToJoin;

  /// No description provided for @restoreMockCommunity.
  ///
  /// In en, this message translates to:
  /// **'Restore mock community'**
  String get restoreMockCommunity;

  /// No description provided for @couldNotOpenPhotoPicker.
  ///
  /// In en, this message translates to:
  /// **'Could not open the photo picker'**
  String get couldNotOpenPhotoPicker;

  /// No description provided for @pendingReview.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get pendingReview;

  /// No description provided for @newAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'New announcement'**
  String get newAnnouncement;

  /// No description provided for @messageToCommunity.
  ///
  /// In en, this message translates to:
  /// **'Message to your community'**
  String get messageToCommunity;

  /// No description provided for @editCommunity.
  ///
  /// In en, this message translates to:
  /// **'Edit community'**
  String get editCommunity;

  /// No description provided for @communityStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get communityStatusOpen;

  /// No description provided for @communityStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get communityStatusPending;

  /// No description provided for @postAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Post announcement'**
  String get postAnnouncement;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemsCount(int count);

  /// No description provided for @membersInCommunity.
  ///
  /// In en, this message translates to:
  /// **'{count} in the community'**
  String membersInCommunity(int count);

  /// No description provided for @findyAdmin.
  ///
  /// In en, this message translates to:
  /// **'Findy Admin'**
  String get findyAdmin;

  /// No description provided for @findyCommunity.
  ///
  /// In en, this message translates to:
  /// **'Findy Community'**
  String get findyCommunity;

  /// No description provided for @manageFindyPlatform.
  ///
  /// In en, this message translates to:
  /// **'Manage the Findy platform'**
  String get manageFindyPlatform;

  /// No description provided for @welcomeToFindy.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Findy'**
  String get welcomeToFindy;

  /// No description provided for @findyTagline.
  ///
  /// In en, this message translates to:
  /// **'Helping people find what matters.'**
  String get findyTagline;

  /// No description provided for @mainApp.
  ///
  /// In en, this message translates to:
  /// **'Main App'**
  String get mainApp;

  /// No description provided for @foundItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Found Items'**
  String get foundItemsTitle;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groups;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get people;

  /// No description provided for @totalMembers.
  ///
  /// In en, this message translates to:
  /// **'Total members'**
  String get totalMembers;

  /// No description provided for @totalCommunities.
  ///
  /// In en, this message translates to:
  /// **'Total communities'**
  String get totalCommunities;

  /// No description provided for @totalLostItems.
  ///
  /// In en, this message translates to:
  /// **'Total lost items'**
  String get totalLostItems;

  /// No description provided for @totalFoundItems.
  ///
  /// In en, this message translates to:
  /// **'Total found items'**
  String get totalFoundItems;

  /// No description provided for @pendingRequests.
  ///
  /// In en, this message translates to:
  /// **'Pending requests'**
  String get pendingRequests;

  /// No description provided for @recentlyFoundItems.
  ///
  /// In en, this message translates to:
  /// **'Recently found items'**
  String get recentlyFoundItems;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @pendingCommunityRequests.
  ///
  /// In en, this message translates to:
  /// **'Pending community requests'**
  String get pendingCommunityRequests;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @noPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'No pending requests'**
  String get noPendingRequests;

  /// No description provided for @placeholderAdminProfile.
  ///
  /// In en, this message translates to:
  /// **'Placeholder profile. Account settings will be added later.'**
  String get placeholderAdminProfile;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @claimStatus.
  ///
  /// In en, this message translates to:
  /// **'Claim status'**
  String get claimStatus;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @allLocations.
  ///
  /// In en, this message translates to:
  /// **'All locations'**
  String get allLocations;

  /// No description provided for @resultsFound.
  ///
  /// In en, this message translates to:
  /// **'{count} results found'**
  String resultsFound(int count);

  /// No description provided for @selectClaimDate.
  ///
  /// In en, this message translates to:
  /// **'Select claim date'**
  String get selectClaimDate;

  /// No description provided for @claimDate.
  ///
  /// In en, this message translates to:
  /// **'Claim date'**
  String get claimDate;

  /// No description provided for @recordRecoveredPerson.
  ///
  /// In en, this message translates to:
  /// **'Record the person who recovered \"{itemName}\".'**
  String recordRecoveredPerson(String itemName);

  /// No description provided for @claimedBy.
  ///
  /// In en, this message translates to:
  /// **'Claimed by {name}'**
  String claimedBy(String name);

  /// No description provided for @claimedByLabel.
  ///
  /// In en, this message translates to:
  /// **'Claimed by'**
  String get claimedByLabel;

  /// No description provided for @claimedOn.
  ///
  /// In en, this message translates to:
  /// **'Claimed on'**
  String get claimedOn;

  /// No description provided for @markAsUnclaimed.
  ///
  /// In en, this message translates to:
  /// **'Mark as unclaimed'**
  String get markAsUnclaimed;

  /// No description provided for @removeRecordedClaimerMessage.
  ///
  /// In en, this message translates to:
  /// **'The recorded claimer ({name}) will be removed and the item will be shown as waiting for its owner again.'**
  String removeRecordedClaimerMessage(String name);

  /// No description provided for @communityDeleted.
  ///
  /// In en, this message translates to:
  /// **'Community deleted'**
  String get communityDeleted;

  /// No description provided for @communityNoLongerExists.
  ///
  /// In en, this message translates to:
  /// **'This community no longer exists.'**
  String get communityNoLongerExists;

  /// No description provided for @thisFieldIsRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get thisFieldIsRequired;

  /// No description provided for @recentLostAndFound.
  ///
  /// In en, this message translates to:
  /// **'Recent lost & found'**
  String get recentLostAndFound;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recentActivity;

  /// No description provided for @yourCommunity.
  ///
  /// In en, this message translates to:
  /// **'Your community'**
  String get yourCommunity;

  /// No description provided for @lostReports.
  ///
  /// In en, this message translates to:
  /// **'Lost reports'**
  String get lostReports;

  /// No description provided for @foundReports.
  ///
  /// In en, this message translates to:
  /// **'Found reports'**
  String get foundReports;

  /// No description provided for @noMembersFound.
  ///
  /// In en, this message translates to:
  /// **'No members found'**
  String get noMembersFound;

  /// No description provided for @joinedDate.
  ///
  /// In en, this message translates to:
  /// **'Joined {date}'**
  String joinedDate(String date);

  /// No description provided for @removeMemberAction.
  ///
  /// In en, this message translates to:
  /// **'Remove member'**
  String get removeMemberAction;

  /// No description provided for @publicCommunityApprovalHint.
  ///
  /// In en, this message translates to:
  /// **'This community is public, so people join instantly. Turn on \"Require approval\" in Settings to review new requests.'**
  String get publicCommunityApprovalHint;

  /// No description provided for @requestedDate.
  ///
  /// In en, this message translates to:
  /// **'Requested {date}'**
  String requestedDate(String date);

  /// No description provided for @memberCountTab.
  ///
  /// In en, this message translates to:
  /// **'Members ({count})'**
  String memberCountTab(int count);

  /// No description provided for @requestCountTab.
  ///
  /// In en, this message translates to:
  /// **'Requests ({count})'**
  String requestCountTab(int count);

  /// No description provided for @communityPhoto.
  ///
  /// In en, this message translates to:
  /// **'Community photo'**
  String get communityPhoto;

  /// No description provided for @nameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameIsRequired;

  /// No description provided for @descriptionIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Description is required'**
  String get descriptionIsRequired;

  /// No description provided for @communityGuidelinesHelper.
  ///
  /// In en, this message translates to:
  /// **'What members can post and how they should behave.'**
  String get communityGuidelinesHelper;

  /// No description provided for @membership.
  ///
  /// In en, this message translates to:
  /// **'Membership'**
  String get membership;

  /// No description provided for @privateApprovalDescription.
  ///
  /// In en, this message translates to:
  /// **'Private: you approve or reject each request.'**
  String get privateApprovalDescription;

  /// No description provided for @publicJoinDescription.
  ///
  /// In en, this message translates to:
  /// **'Public: anyone can join instantly.'**
  String get publicJoinDescription;

  /// No description provided for @communityStatus.
  ///
  /// In en, this message translates to:
  /// **'Community status'**
  String get communityStatus;

  /// No description provided for @approvedByFindyAdmin.
  ///
  /// In en, this message translates to:
  /// **'Approved by Findy Admin. Visible to users and open to join.'**
  String get approvedByFindyAdmin;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get dangerZone;

  /// No description provided for @deletingCommunityDescription.
  ///
  /// In en, this message translates to:
  /// **'Deleting the community removes its members and reports.'**
  String get deletingCommunityDescription;

  /// No description provided for @noItemsMatch.
  ///
  /// In en, this message translates to:
  /// **'No items match'**
  String get noItemsMatch;

  /// No description provided for @reportedByWithName.
  ///
  /// In en, this message translates to:
  /// **'Reported by: {name}'**
  String reportedByWithName(String name);

  /// No description provided for @reporterPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Reporter phone: {phone}'**
  String reporterPhoneLabel(String phone);

  /// No description provided for @reportedOn.
  ///
  /// In en, this message translates to:
  /// **'Reported on: {date}'**
  String reportedOn(String date);

  /// No description provided for @handoverInformationRecorded.
  ///
  /// In en, this message translates to:
  /// **'Handover information recorded'**
  String get handoverInformationRecorded;

  /// No description provided for @recordWhoReceived.
  ///
  /// In en, this message translates to:
  /// **'Record who received \"{itemName}\".'**
  String recordWhoReceived(String itemName);

  /// No description provided for @reportDate.
  ///
  /// In en, this message translates to:
  /// **'Report date'**
  String get reportDate;

  /// No description provided for @returnReportedByMember.
  ///
  /// In en, this message translates to:
  /// **'Return reported by a member'**
  String get returnReportedByMember;

  /// No description provided for @recoveryInformation.
  ///
  /// In en, this message translates to:
  /// **'Recovery information'**
  String get recoveryInformation;

  /// No description provided for @recoveryDate.
  ///
  /// In en, this message translates to:
  /// **'Recovery date'**
  String get recoveryDate;

  /// No description provided for @handoverInformation.
  ///
  /// In en, this message translates to:
  /// **'Handover information'**
  String get handoverInformation;

  /// No description provided for @receiverPhone.
  ///
  /// In en, this message translates to:
  /// **'Receiver phone'**
  String get receiverPhone;

  /// No description provided for @handoverDate.
  ///
  /// In en, this message translates to:
  /// **'Handover date'**
  String get handoverDate;

  /// No description provided for @updateHandoverInformation.
  ///
  /// In en, this message translates to:
  /// **'Update handover information'**
  String get updateHandoverInformation;

  /// No description provided for @recordWhoTookThisItem.
  ///
  /// In en, this message translates to:
  /// **'Record who took this item'**
  String get recordWhoTookThisItem;

  /// No description provided for @rejectReturnDescription.
  ///
  /// In en, this message translates to:
  /// **'The item will go back to Open. {member} will not be recorded as having received it.'**
  String rejectReturnDescription(String member);

  /// No description provided for @removeReportDescription.
  ///
  /// In en, this message translates to:
  /// **'\"{itemName}\" will be removed from the community. Use this for spam or inappropriate reports.'**
  String removeReportDescription(String itemName);

  /// No description provided for @returningItemRecipient.
  ///
  /// In en, this message translates to:
  /// **'Who recovered this item?'**
  String get returningItemRecipient;

  /// No description provided for @recordRecoveredItemPerson.
  ///
  /// In en, this message translates to:
  /// **'Record who recovered \"{itemName}\".'**
  String recordRecoveredItemPerson(String itemName);

  /// No description provided for @returnReceiverFullName.
  ///
  /// In en, this message translates to:
  /// **'Receiver full name'**
  String get returnReceiverFullName;

  /// No description provided for @lostAndFoundItems.
  ///
  /// In en, this message translates to:
  /// **'Lost & Found Items'**
  String get lostAndFoundItems;

  /// No description provided for @browseItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browseItemsSubtitle;

  /// No description provided for @phoneIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone is required'**
  String get phoneIsRequired;

  /// No description provided for @photoPickerError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the photo picker'**
  String get photoPickerError;

  /// No description provided for @announce.
  ///
  /// In en, this message translates to:
  /// **'Announce'**
  String get announce;

  /// No description provided for @youHaveNoItems.
  ///
  /// In en, this message translates to:
  /// **'You have no items yet.'**
  String get youHaveNoItems;

  /// No description provided for @changeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change status'**
  String get changeStatus;

  /// No description provided for @statusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get statusApproved;

  /// No description provided for @statusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get statusOpen;

  /// No description provided for @statusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get statusResolved;

  /// No description provided for @statusClaimed.
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get statusClaimed;

  /// No description provided for @statusUnclaimed.
  ///
  /// In en, this message translates to:
  /// **'Unclaimed'**
  String get statusUnclaimed;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @creator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get creator;

  /// No description provided for @requestDate.
  ///
  /// In en, this message translates to:
  /// **'Request date'**
  String get requestDate;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get registered;

  /// No description provided for @joined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get joined;

  /// No description provided for @created.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @communityLabel.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get communityLabel;

  /// No description provided for @finder.
  ///
  /// In en, this message translates to:
  /// **'Finder'**
  String get finder;

  /// No description provided for @finderPhone.
  ///
  /// In en, this message translates to:
  /// **'Finder phone'**
  String get finderPhone;

  /// No description provided for @reportedBy.
  ///
  /// In en, this message translates to:
  /// **'Reported by'**
  String get reportedBy;

  /// No description provided for @reporterPhone.
  ///
  /// In en, this message translates to:
  /// **'Reporter phone'**
  String get reporterPhone;

  /// No description provided for @receivedBy.
  ///
  /// In en, this message translates to:
  /// **'Received by'**
  String get receivedBy;

  /// No description provided for @recoveredBy.
  ///
  /// In en, this message translates to:
  /// **'Recovered by'**
  String get recoveredBy;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @member.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get member;

  /// No description provided for @phoneOrEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone or email'**
  String get phoneOrEmailLabel;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewDetails;

  /// No description provided for @findy.
  ///
  /// In en, this message translates to:
  /// **'Findy'**
  String get findy;

  /// No description provided for @removeMemberConfirmation.
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed from this community.'**
  String removeMemberConfirmation(String name);

  /// No description provided for @approveRequestConfirmation.
  ///
  /// In en, this message translates to:
  /// **'{name} will become a member of the community.'**
  String approveRequestConfirmation(String name);

  /// No description provided for @rejectRequestConfirmation.
  ///
  /// In en, this message translates to:
  /// **'{name} will not be able to join with this request.'**
  String rejectRequestConfirmation(String name);

  /// No description provided for @deleteCommunityConfirmation.
  ///
  /// In en, this message translates to:
  /// **'This will delete \"{name}\" and remove all of its members and reports. This cannot be undone.'**
  String deleteCommunityConfirmation(String name);

  /// No description provided for @theMember.
  ///
  /// In en, this message translates to:
  /// **'The member'**
  String get theMember;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @returned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get returned;

  /// No description provided for @itemAtLocation.
  ///
  /// In en, this message translates to:
  /// **'{status} at {location}'**
  String itemAtLocation(String status, String location);

  /// No description provided for @activityAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Announcement: {message}'**
  String activityAnnouncement(String message);

  /// No description provided for @activityHandoverRecorded.
  ///
  /// In en, this message translates to:
  /// **'{itemName} handover recorded'**
  String activityHandoverRecorded(String itemName);

  /// No description provided for @activityMemberJoined.
  ///
  /// In en, this message translates to:
  /// **'{name} joined the community'**
  String activityMemberJoined(String name);

  /// No description provided for @activityCommunityApproved.
  ///
  /// In en, this message translates to:
  /// **'Community approved by Findy Admin'**
  String get activityCommunityApproved;

  /// No description provided for @activityCommunityInformationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Community information updated'**
  String get activityCommunityInformationUpdated;

  /// No description provided for @activityApprovalRequired.
  ///
  /// In en, this message translates to:
  /// **'Joining now requires approval'**
  String get activityApprovalRequired;

  /// No description provided for @activityCommunityNowPublic.
  ///
  /// In en, this message translates to:
  /// **'Community is now public'**
  String get activityCommunityNowPublic;

  /// No description provided for @activityReportPinned.
  ///
  /// In en, this message translates to:
  /// **'{itemName} pinned'**
  String activityReportPinned(String itemName);

  /// No description provided for @activityReportUnpinned.
  ///
  /// In en, this message translates to:
  /// **'{itemName} unpinned'**
  String activityReportUnpinned(String itemName);

  /// No description provided for @activityItemRecovered.
  ///
  /// In en, this message translates to:
  /// **'{itemName} recovered by {name}'**
  String activityItemRecovered(String itemName, String name);

  /// No description provided for @activityItemHandedOver.
  ///
  /// In en, this message translates to:
  /// **'{itemName} handed over to {name}'**
  String activityItemHandedOver(String itemName, String name);

  /// No description provided for @activityReturnReportRejected.
  ///
  /// In en, this message translates to:
  /// **'Return report rejected for {itemName}'**
  String activityReturnReportRejected(String itemName);

  /// No description provided for @activityReportRemoved.
  ///
  /// In en, this message translates to:
  /// **'Report removed: {itemName}'**
  String activityReportRemoved(String itemName);

  /// No description provided for @activityMemberRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} was removed from the community'**
  String activityMemberRemoved(String name);

  /// No description provided for @activityJoinRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Join request from {name} rejected'**
  String activityJoinRequestRejected(String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
