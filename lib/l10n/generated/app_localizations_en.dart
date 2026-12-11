// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Findy';

  @override
  String get language => 'Language';

  @override
  String get languageSaveError =>
      'Your language preference could not be saved. Please try again.';

  @override
  String get themeSaveError =>
      'Your theme preference could not be saved. Please try again.';

  @override
  String get languageAndTheme => 'Language and theme';

  @override
  String get english => 'English';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'العربية';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get enterYourName => 'Enter your name';

  @override
  String get pleaseEnterYourName => 'Please enter your name';

  @override
  String get saveName => 'Save name';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get theme => 'Theme';

  @override
  String get dark => 'Dark';

  @override
  String get light => 'Light';

  @override
  String get login => 'Login';

  @override
  String get signUp => 'Sign Up';

  @override
  String get createAccount => 'Create account';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'you@university.edu';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get forgotPasswordDescription =>
      'Enter the email address associated with your account to reset your password.';

  @override
  String get continueAsEnterprise => 'Continue as an enterprise';

  @override
  String get registerEnterprise => 'Register an enterprise';

  @override
  String get enterpriseLogin => 'Enterprise login';

  @override
  String get enterpriseEmail => 'Enterprise email';

  @override
  String get enterpriseRegistration => 'Enterprise registration';

  @override
  String get enterpriseName => 'Enterprise / organisation name';

  @override
  String get contactPersonName => 'Contact person\'s full name';

  @override
  String get contactName => 'Contact name';

  @override
  String get organisationName => 'Organisation name';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get newPassword => 'New Password';

  @override
  String get createNewPassword => 'Create New Password';

  @override
  String get chooseNewPassword => 'Choose a new password and confirm it below.';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get passwordResetSuccess => 'Password reset successfully.';

  @override
  String get continueAction => 'Continue';

  @override
  String get acceptPrivacyNotice =>
      'I accept the privacy notice and consent to use this app.';

  @override
  String get acceptEnterpriseConsent =>
      'I consent to submitting this enterprise registration.';

  @override
  String get pleaseAcceptPrivacy =>
      'Please accept the privacy and consent notice';

  @override
  String get pleaseAcceptConsent => 'Please accept the consent notice';

  @override
  String get register => 'Register';

  @override
  String get lostAndFound => 'Lost & Found';

  @override
  String requiredField(String fieldName) {
    return '$fieldName is required';
  }

  @override
  String get emailRequired => 'Email is required';

  @override
  String get validEmailRequired => 'Enter a valid email';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get phoneRequired => 'Phone number is required';

  @override
  String get validPhoneRequired => 'Enter a valid phone number';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get pleaseConfirmPassword => 'Confirm password is required';

  @override
  String get whatWouldYouLikeToPost => 'What would you like to post?';

  @override
  String get iLostSomething => 'I lost something';

  @override
  String get iFoundSomething => 'I found something';

  @override
  String get home => 'Home';

  @override
  String get browse => 'Browse';

  @override
  String get browseIn => 'Browse in';

  @override
  String get create => 'Create';

  @override
  String get search => 'Search';

  @override
  String get admin => 'Admin';

  @override
  String get community => 'Community';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get yourCommunities => 'Your communities';

  @override
  String get discoverCommunities => 'Discover communities';

  @override
  String get searchCommunities => 'Search communities';

  @override
  String get goodMorning => 'Good morning,';

  @override
  String get goodAfternoon => 'Good afternoon,';

  @override
  String get goodEvening => 'Good evening,';

  @override
  String newPostsToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new posts today',
      one: '1 new post today',
      zero: 'No new posts today',
    );
    return '$_temp0';
  }

  @override
  String get liveNow => 'Live now';

  @override
  String get enterprise => 'Enterprise';

  @override
  String get transport => 'Transport';

  @override
  String get campus => 'Campus';

  @override
  String get sportsCenter => 'Sports Center';

  @override
  String get scientificInstitution => 'Scientific institution';

  @override
  String get open => 'Open';

  @override
  String get join => 'Join';

  @override
  String get lostItems => 'Lost items';

  @override
  String get foundItems => 'Found items';

  @override
  String get noLostItemsFound => 'No lost items found';

  @override
  String get noFoundItemsFound => 'No found items found';

  @override
  String get all => 'All';

  @override
  String get lost => 'Lost';

  @override
  String get found => 'Found';

  @override
  String get item => 'Item';

  @override
  String statusItem(String status) {
    return '$status item';
  }

  @override
  String get itemName => 'Item name';

  @override
  String get whereDidYouLoseIt => 'Where did you lose it?';

  @override
  String get whereDidYouFindIt => 'Where did you find it?';

  @override
  String get communityName => 'Community name';

  @override
  String get category => 'Category';

  @override
  String get phones => 'Phones';

  @override
  String get accessories => 'Accessories';

  @override
  String get keys => 'Keys';

  @override
  String get tech => 'Tech';

  @override
  String get wallets => 'Wallets';

  @override
  String get walletsAndCards => 'Wallets and cards';

  @override
  String get bags => 'Bags';

  @override
  String get documents => 'Documents';

  @override
  String get clothing => 'Clothing';

  @override
  String get other => 'Other';

  @override
  String get description => 'Description';

  @override
  String get location => 'Location';

  @override
  String get dateLost => 'Date lost';

  @override
  String get dateFound => 'Date found';

  @override
  String get selectDate => 'Select date';

  @override
  String get ownerContactInformation => 'Owner\'s contact information';

  @override
  String get yourContactInfo => 'Your contact info';

  @override
  String get name => 'Name';

  @override
  String get phoneOrEmail => 'Phone number or email';

  @override
  String get phoneOrEmailShort => 'Phone or email';

  @override
  String get postLostItem => 'Post a lost item';

  @override
  String get postFoundItem => 'Post a found item';

  @override
  String get postLostItemAction => 'Post lost item';

  @override
  String get postFoundItemAction => 'Post found item';

  @override
  String get pleaseSelectCategory => 'Please select a category';

  @override
  String get pleaseSelectDateLost => 'Please select the date lost';

  @override
  String get pleaseSelectDateFound => 'Please select the date found';

  @override
  String get lostItemSubmitted =>
      'Lost item submitted successfully in demo mode';

  @override
  String get foundItemSubmitted => 'Found item submitted';

  @override
  String get foundItemSubmittedMessage =>
      'Your found-item report was submitted successfully in demo mode.';

  @override
  String get ok => 'OK';

  @override
  String get addPhoto => 'Add a photo';

  @override
  String get blackSamsungPhone => 'Black Samsung phone';

  @override
  String get universityLibrary => 'University Library';

  @override
  String get exampleEnsiaCampus => 'e.g. Ensia Campus';

  @override
  String get blackPhoneBlueCase => 'Black phone with a blue case';

  @override
  String get carKeysRedTag => 'e.g. Car keys with red tag';

  @override
  String get communityLocationHint => 'Location in this community';

  @override
  String get dateFormatHint => 'DD / MM / YYYY';

  @override
  String get itemDescriptionHint =>
      'Colour, brand, anything that helps identify the item.';

  @override
  String get yourName => 'Your name';

  @override
  String get ownerContactHint => 'How the owner can reach you';

  @override
  String get createYourCommunity => 'Create your community';

  @override
  String get centralMetroStation => 'Central Metro Station';

  @override
  String get briefCommunityDescription => 'Briefly describe the community';

  @override
  String get addressOrArea => 'Address or area covered';

  @override
  String get communityDescription => 'Community description';

  @override
  String get requestSubmitted => 'Request submitted';

  @override
  String inCommunity(String communityName) {
    return 'in $communityName';
  }

  @override
  String get communityRequestSubmittedMessage =>
      'Your request has been submitted. This demo will continue to the Community Dashboard in 10 seconds. This does not mean an administrator has approved or activated your community; manual verification is still required.';

  @override
  String get searchLostItems => 'Search lost items';

  @override
  String get searchFoundItems => 'Search found items';

  @override
  String get searchItems => 'Search items';

  @override
  String get postedItems => 'Posted items';

  @override
  String get yourPostedItems => 'Your posted items';

  @override
  String get yourLostItems => 'Your lost items';

  @override
  String get backToProfile => 'Back to profile';

  @override
  String get postedYesterday => 'Posted yesterday';

  @override
  String postedDaysAgo(int count) {
    return 'Posted $count days ago';
  }

  @override
  String postedHoursAgo(int count) {
    return 'Posted ${count}h ago';
  }

  @override
  String postedMinutesAgo(int count) {
    return 'Posted ${count}m ago';
  }

  @override
  String get postedJustNow => 'Posted just now';

  @override
  String get now => 'now';

  @override
  String minutesAgoShort(int count) {
    return '${count}m';
  }

  @override
  String hoursAgoShort(int count) {
    return '${count}h';
  }

  @override
  String daysAgoShort(int count) {
    return '${count}d';
  }

  @override
  String get noPhoneAvailable => 'No phone number is available for this item.';

  @override
  String get couldNotOpenMessaging => 'Could not open messaging for this item.';

  @override
  String get couldNotStartCall => 'Could not start a call for this item.';

  @override
  String get messageTheFinder => 'Message the finder';

  @override
  String get messageTheReporter => 'Message the reporter';

  @override
  String get callTheFinder => 'Call the finder';

  @override
  String get callTheReporter => 'Call the reporter';

  @override
  String get finderName => 'Finder name';

  @override
  String get reporterName => 'Reporter name';

  @override
  String get noAdditionalDetails => 'No additional details were provided.';

  @override
  String get settingsTooltip => 'Settings';

  @override
  String get changePhotoTooltip => 'Change photo';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get delete => 'Delete';

  @override
  String get remove => 'Remove';

  @override
  String get approve => 'Approve';

  @override
  String get reject => 'Reject';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get viewCommunityPage => 'View Community Page';

  @override
  String get signOut => 'Sign out';

  @override
  String get logOut => 'Log out';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get reportLostItem => 'Report a lost item';

  @override
  String get postFoundThing => 'Post a found item';

  @override
  String get accessDenied => 'Access denied';

  @override
  String get noPermission => 'You do not have permission to view this page.';

  @override
  String get searchPageDescription =>
      'Browse and search lost and found items by keyword, category or place.';

  @override
  String get createPageDescription =>
      'Report a lost item or post something you found.';

  @override
  String get profilePageDescription =>
      'Your account, your posts and your settings.';

  @override
  String get adminDashboard => 'Admin Dashboard';

  @override
  String get communityAdmin => 'Community Admin';

  @override
  String get adminDashboardDescription =>
      'Manage users, communities and reported content across the whole platform.';

  @override
  String get communityAdminDescription =>
      'Moderate items and members of your community.';

  @override
  String get devMockRole => 'DEV · mock role';

  @override
  String get deleteCategoryQuestion => 'Delete category?';

  @override
  String categoryRemovedMessage(String name) {
    return '\"$name\" will be removed from the list.';
  }

  @override
  String get categories => 'Categories';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
    );
    return '$_temp0';
  }

  @override
  String get categoryName => 'Category name';

  @override
  String get addCategory => 'Add category';

  @override
  String get editCategory => 'Edit category';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get categoryAlreadyExists => 'This category already exists';

  @override
  String get noCategoriesYet => 'No categories yet. Add one to get started.';

  @override
  String get retry => 'Retry';

  @override
  String get categoriesLoadError =>
      'Could not load categories. Check your connection or permissions and try again.';

  @override
  String get categoriesPermissionDenied =>
      'Your current session is not permitted to manage categories. Management requires an authenticated user with admin access.';

  @override
  String get categoriesActionError =>
      'Could not complete the category change. Check your permissions and try again.';

  @override
  String get categoryCreatedSuccessfully => 'Category added.';

  @override
  String get categoryUpdatedSuccessfully => 'Category updated.';

  @override
  String get categoryDeletedSuccessfully => 'Category deleted.';

  @override
  String get categoryStatusUpdatedSuccessfully => 'Category status updated.';

  @override
  String get categoryActive => 'Active';

  @override
  String get categoryInactive => 'Inactive';

  @override
  String get pending => 'Pending';

  @override
  String get accepted => 'Accepted';

  @override
  String get rejected => 'Rejected';

  @override
  String get changeCommunityStatusQuestion => 'Change community status?';

  @override
  String communityStatusChangeMessage(String communityName, String status) {
    return '\"$communityName\" will be changed to $status.';
  }

  @override
  String get noCommunitiesHere => 'No communities here';

  @override
  String createdByDate(String creator, String date) {
    return 'Created by $creator • $date';
  }

  @override
  String get clickToViewCommunityDetails => 'Click to view community details';

  @override
  String get communityInformation => 'Community information';

  @override
  String get currentStatus => 'Current status';

  @override
  String get communityStatistics => 'Community statistics';

  @override
  String get changeCommunityStatus => 'Change community status';

  @override
  String get communityStatusChangeHelp =>
      'You can change this status at any time, even if the community was previously rejected.';

  @override
  String get communitiesJoined => 'Communities joined';

  @override
  String registeredDate(String date) {
    return 'Registered $date';
  }

  @override
  String communitiesList(String names) {
    return 'Communities: $names';
  }

  @override
  String get communities => 'Communities';

  @override
  String communitiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communities',
      one: '1 community',
    );
    return '$_temp0';
  }

  @override
  String get members => 'Members';

  @override
  String get lostItemsLabel => 'Lost items';

  @override
  String get foundItemsLabel => 'Found items';

  @override
  String membersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get itemsManagement => 'Items Management';

  @override
  String totalItemsCount(int count) {
    return '$count total items';
  }

  @override
  String get searchItemOrPlace => 'Search by item name or place...';

  @override
  String get resetFilters => 'Reset filters';

  @override
  String get noItemsMatchFilters => 'No items match your filters.';

  @override
  String get whoTookThisItem => 'Who took this item?';

  @override
  String get fullName => 'Full name';

  @override
  String get phoneOptional => 'Phone (optional)';

  @override
  String get markAsClaimed => 'Mark as claimed';

  @override
  String get markAsUnclaimedQuestion => 'Mark as unclaimed?';

  @override
  String get noItemsYet => 'No items yet';

  @override
  String get seeAll => 'See all';

  @override
  String get yourProfile => 'Your profile';

  @override
  String get itemDetails => 'Item details';

  @override
  String get lostItemDetails => 'Lost item details';

  @override
  String get date => 'Date';

  @override
  String get role => 'Role';

  @override
  String get user => 'User';

  @override
  String get administrator => 'Administrator';

  @override
  String get status => 'Status';

  @override
  String get active => 'Active';

  @override
  String get adminAccount => 'Admin account';

  @override
  String get goodMorningGreeting => 'Good morning,';

  @override
  String get goodAfternoonGreeting => 'Good afternoon,';

  @override
  String get goodEveningGreeting => 'Good evening,';

  @override
  String get communityItemListTitle => 'Lost & Found Items';

  @override
  String get browseSubtitle => 'Browse';

  @override
  String get reportDetails => 'Report details';

  @override
  String dateLabel(String date) {
    return 'Date: $date';
  }

  @override
  String get whoRecoveredThisItem => 'Who recovered this item?';

  @override
  String get receiverFullName => 'Receiver full name';

  @override
  String get recordHandover => 'Record handover';

  @override
  String get markAsResolved => 'Mark as resolved';

  @override
  String get rejectReturnReportQuestion => 'Reject return report?';

  @override
  String get removeThisReportQuestion => 'Remove this report?';

  @override
  String get addPhotoAction => 'Add photo';

  @override
  String get verify => 'Verify';

  @override
  String get unpin => 'Unpin';

  @override
  String get pinToTop => 'Pin to top';

  @override
  String get removeReport => 'Remove report';

  @override
  String get removeMemberQuestion => 'Remove member?';

  @override
  String get approveRequestQuestion => 'Approve request?';

  @override
  String get rejectRequestQuestion => 'Reject request?';

  @override
  String get searchMembers => 'Search members';

  @override
  String communityMembersCount(int count) {
    return '$count in the community';
  }

  @override
  String get communityInformationSaved => 'Community information saved';

  @override
  String get deleteCommunityQuestion => 'Delete community?';

  @override
  String get communitySettings => 'Community settings';

  @override
  String get manage => 'Manage';

  @override
  String get address => 'Address';

  @override
  String get communityGuidelines => 'Community guidelines';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get requireApprovalToJoin => 'Require approval to join';

  @override
  String get restoreMockCommunity => 'Restore mock community';

  @override
  String get couldNotOpenPhotoPicker => 'Could not open the photo picker';

  @override
  String get pendingReview => 'Pending review';

  @override
  String get newAnnouncement => 'New announcement';

  @override
  String get messageToCommunity => 'Message to your community';

  @override
  String get editCommunity => 'Edit community';

  @override
  String get communityStatusOpen => 'Open';

  @override
  String get communityStatusPending => 'Pending review';

  @override
  String get postAnnouncement => 'Post announcement';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String membersInCommunity(int count) {
    return '$count in the community';
  }

  @override
  String get findyAdmin => 'Findy Admin';

  @override
  String get findyCommunity => 'Findy Community';

  @override
  String get manageFindyPlatform => 'Manage the Findy platform';

  @override
  String get welcomeToFindy => 'Welcome to Findy';

  @override
  String get findyTagline => 'Helping people find what matters.';

  @override
  String get mainApp => 'Main App';

  @override
  String get foundItemsTitle => 'Found Items';

  @override
  String get items => 'Items';

  @override
  String get groups => 'Groups';

  @override
  String get people => 'People';

  @override
  String get totalMembers => 'Total members';

  @override
  String get totalCommunities => 'Total communities';

  @override
  String get totalLostItems => 'Total lost items';

  @override
  String get totalFoundItems => 'Total found items';

  @override
  String get pendingRequests => 'Pending requests';

  @override
  String get recentlyFoundItems => 'Recently found items';

  @override
  String get viewAll => 'View all';

  @override
  String get pendingCommunityRequests => 'Pending community requests';

  @override
  String get review => 'Review';

  @override
  String get noPendingRequests => 'No pending requests';

  @override
  String get placeholderAdminProfile =>
      'Placeholder profile. Account settings will be added later.';

  @override
  String get type => 'Type';

  @override
  String get claimStatus => 'Claim status';

  @override
  String get allCategories => 'All categories';

  @override
  String get allLocations => 'All locations';

  @override
  String resultsFound(int count) {
    return '$count results found';
  }

  @override
  String get selectClaimDate => 'Select claim date';

  @override
  String get claimDate => 'Claim date';

  @override
  String recordRecoveredPerson(String itemName) {
    return 'Record the person who recovered \"$itemName\".';
  }

  @override
  String claimedBy(String name) {
    return 'Claimed by $name';
  }

  @override
  String get claimedByLabel => 'Claimed by';

  @override
  String get claimedOn => 'Claimed on';

  @override
  String get markAsUnclaimed => 'Mark as unclaimed';

  @override
  String removeRecordedClaimerMessage(String name) {
    return 'The recorded claimer ($name) will be removed and the item will be shown as waiting for its owner again.';
  }

  @override
  String get communityDeleted => 'Community deleted';

  @override
  String get communityNoLongerExists => 'This community no longer exists.';

  @override
  String get thisFieldIsRequired => 'This field is required';

  @override
  String get recentLostAndFound => 'Recent lost & found';

  @override
  String get recentActivity => 'Recent activity';

  @override
  String get yourCommunity => 'Your community';

  @override
  String get lostReports => 'Lost reports';

  @override
  String get foundReports => 'Found reports';

  @override
  String get noMembersFound => 'No members found';

  @override
  String joinedDate(String date) {
    return 'Joined $date';
  }

  @override
  String get removeMemberAction => 'Remove member';

  @override
  String get publicCommunityApprovalHint =>
      'This community is public, so people join instantly. Turn on \"Require approval\" in Settings to review new requests.';

  @override
  String requestedDate(String date) {
    return 'Requested $date';
  }

  @override
  String memberCountTab(int count) {
    return 'Members ($count)';
  }

  @override
  String requestCountTab(int count) {
    return 'Requests ($count)';
  }

  @override
  String get communityPhoto => 'Community photo';

  @override
  String get nameIsRequired => 'Name is required';

  @override
  String get descriptionIsRequired => 'Description is required';

  @override
  String get communityGuidelinesHelper =>
      'What members can post and how they should behave.';

  @override
  String get membership => 'Membership';

  @override
  String get privateApprovalDescription =>
      'Private: you approve or reject each request.';

  @override
  String get publicJoinDescription => 'Public: anyone can join instantly.';

  @override
  String get communityStatus => 'Community status';

  @override
  String get approvedByFindyAdmin =>
      'Approved by Findy Admin. Visible to users and open to join.';

  @override
  String get dangerZone => 'Danger zone';

  @override
  String get deletingCommunityDescription =>
      'Deleting the community removes its members and reports.';

  @override
  String get noItemsMatch => 'No items match';

  @override
  String reportedByWithName(String name) {
    return 'Reported by: $name';
  }

  @override
  String reporterPhoneLabel(String phone) {
    return 'Reporter phone: $phone';
  }

  @override
  String reportedOn(String date) {
    return 'Reported on: $date';
  }

  @override
  String get handoverInformationRecorded => 'Handover information recorded';

  @override
  String recordWhoReceived(String itemName) {
    return 'Record who received \"$itemName\".';
  }

  @override
  String get reportDate => 'Report date';

  @override
  String get returnReportedByMember => 'Return reported by a member';

  @override
  String get recoveryInformation => 'Recovery information';

  @override
  String get recoveryDate => 'Recovery date';

  @override
  String get handoverInformation => 'Handover information';

  @override
  String get receiverPhone => 'Receiver phone';

  @override
  String get handoverDate => 'Handover date';

  @override
  String get updateHandoverInformation => 'Update handover information';

  @override
  String get recordWhoTookThisItem => 'Record who took this item';

  @override
  String rejectReturnDescription(String member) {
    return 'The item will go back to Open. $member will not be recorded as having received it.';
  }

  @override
  String removeReportDescription(String itemName) {
    return '\"$itemName\" will be removed from the community. Use this for spam or inappropriate reports.';
  }

  @override
  String get returningItemRecipient => 'Who recovered this item?';

  @override
  String recordRecoveredItemPerson(String itemName) {
    return 'Record who recovered \"$itemName\".';
  }

  @override
  String get returnReceiverFullName => 'Receiver full name';

  @override
  String get lostAndFoundItems => 'Lost & Found Items';

  @override
  String get browseItemsSubtitle => 'Browse';

  @override
  String get phoneIsRequired => 'Phone is required';

  @override
  String get photoPickerError => 'Could not open the photo picker';

  @override
  String get announce => 'Announce';

  @override
  String get youHaveNoItems => 'You have no items yet.';

  @override
  String get changeStatus => 'Change status';

  @override
  String get statusApproved => 'Approved';

  @override
  String get statusOpen => 'Open';

  @override
  String get statusResolved => 'Resolved';

  @override
  String get statusClaimed => 'Claimed';

  @override
  String get statusUnclaimed => 'Unclaimed';

  @override
  String get phone => 'Phone';

  @override
  String get creator => 'Creator';

  @override
  String get requestDate => 'Request date';

  @override
  String get registered => 'Registered';

  @override
  String get joined => 'Joined';

  @override
  String get created => 'Created';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get categoryLabel => 'Category';

  @override
  String get communityLabel => 'Community';

  @override
  String get finder => 'Finder';

  @override
  String get finderPhone => 'Finder phone';

  @override
  String get reportedBy => 'Reported by';

  @override
  String get reporterPhone => 'Reporter phone';

  @override
  String get receivedBy => 'Received by';

  @override
  String get recoveredBy => 'Recovered by';

  @override
  String get note => 'Note';

  @override
  String get member => 'Member';

  @override
  String get phoneOrEmailLabel => 'Phone or email';

  @override
  String get viewDetails => 'View details';

  @override
  String get findy => 'Findy';

  @override
  String removeMemberConfirmation(String name) {
    return '$name will be removed from this community.';
  }

  @override
  String approveRequestConfirmation(String name) {
    return '$name will become a member of the community.';
  }

  @override
  String rejectRequestConfirmation(String name) {
    return '$name will not be able to join with this request.';
  }

  @override
  String deleteCommunityConfirmation(String name) {
    return 'This will delete \"$name\" and remove all of its members and reports. This cannot be undone.';
  }

  @override
  String get theMember => 'The member';

  @override
  String get confirm => 'Confirm';

  @override
  String get returned => 'Returned';

  @override
  String itemAtLocation(String status, String location) {
    return '$status at $location';
  }

  @override
  String activityAnnouncement(String message) {
    return 'Announcement: $message';
  }

  @override
  String activityHandoverRecorded(String itemName) {
    return '$itemName handover recorded';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name joined the community';
  }

  @override
  String get activityCommunityApproved => 'Community approved by Findy Admin';

  @override
  String get activityCommunityInformationUpdated =>
      'Community information updated';

  @override
  String get activityApprovalRequired => 'Joining now requires approval';

  @override
  String get activityCommunityNowPublic => 'Community is now public';

  @override
  String activityReportPinned(String itemName) {
    return '$itemName pinned';
  }

  @override
  String activityReportUnpinned(String itemName) {
    return '$itemName unpinned';
  }

  @override
  String activityItemRecovered(String itemName, String name) {
    return '$itemName recovered by $name';
  }

  @override
  String activityItemHandedOver(String itemName, String name) {
    return '$itemName handed over to $name';
  }

  @override
  String activityReturnReportRejected(String itemName) {
    return 'Return report rejected for $itemName';
  }

  @override
  String activityReportRemoved(String itemName) {
    return 'Report removed: $itemName';
  }

  @override
  String activityMemberRemoved(String name) {
    return '$name was removed from the community';
  }

  @override
  String activityJoinRequestRejected(String name) {
    return 'Join request from $name rejected';
  }
}
