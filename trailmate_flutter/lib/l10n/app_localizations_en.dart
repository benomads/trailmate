// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navDiscover => 'Explore';

  @override
  String get navFriends => 'Friends';

  @override
  String get navAiGuide => 'AI Guide';

  @override
  String get navShop => 'Shop';

  @override
  String get navProfile => 'Profile';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Your AI hiking companion';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginButton => 'Sign In';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginNoAccount => 'Don\'t have an account? ';

  @override
  String get loginSignUp => 'Sign Up';

  @override
  String get loginRememberMe => 'Remember me';

  @override
  String get loginOrContinueWith => 'Or continue with';

  @override
  String get loginResetPasswordTitle => 'Reset Password';

  @override
  String get loginResetEmailHint => 'Enter your email';

  @override
  String get loginResetSent => 'Password reset link sent to your email';

  @override
  String get loginErrorPrefix => 'Login error: ';

  @override
  String get loginGoogleError => 'Google sign-in error: ';

  @override
  String get loginFacebookError => 'Facebook sign-in error: ';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get registerSubtitle => 'Start your hiking adventure';

  @override
  String get registerName => 'Full Name';

  @override
  String get registerEmail => 'Email';

  @override
  String get registerPassword => 'Password';

  @override
  String get registerConfirmPassword => 'Confirm Password';

  @override
  String get registerButton => 'Create Account';

  @override
  String get registerAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get registerSignIn => 'Sign in';

  @override
  String get registerOrSignUpWith => 'Or sign up with';

  @override
  String get registerAgreePrefix => 'I agree to the ';

  @override
  String get registerSuccessMessage =>
      'Registration successful! You can now login.';

  @override
  String get registerErrorPrefix => 'Registration failed: ';

  @override
  String get registerGoogleSuccess => 'Account created with Google!';

  @override
  String get registerFacebookSuccess => 'Account created with Facebook!';

  @override
  String get registerGoogleError => 'Google sign-up error: ';

  @override
  String get registerFacebookError => 'Facebook sign-up error: ';

  @override
  String get registerAgreeTermsRequired =>
      'Please agree to the Terms of Service and Privacy Policy';

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationEmailRequired => 'Please enter your email';

  @override
  String get validationEmailInvalid => 'Please enter a valid email address';

  @override
  String get validationPasswordRequired => 'Please enter your password';

  @override
  String get validationPasswordMin => 'Password must be at least 8 characters';

  @override
  String get validationPasswordMatch => 'Passwords do not match';

  @override
  String get validationNameRequired => 'Please enter your name';

  @override
  String get validationConfirmPasswordRequired =>
      'Please confirm your password';

  @override
  String get agreePrefix => 'By continuing, you agree to our';

  @override
  String get agreeAnd => 'and';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get retry => 'Retry';

  @override
  String get close => 'Close';

  @override
  String get send => 'Send';

  @override
  String get edit => 'Edit';

  @override
  String get search => 'Search';

  @override
  String get filter => 'Filter';

  @override
  String get share => 'Share';

  @override
  String get all => 'All';

  @override
  String get error => 'Error';

  @override
  String get loading => 'Loading...';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get langKazakh => 'Қазақша';

  @override
  String get langRussian => 'Русский';

  @override
  String get langEnglish => 'English';

  @override
  String get errorLoadingPrefix => 'Loading error: ';

  @override
  String get errorPrefix => 'Error: ';

  @override
  String get discoverHeading => 'Find Routes';

  @override
  String get discoverFilterDifficulty => 'Filter by Difficulty';

  @override
  String get discoverAllRoutes => 'All Routes';

  @override
  String get discoverEasy => 'Easy';

  @override
  String get discoverModerate => 'Moderate';

  @override
  String get discoverHard => 'Hard';

  @override
  String get discoverAiReco => 'AI Recommendations';

  @override
  String get discoverAiRecoSubtitle =>
      'Perfect trails based on your preferences!';

  @override
  String get discoverNoTrails => 'No trails found';

  @override
  String get discoverViewTrail => 'View Trail';

  @override
  String get discoverFindFriends => 'Find Friends';

  @override
  String get discoverTouristsSuffix => 'tourists';

  @override
  String discoverFilterLabel(String difficulty) {
    return 'Filter: $difficulty';
  }

  @override
  String get discoverGoToFriendsTab =>
      'Go to the Friends tab to find hiking partners';

  @override
  String get partnersHeading => 'Verified Travelers';

  @override
  String get partnersAiMatch => 'AI Partner Matching';

  @override
  String get partnersAiMatchSubtitle =>
      'Find verified hiking companions based on your style and interests!';

  @override
  String get partnersFindNew => 'Find New Friends';

  @override
  String get partnersFilterExp => 'Filter by Experience';

  @override
  String get partnersAll => 'All';

  @override
  String get partnersBeginner => 'Beginner';

  @override
  String get partnersIntermediate => 'Intermediate';

  @override
  String get partnersAdvanced => 'Advanced';

  @override
  String get partnersNoFound => 'No partners found';

  @override
  String get partnersUpcomingHikes => 'Upcoming Hikes';

  @override
  String get partnersChat => 'Chat';

  @override
  String get partnersConnect => 'Connect';

  @override
  String get partnersMsgSent => 'Message sent!';

  @override
  String get partnersConnectMessage =>
      'Hi! I\'d like to connect for hiking together!';

  @override
  String get partnersJoin => 'Join';

  @override
  String get partnersJoinSuccess => 'You successfully joined the hike!';

  @override
  String partnersOrganizer(String name) {
    return 'Organizer: $name';
  }

  @override
  String partnersSpotsLeft(int n) {
    return '$n spots left';
  }

  @override
  String partnersLastActive(String time) {
    return 'Active $time';
  }

  @override
  String get partnersLoginRequired => 'Please sign in to your account';

  @override
  String get partnersSearchTitle => 'Search Partners';

  @override
  String get partnersLocationLabel => 'Location';

  @override
  String get partnersLocationHint => 'e.g. Almaty';

  @override
  String get partnersSearchButton => 'Search';

  @override
  String partnersHikesCount(int n) {
    return '$n hikes';
  }

  @override
  String partnersLevel(int n) {
    return 'Lvl. $n';
  }

  @override
  String get partnersInterests => 'Interests';

  @override
  String get aiChat => 'Chat';

  @override
  String get aiRoutes => 'Routes';

  @override
  String get aiNature => 'Nature';

  @override
  String get aiSafety => 'Safety';

  @override
  String get aiEco => 'Eco Guide';

  @override
  String get aiThinking => 'AI is thinking...';

  @override
  String get aiErrorConnection =>
      'AI connection error. Check your connection and try again.';

  @override
  String get aiInputHint => 'Ask a question...';

  @override
  String get aiInputHintWithMedia => 'Describe or send...';

  @override
  String get aiWelcomeMessage =>
      'Hello! I\'m your AI hiking assistant. Ask me about trails, safety, nature, or gear! You can send a photo and I\'ll identify plants, animals, and give advice.';

  @override
  String get aiQuickTip1 => 'Recommend a trail for a beginner';

  @override
  String get aiQuickTip2 => 'What to take on a hike?';

  @override
  String get aiQuickTip3 => 'Safety tips';

  @override
  String get aiQuickTip4 => 'How to identify a plant?';

  @override
  String get aiRoutesTip1 => 'Weekend trail for a beginner';

  @override
  String get aiRoutesTip2 => 'Best trails for photography';

  @override
  String get aiRoutesTip3 => 'Trail with 500m elevation gain';

  @override
  String get aiRoutesTip4 => 'Safe winter trail';

  @override
  String get aiRoutesTitle => 'Ask AI about routes';

  @override
  String get aiRoutesSubtitle =>
      'Recommendations based on weather, difficulty and your level';

  @override
  String get aiNatureTitle => 'Nature Expert';

  @override
  String get aiNatureSubtitle =>
      'Describe a plant, animal or mushroom — AI will help identify it';

  @override
  String get aiNatureWarning => 'Never eat unidentified plants or mushrooms';

  @override
  String get aiNatureTip1 => 'Tall tree with white bark';

  @override
  String get aiNatureTip2 => 'Red berries in the forest — edible?';

  @override
  String get aiNatureTip3 => 'What mushrooms grow in autumn?';

  @override
  String get aiSafetyTitle => 'Safety Coach';

  @override
  String get aiSafetyEmergencyPlan => 'Emergency Action Plan';

  @override
  String get aiSafetyEmergencySubtitle => 'Auto-generated protocol';

  @override
  String get aiSafetyGearList => 'Gear Checklist';

  @override
  String get aiSafetyGearSubtitle => 'Personalized for your trail';

  @override
  String get aiSafetyTip1 => 'What to do if I get lost?';

  @override
  String get aiSafetyTip2 => '3-day gear list';

  @override
  String get aiSafetyTip3 => 'First aid for snake bite';

  @override
  String aiSafetyMoreDetails(String title) {
    return '$title: tell me more';
  }

  @override
  String get aiEcoTitle => 'Eco Guide';

  @override
  String get aiEcoSubtitle =>
      'Ask about Leave No Trace principles and eco-friendly hiking';

  @override
  String get aiEcoTip1 => 'Leave No Trace principles';

  @override
  String get aiEcoTip2 => 'How to dispose of waste on a hike?';

  @override
  String get aiEcoTip3 => 'Eco-friendly gear';

  @override
  String get aiImageDescribeHint =>
      'What is in this image? Describe in detail.';

  @override
  String get shopCategories => 'Shop by Category';

  @override
  String get shopBackpacks => 'Backpacks';

  @override
  String get shopFootwear => 'Footwear';

  @override
  String get shopClothing => 'Clothing';

  @override
  String get shopCamping => 'Camping';

  @override
  String get shopFeatured => 'Featured Products';

  @override
  String get shopNoProducts => 'No products available';

  @override
  String get shopCart => 'Cart';

  @override
  String get shopCartClear => 'Clear';

  @override
  String get shopCartEmpty => 'Cart is empty';

  @override
  String get shopCartEmptyHint => 'Add items to purchase';

  @override
  String get shopAddToCart => 'Add to Cart';

  @override
  String shopInCart(int n) {
    return 'In Cart ($n)';
  }

  @override
  String get shopTotal => 'Total:';

  @override
  String get shopCheckout => 'Checkout';

  @override
  String get shopOrderPlaced => 'Order placed successfully!';

  @override
  String get shopSellItem => 'Sell Item';

  @override
  String get shopContact => 'Contact';

  @override
  String get shopMsgYour => 'Your message';

  @override
  String shopMsgSent(String name) {
    return 'Message sent to $name';
  }

  @override
  String shopAddedToCart(String name) {
    return '$name added to cart';
  }

  @override
  String shopSharePrefix(String name, String price) {
    return 'Share: $name - \$$price';
  }

  @override
  String get shopCheckoutTitle => 'Checkout';

  @override
  String shopContactTitle(String name) {
    return 'Contact $name';
  }

  @override
  String get profileStats => 'Statistics';

  @override
  String get profileHikes => 'Hikes';

  @override
  String get profileDistance => 'Distance';

  @override
  String get profileElevation => 'Elevation';

  @override
  String get profileDays => 'Days';

  @override
  String get profileActivity => 'Activity';

  @override
  String get profileGoals => 'Goals 2024';

  @override
  String get profileRecentHikes => 'Recent Hikes';

  @override
  String get profileAchievements => 'Achievements';

  @override
  String get profileFavoriteTrail => 'Favorite Trail';

  @override
  String get profileAiInsights => 'AI Insights';

  @override
  String get profilePhotos => 'Photos';

  @override
  String get profileNoPhotos => 'No photos yet';

  @override
  String get profileNoPhotosHint => 'Add photos from camera or gallery';

  @override
  String get profileMyPhotos => 'My Photos';

  @override
  String profileMemberSince(String date) {
    return 'Member since $date';
  }

  @override
  String profileVisited(int n) {
    return 'Visited $n times this year';
  }

  @override
  String get profileVisit => 'Visit';

  @override
  String get profileMaxLevel => 'Maximum level!';

  @override
  String get profileEarned => 'Earned!';

  @override
  String get profileNotEarned => 'Not yet earned';

  @override
  String profileLevel(int level) {
    return 'Level $level';
  }

  @override
  String profileNextLevel(int current, int max, int next) {
    return 'Level $current / $max\nNext: level $next';
  }

  @override
  String get profileAiInsightRefreshHint =>
      'Tap refresh to generate personalized insights';

  @override
  String get profileHikesMonthly => 'Hikes by Month';

  @override
  String get profileDistanceCumulative => 'Cumulative Distance (km)';

  @override
  String profileHikesTooltip(int n) {
    return '$n hikes';
  }

  @override
  String profileDistanceTooltip(String n) {
    return '$n km';
  }

  @override
  String get profileEditButton => 'Edit';

  @override
  String get profileSettingsButton => 'Settings';

  @override
  String profilePhotoError(String error) {
    return 'Error picking image: $error';
  }

  @override
  String get profileHikeDetails => 'Details';

  @override
  String profileHikeDate(String date) {
    return 'Date: $date';
  }

  @override
  String profileHikeDistanceLabel(String distance) {
    return 'Distance: $distance';
  }

  @override
  String profileHikeTimeLabel(String time) {
    return 'Duration: $time';
  }

  @override
  String profileHikeElevationLabel(int elevation) {
    return 'Elevation: ${elevation}m';
  }

  @override
  String profileHikePhotosLabel(int n) {
    return 'Photos: $n';
  }

  @override
  String profileHikePartnersLabel(String partners) {
    return 'Partners: $partners';
  }

  @override
  String profileHikePhotosCount(int n) {
    return '$n photos';
  }

  @override
  String get searchHint => 'Search trails, partners, products...';

  @override
  String get searchEnterTerm => 'Enter a search term';

  @override
  String searchNoResults(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get searchSuggestFor => 'Search for:';

  @override
  String get searchTrails => 'Trails';

  @override
  String get searchPartners => 'Hiking Partners';

  @override
  String get searchProducts => 'Gear & Products';

  @override
  String searchTrailsCount(int n) {
    return 'Trails ($n)';
  }

  @override
  String searchPartnersCount(int n) {
    return 'Partners ($n)';
  }

  @override
  String searchProductsCount(int n) {
    return 'Products ($n)';
  }

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesEmpty => 'No conversations yet';

  @override
  String get messagesEmptyHint => 'Start chatting with hiking partners!';

  @override
  String get chatInputHint => 'Type a message...';

  @override
  String get chatNoMessages => 'No messages yet';

  @override
  String get chatStartConversation => 'Start a conversation!';

  @override
  String chatSendFailed(String error) {
    return 'Failed to send message: $error';
  }

  @override
  String get trailNotFound => 'Trail not found';

  @override
  String get trailWeatherLoading => 'Loading weather...';

  @override
  String get trailMap => 'Map';

  @override
  String get trailOpenMap => 'Open Map';

  @override
  String get trailOffline => 'Offline';

  @override
  String get trailDescription => 'Description';

  @override
  String get trailAiReco => 'AI Recommendation';

  @override
  String get trailStartRoute => 'Start Route';

  @override
  String get trailDistance => 'Distance';

  @override
  String get trailTime => 'Time';

  @override
  String get trailRating => 'Rating';

  @override
  String get trailMapsError => 'Could not open maps application';

  @override
  String trailSharePrefix(String name) {
    return 'Share: $name';
  }

  @override
  String get editProfileTitle => 'Edit Profile';

  @override
  String get editProfilePersonalInfo => 'Personal Information';

  @override
  String get editProfileNameLabel => 'Name *';

  @override
  String get editProfileNameRequired => 'Name is required';

  @override
  String get editProfileExperience => 'Experience Level';

  @override
  String get editProfileLocation => 'Location';

  @override
  String get editProfileBio => 'Bio';

  @override
  String get editProfileSave => 'Save Changes';

  @override
  String get profileUpdated => 'Profile updated successfully!';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsPasswordChanged => 'Password updated successfully';

  @override
  String get settingsEmailChanged => 'Email updated successfully';

  @override
  String get settingsLogout => 'Sign Out';

  @override
  String get settingsPasswordNew => 'New Password';

  @override
  String get settingsPasswordConfirm => 'Confirm Password';

  @override
  String get settingsPasswordMin => 'Password must be at least 6 characters';

  @override
  String get settingsPasswordMismatch => 'Passwords do not match';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsEditProfile => 'Edit Profile';

  @override
  String get settingsChangePassword => 'Change Password';

  @override
  String get settingsChangeEmail => 'Change Email';

  @override
  String get settingsPreferences => 'Preferences';

  @override
  String get settingsPushNotifications => 'Push Notifications';

  @override
  String get settingsPushNotificationsSubtitle =>
      'Receive hiking updates and reminders';

  @override
  String get settingsLocationServices => 'Location Services';

  @override
  String get settingsLocationServicesSubtitle =>
      'Enable GPS for trail navigation';

  @override
  String get settingsDarkMode => 'Dark Mode';

  @override
  String get settingsDarkModeSubtitle => 'Reduce eye strain in low light';

  @override
  String get settingsUnitsLanguage => 'Units & Language';

  @override
  String get settingsDistanceUnit => 'Distance Unit';

  @override
  String get settingsDistanceKm => 'Kilometers';

  @override
  String get settingsDistanceMi => 'Miles';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsPrivacySecurity => 'Privacy & Security';

  @override
  String get settingsProfileVisibility => 'Profile Visibility';

  @override
  String get settingsProfileVisibilitySubtitle =>
      'Control who can see your profile';

  @override
  String get settingsActivityHistory => 'Activity History';

  @override
  String get settingsActivityHistorySubtitle => 'Manage your hiking history';

  @override
  String get settingsDownloadData => 'Download My Data';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsHelpCenter => 'Help Center';

  @override
  String get settingsSendFeedback => 'Send Feedback';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsVersion => 'Version 1.0.0';

  @override
  String get settingsChangePasswordTitle => 'Change Password';

  @override
  String get settingsCurrentPassword => 'Current Password';

  @override
  String get settingsChangeEmailTitle => 'Change Email';

  @override
  String get settingsNewEmail => 'New Email Address';

  @override
  String get settingsConfirmPasswordLabel => 'Confirm Password';

  @override
  String get settingsUpdate => 'Update';

  @override
  String get settingsSelectLanguage => 'Select Language';

  @override
  String get settingsProfileVisibilityTitle => 'Profile Visibility';

  @override
  String get settingsVisibilityEveryone => 'Everyone';

  @override
  String get settingsVisibilityFriends => 'Friends Only';

  @override
  String get settingsVisibilityPrivate => 'Private';

  @override
  String get settingsSignOutTitle => 'Sign Out';

  @override
  String get settingsSignOutConfirm => 'Are you sure you want to sign out?';

  @override
  String get settingsSignOut => 'Sign Out';

  @override
  String get settingsFeedbackTitle => 'Send Feedback';

  @override
  String get settingsFeedbackHint => 'Tell us what you think...';

  @override
  String get settingsFeedbackSendEmail => 'Send via Email';

  @override
  String get settingsFeedbackSubmit => 'Submit';

  @override
  String get settingsFeedbackThankYou => 'Thank you for your feedback!';

  @override
  String get settingsDataDownloadTitle => 'Download Your Data';

  @override
  String get settingsDataDownloadContent =>
      'We will prepare a summary of your data including profile, hiking history, and preferences.';

  @override
  String get settingsDataExportEmail => 'Export & Email';

  @override
  String settingsDataExportError(String error) {
    return 'Error preparing data: $error';
  }

  @override
  String get settingsDataExportNoEmail =>
      'Data export prepared. Could not open email client.';

  @override
  String get activityTitle => 'Activity History';

  @override
  String get activityNoHistory => 'No hiking history yet';

  @override
  String get activityNoHistoryHint =>
      'Start exploring trails to build your history!';

  @override
  String get helpTitle => 'Help Center';

  @override
  String get helpHowCanWeHelp => 'How can we help?';

  @override
  String get helpFindAnswers => 'Find answers to common questions below';

  @override
  String get helpFAQTitle => 'Frequently Asked Questions';

  @override
  String get helpStillNeedHelp => 'Still need help?';

  @override
  String get helpEmailSupport => 'Email Support';

  @override
  String offlineMapSaved(String name) {
    return 'Map \"$name\" saved for offline';
  }

  @override
  String offlineMapSaveError(String error) {
    return 'Save error: $error';
  }

  @override
  String get offlineMapSavedRoutes => 'Saved Routes';

  @override
  String get offlineMapSavedTooltip => 'Saved';

  @override
  String get offlineMapSaveTooltip => 'Save for offline';

  @override
  String get addProductTitle => 'Add Product';

  @override
  String get addProductSuccess => 'Product added successfully!';

  @override
  String get addProductInfo => 'Product Information';

  @override
  String get addProductName => 'Product Name *';

  @override
  String get addProductBrand => 'Brand *';

  @override
  String get addProductPrice => 'Price *';

  @override
  String get addProductOriginalPrice => 'Original Price';

  @override
  String get addProductCategory => 'Category';

  @override
  String get addProductCondition => 'Condition';

  @override
  String get addProductFeatures => 'Features (comma-separated)';

  @override
  String get addProductFeaturesHint => 'Waterproof, Lightweight, Durable';

  @override
  String get addProductImageUrl => 'Image URL';

  @override
  String get addProductSellerInfo => 'Seller Information';

  @override
  String get addProductSellerName => 'Seller Name *';

  @override
  String get addProductSellerType => 'Seller Type';

  @override
  String get addProductSellerLocation => 'Location *';

  @override
  String get addProductSubmit => 'Add Product';

  @override
  String get addProductNameRequired => 'Name is required';

  @override
  String get addProductBrandRequired => 'Brand is required';

  @override
  String get addProductPriceRequired => 'Price is required';

  @override
  String get addProductPriceInvalid => 'Invalid price';

  @override
  String get addProductSellerNameRequired => 'Seller name is required';

  @override
  String get addProductLocationRequired => 'Location is required';

  @override
  String get addTripButton => 'Add Trip';

  @override
  String get addTripTitle => 'Create Trip';

  @override
  String get addTripSuccess => 'Trip created successfully!';

  @override
  String addTripError(String error) {
    return 'Error creating trip: $error';
  }

  @override
  String get addTripTitleLabel => 'Trip Title';

  @override
  String get addTripTitleRequired => 'Title is required';

  @override
  String get addTripDateLabel => 'Date';

  @override
  String get addTripDateRequired => 'Date is required';

  @override
  String get addTripLocationLabel => 'Location';

  @override
  String get addTripLocationRequired => 'Location is required';

  @override
  String get addTripDifficultyLabel => 'Difficulty';

  @override
  String get addTripMaxParticipants => 'Max Participants';

  @override
  String get addTripSubmit => 'Create Trip';
}
