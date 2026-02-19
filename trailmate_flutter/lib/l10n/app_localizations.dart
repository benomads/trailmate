import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('kk'),
    Locale('ru'),
  ];

  /// No description provided for @navDiscover.
  ///
  /// In kk, this message translates to:
  /// **'Іздеу'**
  String get navDiscover;

  /// No description provided for @navFriends.
  ///
  /// In kk, this message translates to:
  /// **'Серіктер'**
  String get navFriends;

  /// No description provided for @navAiGuide.
  ///
  /// In kk, this message translates to:
  /// **'ЖИ Нұсқаушы'**
  String get navAiGuide;

  /// No description provided for @navShop.
  ///
  /// In kk, this message translates to:
  /// **'Дүкен'**
  String get navShop;

  /// No description provided for @navProfile.
  ///
  /// In kk, this message translates to:
  /// **'Профиль'**
  String get navProfile;

  /// No description provided for @loginTitle.
  ///
  /// In kk, this message translates to:
  /// **'Қайта келдіңіз'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Жаяу жорыққа арналған ЖИ-серіктес'**
  String get loginSubtitle;

  /// No description provided for @loginEmail.
  ///
  /// In kk, this message translates to:
  /// **'Эл. пошта'**
  String get loginEmail;

  /// No description provided for @loginPassword.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөз'**
  String get loginPassword;

  /// No description provided for @loginButton.
  ///
  /// In kk, this message translates to:
  /// **'Кіру'**
  String get loginButton;

  /// No description provided for @loginForgotPassword.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзді ұмыттыңыз ба?'**
  String get loginForgotPassword;

  /// No description provided for @loginNoAccount.
  ///
  /// In kk, this message translates to:
  /// **'Тіркелмедіңіз бе? '**
  String get loginNoAccount;

  /// No description provided for @loginSignUp.
  ///
  /// In kk, this message translates to:
  /// **'Тіркелу'**
  String get loginSignUp;

  /// No description provided for @loginRememberMe.
  ///
  /// In kk, this message translates to:
  /// **'Мені есте сақта'**
  String get loginRememberMe;

  /// No description provided for @loginOrContinueWith.
  ///
  /// In kk, this message translates to:
  /// **'Немесе жалғастыру'**
  String get loginOrContinueWith;

  /// No description provided for @loginResetPasswordTitle.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзді қалпына келтіру'**
  String get loginResetPasswordTitle;

  /// No description provided for @loginResetEmailHint.
  ///
  /// In kk, this message translates to:
  /// **'Эл. поштаңызды енгізіңіз'**
  String get loginResetEmailHint;

  /// No description provided for @loginResetSent.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзді қалпына келтіру сілтемесі поштаңызға жіберілді'**
  String get loginResetSent;

  /// No description provided for @loginErrorPrefix.
  ///
  /// In kk, this message translates to:
  /// **'Кіру қатесі: '**
  String get loginErrorPrefix;

  /// No description provided for @loginGoogleError.
  ///
  /// In kk, this message translates to:
  /// **'Google арқылы кіру қатесі: '**
  String get loginGoogleError;

  /// No description provided for @loginFacebookError.
  ///
  /// In kk, this message translates to:
  /// **'Facebook арқылы кіру қатесі: '**
  String get loginFacebookError;

  /// No description provided for @registerTitle.
  ///
  /// In kk, this message translates to:
  /// **'Тіркелу'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Жаяу жорық басталсын'**
  String get registerSubtitle;

  /// No description provided for @registerName.
  ///
  /// In kk, this message translates to:
  /// **'Толық аты'**
  String get registerName;

  /// No description provided for @registerEmail.
  ///
  /// In kk, this message translates to:
  /// **'Эл. пошта'**
  String get registerEmail;

  /// No description provided for @registerPassword.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөз'**
  String get registerPassword;

  /// No description provided for @registerConfirmPassword.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзді растау'**
  String get registerConfirmPassword;

  /// No description provided for @registerButton.
  ///
  /// In kk, this message translates to:
  /// **'Тіркелу'**
  String get registerButton;

  /// No description provided for @registerAlreadyHaveAccount.
  ///
  /// In kk, this message translates to:
  /// **'Тіркелдіңіз бе? '**
  String get registerAlreadyHaveAccount;

  /// No description provided for @registerSignIn.
  ///
  /// In kk, this message translates to:
  /// **'Кіру'**
  String get registerSignIn;

  /// No description provided for @registerOrSignUpWith.
  ///
  /// In kk, this message translates to:
  /// **'Немесе тіркелу'**
  String get registerOrSignUpWith;

  /// No description provided for @registerAgreePrefix.
  ///
  /// In kk, this message translates to:
  /// **'Мен мыналармен келісемін '**
  String get registerAgreePrefix;

  /// No description provided for @registerSuccessMessage.
  ///
  /// In kk, this message translates to:
  /// **'Тіркелу сәтті! Енді кіре аласыз.'**
  String get registerSuccessMessage;

  /// No description provided for @registerErrorPrefix.
  ///
  /// In kk, this message translates to:
  /// **'Тіркелу қатесі: '**
  String get registerErrorPrefix;

  /// No description provided for @registerGoogleSuccess.
  ///
  /// In kk, this message translates to:
  /// **'Google арқылы тіркелу сәтті!'**
  String get registerGoogleSuccess;

  /// No description provided for @registerFacebookSuccess.
  ///
  /// In kk, this message translates to:
  /// **'Facebook арқылы тіркелу сәтті!'**
  String get registerFacebookSuccess;

  /// No description provided for @registerGoogleError.
  ///
  /// In kk, this message translates to:
  /// **'Google арқылы тіркелу қатесі: '**
  String get registerGoogleError;

  /// No description provided for @registerFacebookError.
  ///
  /// In kk, this message translates to:
  /// **'Facebook арқылы тіркелу қатесі: '**
  String get registerFacebookError;

  /// No description provided for @registerAgreeTermsRequired.
  ///
  /// In kk, this message translates to:
  /// **'Қолдану шарттары мен Құпиялылық саясатымен келісіңіз'**
  String get registerAgreeTermsRequired;

  /// No description provided for @validationRequired.
  ///
  /// In kk, this message translates to:
  /// **'Бұл өріс міндетті'**
  String get validationRequired;

  /// No description provided for @validationEmailRequired.
  ///
  /// In kk, this message translates to:
  /// **'Эл. поштаңызды енгізіңіз'**
  String get validationEmailRequired;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In kk, this message translates to:
  /// **'Жарамды эл. пошта мекенжайын енгізіңіз'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordRequired.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзіңізді енгізіңіз'**
  String get validationPasswordRequired;

  /// No description provided for @validationPasswordMin.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөз кем дегенде 8 таңбадан тұруы керек'**
  String get validationPasswordMin;

  /// No description provided for @validationPasswordMatch.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөздер сәйкес келмейді'**
  String get validationPasswordMatch;

  /// No description provided for @validationNameRequired.
  ///
  /// In kk, this message translates to:
  /// **'Атыңызды енгізіңіз'**
  String get validationNameRequired;

  /// No description provided for @validationConfirmPasswordRequired.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзіңізді растаңыз'**
  String get validationConfirmPasswordRequired;

  /// No description provided for @agreePrefix.
  ///
  /// In kk, this message translates to:
  /// **'Жалғастыру арқылы сіз мыналармен келісесіз'**
  String get agreePrefix;

  /// No description provided for @agreeAnd.
  ///
  /// In kk, this message translates to:
  /// **'және'**
  String get agreeAnd;

  /// No description provided for @termsOfService.
  ///
  /// In kk, this message translates to:
  /// **'Қолдану шарттары'**
  String get termsOfService;

  /// No description provided for @privacyPolicy.
  ///
  /// In kk, this message translates to:
  /// **'Құпиялылық саясаты'**
  String get privacyPolicy;

  /// No description provided for @cancel.
  ///
  /// In kk, this message translates to:
  /// **'Болдырмау'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In kk, this message translates to:
  /// **'Растау'**
  String get confirm;

  /// No description provided for @retry.
  ///
  /// In kk, this message translates to:
  /// **'Қайталау'**
  String get retry;

  /// No description provided for @close.
  ///
  /// In kk, this message translates to:
  /// **'Жабу'**
  String get close;

  /// No description provided for @send.
  ///
  /// In kk, this message translates to:
  /// **'Жіберу'**
  String get send;

  /// No description provided for @edit.
  ///
  /// In kk, this message translates to:
  /// **'Өңдеу'**
  String get edit;

  /// No description provided for @search.
  ///
  /// In kk, this message translates to:
  /// **'Іздеу'**
  String get search;

  /// No description provided for @filter.
  ///
  /// In kk, this message translates to:
  /// **'Сүзгі'**
  String get filter;

  /// No description provided for @share.
  ///
  /// In kk, this message translates to:
  /// **'Бөлісу'**
  String get share;

  /// No description provided for @all.
  ///
  /// In kk, this message translates to:
  /// **'Барлығы'**
  String get all;

  /// No description provided for @error.
  ///
  /// In kk, this message translates to:
  /// **'Қате'**
  String get error;

  /// No description provided for @loading.
  ///
  /// In kk, this message translates to:
  /// **'Жүктелуде...'**
  String get loading;

  /// No description provided for @selectLanguage.
  ///
  /// In kk, this message translates to:
  /// **'Тілді таңдаңыз'**
  String get selectLanguage;

  /// No description provided for @langKazakh.
  ///
  /// In kk, this message translates to:
  /// **'Қазақша'**
  String get langKazakh;

  /// No description provided for @langRussian.
  ///
  /// In kk, this message translates to:
  /// **'Русский'**
  String get langRussian;

  /// No description provided for @langEnglish.
  ///
  /// In kk, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @errorLoadingPrefix.
  ///
  /// In kk, this message translates to:
  /// **'Жүктеу қатесі: '**
  String get errorLoadingPrefix;

  /// No description provided for @errorPrefix.
  ///
  /// In kk, this message translates to:
  /// **'Қате: '**
  String get errorPrefix;

  /// No description provided for @discoverHeading.
  ///
  /// In kk, this message translates to:
  /// **'Маршруттарды табу'**
  String get discoverHeading;

  /// No description provided for @discoverFilterDifficulty.
  ///
  /// In kk, this message translates to:
  /// **'Қиындық бойынша сүзу'**
  String get discoverFilterDifficulty;

  /// No description provided for @discoverAllRoutes.
  ///
  /// In kk, this message translates to:
  /// **'Барлық маршруттар'**
  String get discoverAllRoutes;

  /// No description provided for @discoverEasy.
  ///
  /// In kk, this message translates to:
  /// **'Оңай'**
  String get discoverEasy;

  /// No description provided for @discoverModerate.
  ///
  /// In kk, this message translates to:
  /// **'Орташа'**
  String get discoverModerate;

  /// No description provided for @discoverHard.
  ///
  /// In kk, this message translates to:
  /// **'Қиын'**
  String get discoverHard;

  /// No description provided for @discoverAiReco.
  ///
  /// In kk, this message translates to:
  /// **'ЖИ ұсынымдары'**
  String get discoverAiReco;

  /// No description provided for @discoverAiRecoSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Сіздің қалауларыңызға негізделген тамаша маршруттар!'**
  String get discoverAiRecoSubtitle;

  /// No description provided for @discoverNoTrails.
  ///
  /// In kk, this message translates to:
  /// **'Маршруттар табылмады'**
  String get discoverNoTrails;

  /// No description provided for @discoverViewTrail.
  ///
  /// In kk, this message translates to:
  /// **'Маршрутты қарау'**
  String get discoverViewTrail;

  /// No description provided for @discoverFindFriends.
  ///
  /// In kk, this message translates to:
  /// **'Достар табу'**
  String get discoverFindFriends;

  /// No description provided for @discoverTouristsSuffix.
  ///
  /// In kk, this message translates to:
  /// **'турист'**
  String get discoverTouristsSuffix;

  /// No description provided for @discoverFilterLabel.
  ///
  /// In kk, this message translates to:
  /// **'Сүзгі: {difficulty}'**
  String discoverFilterLabel(String difficulty);

  /// No description provided for @discoverGoToFriendsTab.
  ///
  /// In kk, this message translates to:
  /// **'Серіктес іздеу үшін «Серіктер» қойындысына өтіңіз'**
  String get discoverGoToFriendsTab;

  /// No description provided for @partnersHeading.
  ///
  /// In kk, this message translates to:
  /// **'Тексерілген саяхатшылар'**
  String get partnersHeading;

  /// No description provided for @partnersAiMatch.
  ///
  /// In kk, this message translates to:
  /// **'ЖИ серіктесті таңдау'**
  String get partnersAiMatch;

  /// No description provided for @partnersAiMatchSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Сіздің стиліңіз бен қызығушылықтарыңызға негізделген сенімді серіктестерді табыңыз!'**
  String get partnersAiMatchSubtitle;

  /// No description provided for @partnersFindNew.
  ///
  /// In kk, this message translates to:
  /// **'Жаңа достар табу'**
  String get partnersFindNew;

  /// No description provided for @partnersFilterExp.
  ///
  /// In kk, this message translates to:
  /// **'Тәжірибе бойынша сүзу'**
  String get partnersFilterExp;

  /// No description provided for @partnersAll.
  ///
  /// In kk, this message translates to:
  /// **'Барлығы'**
  String get partnersAll;

  /// No description provided for @partnersBeginner.
  ///
  /// In kk, this message translates to:
  /// **'Бастаушы'**
  String get partnersBeginner;

  /// No description provided for @partnersIntermediate.
  ///
  /// In kk, this message translates to:
  /// **'Орта деңгей'**
  String get partnersIntermediate;

  /// No description provided for @partnersAdvanced.
  ///
  /// In kk, this message translates to:
  /// **'Тәжірибелі'**
  String get partnersAdvanced;

  /// No description provided for @partnersNoFound.
  ///
  /// In kk, this message translates to:
  /// **'Серіктестер табылмады'**
  String get partnersNoFound;

  /// No description provided for @partnersUpcomingHikes.
  ///
  /// In kk, this message translates to:
  /// **'Алдағы жорықтар'**
  String get partnersUpcomingHikes;

  /// No description provided for @partnersChat.
  ///
  /// In kk, this message translates to:
  /// **'Чат'**
  String get partnersChat;

  /// No description provided for @partnersConnect.
  ///
  /// In kk, this message translates to:
  /// **'Байланысу'**
  String get partnersConnect;

  /// No description provided for @partnersMsgSent.
  ///
  /// In kk, this message translates to:
  /// **'Хабарлама жіберілді!'**
  String get partnersMsgSent;

  /// No description provided for @partnersConnectMessage.
  ///
  /// In kk, this message translates to:
  /// **'Сәлем! Бірге жорық жасау үшін байланысқым келеді!'**
  String get partnersConnectMessage;

  /// No description provided for @partnersJoin.
  ///
  /// In kk, this message translates to:
  /// **'Қосылу'**
  String get partnersJoin;

  /// No description provided for @partnersJoinSuccess.
  ///
  /// In kk, this message translates to:
  /// **'Сіз жорыққа сәтті қосылдыңыз!'**
  String get partnersJoinSuccess;

  /// No description provided for @partnersOrganizer.
  ///
  /// In kk, this message translates to:
  /// **'Ұйымдастырушы: {name}'**
  String partnersOrganizer(String name);

  /// No description provided for @partnersSpotsLeft.
  ///
  /// In kk, this message translates to:
  /// **'Осталось {n} мест'**
  String partnersSpotsLeft(int n);

  /// No description provided for @partnersLastActive.
  ///
  /// In kk, this message translates to:
  /// **'Белсенді {time}'**
  String partnersLastActive(String time);

  /// No description provided for @partnersLoginRequired.
  ///
  /// In kk, this message translates to:
  /// **'Кіруіңізді сұраймыз'**
  String get partnersLoginRequired;

  /// No description provided for @partnersSearchTitle.
  ///
  /// In kk, this message translates to:
  /// **'Серіктестерді іздеу'**
  String get partnersSearchTitle;

  /// No description provided for @partnersLocationLabel.
  ///
  /// In kk, this message translates to:
  /// **'Орналасу'**
  String get partnersLocationLabel;

  /// No description provided for @partnersLocationHint.
  ///
  /// In kk, this message translates to:
  /// **'Мысалы: Алматы'**
  String get partnersLocationHint;

  /// No description provided for @partnersSearchButton.
  ///
  /// In kk, this message translates to:
  /// **'Іздеу'**
  String get partnersSearchButton;

  /// No description provided for @partnersHikesCount.
  ///
  /// In kk, this message translates to:
  /// **'{n} жорық'**
  String partnersHikesCount(int n);

  /// No description provided for @partnersLevel.
  ///
  /// In kk, this message translates to:
  /// **'Дең. {n}'**
  String partnersLevel(int n);

  /// No description provided for @partnersInterests.
  ///
  /// In kk, this message translates to:
  /// **'Қызығушылықтар'**
  String get partnersInterests;

  /// No description provided for @aiChat.
  ///
  /// In kk, this message translates to:
  /// **'Чат'**
  String get aiChat;

  /// No description provided for @aiRoutes.
  ///
  /// In kk, this message translates to:
  /// **'Маршруттар'**
  String get aiRoutes;

  /// No description provided for @aiNature.
  ///
  /// In kk, this message translates to:
  /// **'Табиғат'**
  String get aiNature;

  /// No description provided for @aiSafety.
  ///
  /// In kk, this message translates to:
  /// **'Қауіпсіздік'**
  String get aiSafety;

  /// No description provided for @aiEco.
  ///
  /// In kk, this message translates to:
  /// **'Экологиялық нұсқаушы'**
  String get aiEco;

  /// No description provided for @aiThinking.
  ///
  /// In kk, this message translates to:
  /// **'ЖИ ойланып жатыр...'**
  String get aiThinking;

  /// No description provided for @aiErrorConnection.
  ///
  /// In kk, this message translates to:
  /// **'ЖИ-ге қосылу қатесі. Байланысты тексеріп, қайталаңыз.'**
  String get aiErrorConnection;

  /// No description provided for @aiInputHint.
  ///
  /// In kk, this message translates to:
  /// **'Сұрақ қойыңыз...'**
  String get aiInputHint;

  /// No description provided for @aiInputHintWithMedia.
  ///
  /// In kk, this message translates to:
  /// **'Сипаттаңыз немесе жіберіңіз...'**
  String get aiInputHintWithMedia;

  /// No description provided for @aiWelcomeMessage.
  ///
  /// In kk, this message translates to:
  /// **'Сәлем! Мен сіздің жаяу жорыққа арналған ЖИ-серіктесіңізмін. Маршруттар, қауіпсіздік, табиғат немесе жабдық туралы сұраңыз! Фото жіберіп, өсімдіктерді, жануарларды анықтатып, кеңес ала аласыз.'**
  String get aiWelcomeMessage;

  /// No description provided for @aiQuickTip1.
  ///
  /// In kk, this message translates to:
  /// **'Жаңадан бастаушыға маршрут ұсын'**
  String get aiQuickTip1;

  /// No description provided for @aiQuickTip2.
  ///
  /// In kk, this message translates to:
  /// **'Жорыққа не алу керек?'**
  String get aiQuickTip2;

  /// No description provided for @aiQuickTip3.
  ///
  /// In kk, this message translates to:
  /// **'Қауіпсіздік кеңестері'**
  String get aiQuickTip3;

  /// No description provided for @aiQuickTip4.
  ///
  /// In kk, this message translates to:
  /// **'Өсімдікті қалай анықтауға болады?'**
  String get aiQuickTip4;

  /// No description provided for @aiRoutesTip1.
  ///
  /// In kk, this message translates to:
  /// **'Демалыс күніне жаңадан бастаушыға арналған маршрут'**
  String get aiRoutesTip1;

  /// No description provided for @aiRoutesTip2.
  ///
  /// In kk, this message translates to:
  /// **'Фотосуретке арналған үздік маршруттар'**
  String get aiRoutesTip2;

  /// No description provided for @aiRoutesTip3.
  ///
  /// In kk, this message translates to:
  /// **'500м биіктік жинайтын маршрут'**
  String get aiRoutesTip3;

  /// No description provided for @aiRoutesTip4.
  ///
  /// In kk, this message translates to:
  /// **'Қысқа қауіпсіз маршрут'**
  String get aiRoutesTip4;

  /// No description provided for @aiRoutesTitle.
  ///
  /// In kk, this message translates to:
  /// **'ЖИ-дан маршруттар туралы сұраңыз'**
  String get aiRoutesTitle;

  /// No description provided for @aiRoutesSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Ауа-райы, қиындық және деңгейіңізге байланысты ұсынымдар'**
  String get aiRoutesSubtitle;

  /// No description provided for @aiNatureTitle.
  ///
  /// In kk, this message translates to:
  /// **'Табиғат сарапшысы'**
  String get aiNatureTitle;

  /// No description provided for @aiNatureSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Өсімдікті, жануарды немесе саңырауқұлақты сипаттаңыз — ЖИ анықтауға көмектеседі'**
  String get aiNatureSubtitle;

  /// No description provided for @aiNatureWarning.
  ///
  /// In kk, this message translates to:
  /// **'Анықталмаған өсімдіктер мен саңырауқұлақтарды жемеңіз'**
  String get aiNatureWarning;

  /// No description provided for @aiNatureTip1.
  ///
  /// In kk, this message translates to:
  /// **'Ақ қабықты биік ағаш'**
  String get aiNatureTip1;

  /// No description provided for @aiNatureTip2.
  ///
  /// In kk, this message translates to:
  /// **'Ормандағы қызыл жидектер — жей беруге бола ма?'**
  String get aiNatureTip2;

  /// No description provided for @aiNatureTip3.
  ///
  /// In kk, this message translates to:
  /// **'Күзде қандай саңырауқұлақтар өседі?'**
  String get aiNatureTip3;

  /// No description provided for @aiSafetyTitle.
  ///
  /// In kk, this message translates to:
  /// **'Қауіпсіздік жаттықтырушысы'**
  String get aiSafetyTitle;

  /// No description provided for @aiSafetyEmergencyPlan.
  ///
  /// In kk, this message translates to:
  /// **'Апаттық іс-қимыл жоспары'**
  String get aiSafetyEmergencyPlan;

  /// No description provided for @aiSafetyEmergencySubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Автоматты түрде жасалған хаттама'**
  String get aiSafetyEmergencySubtitle;

  /// No description provided for @aiSafetyGearList.
  ///
  /// In kk, this message translates to:
  /// **'Жабдық тізімі'**
  String get aiSafetyGearList;

  /// No description provided for @aiSafetyGearSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Сіздің маршрутыңызға арналған'**
  String get aiSafetyGearSubtitle;

  /// No description provided for @aiSafetyTip1.
  ///
  /// In kk, this message translates to:
  /// **'Жоғалып қалсам не істеу керек?'**
  String get aiSafetyTip1;

  /// No description provided for @aiSafetyTip2.
  ///
  /// In kk, this message translates to:
  /// **'3 күнге жабдық тізімі'**
  String get aiSafetyTip2;

  /// No description provided for @aiSafetyTip3.
  ///
  /// In kk, this message translates to:
  /// **'Жылан шаққанда алғашқы көмек'**
  String get aiSafetyTip3;

  /// No description provided for @aiSafetyMoreDetails.
  ///
  /// In kk, this message translates to:
  /// **'{title}: толығырақ айтып бер'**
  String aiSafetyMoreDetails(String title);

  /// No description provided for @aiEcoTitle.
  ///
  /// In kk, this message translates to:
  /// **'Экологиялық нұсқаушы'**
  String get aiEcoTitle;

  /// No description provided for @aiEcoSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'«Із қалдырма» принциптері мен экологиялық жорық туралы сұраңыз'**
  String get aiEcoSubtitle;

  /// No description provided for @aiEcoTip1.
  ///
  /// In kk, this message translates to:
  /// **'Leave No Trace принциптері'**
  String get aiEcoTip1;

  /// No description provided for @aiEcoTip2.
  ///
  /// In kk, this message translates to:
  /// **'Жорықта қалдықтарды қалай жою керек?'**
  String get aiEcoTip2;

  /// No description provided for @aiEcoTip3.
  ///
  /// In kk, this message translates to:
  /// **'Экологиялық жабдық'**
  String get aiEcoTip3;

  /// No description provided for @aiImageDescribeHint.
  ///
  /// In kk, this message translates to:
  /// **'Бұл суретте не бар? Толық сипатта.'**
  String get aiImageDescribeHint;

  /// No description provided for @shopCategories.
  ///
  /// In kk, this message translates to:
  /// **'Санат бойынша дүкен'**
  String get shopCategories;

  /// No description provided for @shopBackpacks.
  ///
  /// In kk, this message translates to:
  /// **'Жүктаптар'**
  String get shopBackpacks;

  /// No description provided for @shopFootwear.
  ///
  /// In kk, this message translates to:
  /// **'Аяқ киім'**
  String get shopFootwear;

  /// No description provided for @shopClothing.
  ///
  /// In kk, this message translates to:
  /// **'Киім'**
  String get shopClothing;

  /// No description provided for @shopCamping.
  ///
  /// In kk, this message translates to:
  /// **'Кемпинг'**
  String get shopCamping;

  /// No description provided for @shopFeatured.
  ///
  /// In kk, this message translates to:
  /// **'Ұсынылған тауарлар'**
  String get shopFeatured;

  /// No description provided for @shopNoProducts.
  ///
  /// In kk, this message translates to:
  /// **'Тауарлар жоқ'**
  String get shopNoProducts;

  /// No description provided for @shopCart.
  ///
  /// In kk, this message translates to:
  /// **'Себет'**
  String get shopCart;

  /// No description provided for @shopCartClear.
  ///
  /// In kk, this message translates to:
  /// **'Тазалау'**
  String get shopCartClear;

  /// No description provided for @shopCartEmpty.
  ///
  /// In kk, this message translates to:
  /// **'Себет бос'**
  String get shopCartEmpty;

  /// No description provided for @shopCartEmptyHint.
  ///
  /// In kk, this message translates to:
  /// **'Сатып алу үшін тауарлар қосыңыз'**
  String get shopCartEmptyHint;

  /// No description provided for @shopAddToCart.
  ///
  /// In kk, this message translates to:
  /// **'Себетке қосу'**
  String get shopAddToCart;

  /// No description provided for @shopInCart.
  ///
  /// In kk, this message translates to:
  /// **'Себетте ({n})'**
  String shopInCart(int n);

  /// No description provided for @shopTotal.
  ///
  /// In kk, this message translates to:
  /// **'Барлығы:'**
  String get shopTotal;

  /// No description provided for @shopCheckout.
  ///
  /// In kk, this message translates to:
  /// **'Тапсырыс беру'**
  String get shopCheckout;

  /// No description provided for @shopOrderPlaced.
  ///
  /// In kk, this message translates to:
  /// **'Тапсырыс сәтті берілді!'**
  String get shopOrderPlaced;

  /// No description provided for @shopSellItem.
  ///
  /// In kk, this message translates to:
  /// **'Тауар сату'**
  String get shopSellItem;

  /// No description provided for @shopContact.
  ///
  /// In kk, this message translates to:
  /// **'Байланыс'**
  String get shopContact;

  /// No description provided for @shopMsgYour.
  ///
  /// In kk, this message translates to:
  /// **'Сіздің хабарламаңыз'**
  String get shopMsgYour;

  /// No description provided for @shopMsgSent.
  ///
  /// In kk, this message translates to:
  /// **'Хабарлама {name}-ға жіберілді'**
  String shopMsgSent(String name);

  /// No description provided for @shopAddedToCart.
  ///
  /// In kk, this message translates to:
  /// **'{name} себетке қосылды'**
  String shopAddedToCart(String name);

  /// No description provided for @shopSharePrefix.
  ///
  /// In kk, this message translates to:
  /// **'Бөлісу: {name} - \${price}'**
  String shopSharePrefix(String name, String price);

  /// No description provided for @shopCheckoutTitle.
  ///
  /// In kk, this message translates to:
  /// **'Тапсырысты ресімдеу'**
  String get shopCheckoutTitle;

  /// No description provided for @shopContactTitle.
  ///
  /// In kk, this message translates to:
  /// **'Байланысу {name}'**
  String shopContactTitle(String name);

  /// No description provided for @profileStats.
  ///
  /// In kk, this message translates to:
  /// **'Статистика'**
  String get profileStats;

  /// No description provided for @profileHikes.
  ///
  /// In kk, this message translates to:
  /// **'Жорықтар'**
  String get profileHikes;

  /// No description provided for @profileDistance.
  ///
  /// In kk, this message translates to:
  /// **'Қашықтық'**
  String get profileDistance;

  /// No description provided for @profileElevation.
  ///
  /// In kk, this message translates to:
  /// **'Биіктік'**
  String get profileElevation;

  /// No description provided for @profileDays.
  ///
  /// In kk, this message translates to:
  /// **'Күндер'**
  String get profileDays;

  /// No description provided for @profileActivity.
  ///
  /// In kk, this message translates to:
  /// **'Белсенділік'**
  String get profileActivity;

  /// No description provided for @profileGoals.
  ///
  /// In kk, this message translates to:
  /// **'2024 мақсаттары'**
  String get profileGoals;

  /// No description provided for @profileRecentHikes.
  ///
  /// In kk, this message translates to:
  /// **'Соңғы жорықтар'**
  String get profileRecentHikes;

  /// No description provided for @profileAchievements.
  ///
  /// In kk, this message translates to:
  /// **'Жетістіктер'**
  String get profileAchievements;

  /// No description provided for @profileFavoriteTrail.
  ///
  /// In kk, this message translates to:
  /// **'Сүйікті маршрут'**
  String get profileFavoriteTrail;

  /// No description provided for @profileAiInsights.
  ///
  /// In kk, this message translates to:
  /// **'ЖИ түсініктемелері'**
  String get profileAiInsights;

  /// No description provided for @profilePhotos.
  ///
  /// In kk, this message translates to:
  /// **'Фотолар'**
  String get profilePhotos;

  /// No description provided for @profileNoPhotos.
  ///
  /// In kk, this message translates to:
  /// **'Әзірге фотолар жоқ'**
  String get profileNoPhotos;

  /// No description provided for @profileNoPhotosHint.
  ///
  /// In kk, this message translates to:
  /// **'Камерадан немесе галереядан фото қосыңыз'**
  String get profileNoPhotosHint;

  /// No description provided for @profileMyPhotos.
  ///
  /// In kk, this message translates to:
  /// **'Менің фотоларым'**
  String get profileMyPhotos;

  /// No description provided for @profileMemberSince.
  ///
  /// In kk, this message translates to:
  /// **'Мүше бастап {date}'**
  String profileMemberSince(String date);

  /// No description provided for @profileVisited.
  ///
  /// In kk, this message translates to:
  /// **'Биыл {n} рет барылды'**
  String profileVisited(int n);

  /// No description provided for @profileVisit.
  ///
  /// In kk, this message translates to:
  /// **'Бару'**
  String get profileVisit;

  /// No description provided for @profileMaxLevel.
  ///
  /// In kk, this message translates to:
  /// **'Максималды деңгей!'**
  String get profileMaxLevel;

  /// No description provided for @profileEarned.
  ///
  /// In kk, this message translates to:
  /// **'Алынды!'**
  String get profileEarned;

  /// No description provided for @profileNotEarned.
  ///
  /// In kk, this message translates to:
  /// **'Әлі алынбады'**
  String get profileNotEarned;

  /// No description provided for @profileLevel.
  ///
  /// In kk, this message translates to:
  /// **'Деңгей {level}'**
  String profileLevel(int level);

  /// No description provided for @profileNextLevel.
  ///
  /// In kk, this message translates to:
  /// **'Деңгей {current} / {max}\nКелесі: деңгей {next}'**
  String profileNextLevel(int current, int max, int next);

  /// No description provided for @profileAiInsightRefreshHint.
  ///
  /// In kk, this message translates to:
  /// **'Жеке түсініктемелер жасау үшін жаңарту түймесін басыңыз'**
  String get profileAiInsightRefreshHint;

  /// No description provided for @profileHikesMonthly.
  ///
  /// In kk, this message translates to:
  /// **'Айлар бойынша жорықтар'**
  String get profileHikesMonthly;

  /// No description provided for @profileDistanceCumulative.
  ///
  /// In kk, this message translates to:
  /// **'Жалпы қашықтық (км)'**
  String get profileDistanceCumulative;

  /// No description provided for @profileHikesTooltip.
  ///
  /// In kk, this message translates to:
  /// **'{n} жорық'**
  String profileHikesTooltip(int n);

  /// No description provided for @profileDistanceTooltip.
  ///
  /// In kk, this message translates to:
  /// **'{n} км'**
  String profileDistanceTooltip(String n);

  /// No description provided for @profileEditButton.
  ///
  /// In kk, this message translates to:
  /// **'Өңдеу'**
  String get profileEditButton;

  /// No description provided for @profileSettingsButton.
  ///
  /// In kk, this message translates to:
  /// **'Параметрлер'**
  String get profileSettingsButton;

  /// No description provided for @profilePhotoError.
  ///
  /// In kk, this message translates to:
  /// **'Суретті таңдау қатесі: {error}'**
  String profilePhotoError(String error);

  /// No description provided for @profileHikeDetails.
  ///
  /// In kk, this message translates to:
  /// **'Толығырақ'**
  String get profileHikeDetails;

  /// No description provided for @profileHikeDate.
  ///
  /// In kk, this message translates to:
  /// **'Күні: {date}'**
  String profileHikeDate(String date);

  /// No description provided for @profileHikeDistanceLabel.
  ///
  /// In kk, this message translates to:
  /// **'Қашықтық: {distance}'**
  String profileHikeDistanceLabel(String distance);

  /// No description provided for @profileHikeTimeLabel.
  ///
  /// In kk, this message translates to:
  /// **'Уақыт: {time}'**
  String profileHikeTimeLabel(String time);

  /// No description provided for @profileHikeElevationLabel.
  ///
  /// In kk, this message translates to:
  /// **'Биіктік: {elevation}м'**
  String profileHikeElevationLabel(int elevation);

  /// No description provided for @profileHikePhotosLabel.
  ///
  /// In kk, this message translates to:
  /// **'Фото: {n}'**
  String profileHikePhotosLabel(int n);

  /// No description provided for @profileHikePartnersLabel.
  ///
  /// In kk, this message translates to:
  /// **'Серіктестер: {partners}'**
  String profileHikePartnersLabel(String partners);

  /// No description provided for @profileHikePhotosCount.
  ///
  /// In kk, this message translates to:
  /// **'{n} фото'**
  String profileHikePhotosCount(int n);

  /// No description provided for @searchHint.
  ///
  /// In kk, this message translates to:
  /// **'Маршруттарды, серіктестерді, тауарларды іздеу...'**
  String get searchHint;

  /// No description provided for @searchEnterTerm.
  ///
  /// In kk, this message translates to:
  /// **'Іздеу сөзін енгізіңіз'**
  String get searchEnterTerm;

  /// No description provided for @searchNoResults.
  ///
  /// In kk, this message translates to:
  /// **'\"{query}\" үшін нәтижелер жоқ'**
  String searchNoResults(String query);

  /// No description provided for @searchSuggestFor.
  ///
  /// In kk, this message translates to:
  /// **'Іздеу:'**
  String get searchSuggestFor;

  /// No description provided for @searchTrails.
  ///
  /// In kk, this message translates to:
  /// **'Маршруттар'**
  String get searchTrails;

  /// No description provided for @searchPartners.
  ///
  /// In kk, this message translates to:
  /// **'Жорық серіктестері'**
  String get searchPartners;

  /// No description provided for @searchProducts.
  ///
  /// In kk, this message translates to:
  /// **'Жабдық және тауарлар'**
  String get searchProducts;

  /// No description provided for @searchTrailsCount.
  ///
  /// In kk, this message translates to:
  /// **'Маршруттар ({n})'**
  String searchTrailsCount(int n);

  /// No description provided for @searchPartnersCount.
  ///
  /// In kk, this message translates to:
  /// **'Серіктестер ({n})'**
  String searchPartnersCount(int n);

  /// No description provided for @searchProductsCount.
  ///
  /// In kk, this message translates to:
  /// **'Тауарлар ({n})'**
  String searchProductsCount(int n);

  /// No description provided for @messagesTitle.
  ///
  /// In kk, this message translates to:
  /// **'Хабарламалар'**
  String get messagesTitle;

  /// No description provided for @messagesEmpty.
  ///
  /// In kk, this message translates to:
  /// **'Әзірге сөйлесу жоқ'**
  String get messagesEmpty;

  /// No description provided for @messagesEmptyHint.
  ///
  /// In kk, this message translates to:
  /// **'Жорық серіктестерімен сөйлесе бастаңыз!'**
  String get messagesEmptyHint;

  /// No description provided for @chatInputHint.
  ///
  /// In kk, this message translates to:
  /// **'Хабарлама жазыңыз...'**
  String get chatInputHint;

  /// No description provided for @chatNoMessages.
  ///
  /// In kk, this message translates to:
  /// **'Хабарламалар жоқ'**
  String get chatNoMessages;

  /// No description provided for @chatStartConversation.
  ///
  /// In kk, this message translates to:
  /// **'Сөйлесе бастаңыз!'**
  String get chatStartConversation;

  /// No description provided for @chatSendFailed.
  ///
  /// In kk, this message translates to:
  /// **'Хабарлама жіберілмеді: {error}'**
  String chatSendFailed(String error);

  /// No description provided for @trailNotFound.
  ///
  /// In kk, this message translates to:
  /// **'Маршрут табылмады'**
  String get trailNotFound;

  /// No description provided for @trailWeatherLoading.
  ///
  /// In kk, this message translates to:
  /// **'Ауа-райы жүктелуде...'**
  String get trailWeatherLoading;

  /// No description provided for @trailMap.
  ///
  /// In kk, this message translates to:
  /// **'Карта'**
  String get trailMap;

  /// No description provided for @trailOpenMap.
  ///
  /// In kk, this message translates to:
  /// **'Картаны ашу'**
  String get trailOpenMap;

  /// No description provided for @trailOffline.
  ///
  /// In kk, this message translates to:
  /// **'Офлайн'**
  String get trailOffline;

  /// No description provided for @trailDescription.
  ///
  /// In kk, this message translates to:
  /// **'Сипаттама'**
  String get trailDescription;

  /// No description provided for @trailAiReco.
  ///
  /// In kk, this message translates to:
  /// **'ЖИ ұсынымы'**
  String get trailAiReco;

  /// No description provided for @trailStartRoute.
  ///
  /// In kk, this message translates to:
  /// **'Маршрутты бастау'**
  String get trailStartRoute;

  /// No description provided for @trailDistance.
  ///
  /// In kk, this message translates to:
  /// **'Қашықтық'**
  String get trailDistance;

  /// No description provided for @trailTime.
  ///
  /// In kk, this message translates to:
  /// **'Уақыт'**
  String get trailTime;

  /// No description provided for @trailRating.
  ///
  /// In kk, this message translates to:
  /// **'Рейтинг'**
  String get trailRating;

  /// No description provided for @trailMapsError.
  ///
  /// In kk, this message translates to:
  /// **'Карта қосымшасын ашу мүмкін болмады'**
  String get trailMapsError;

  /// No description provided for @trailSharePrefix.
  ///
  /// In kk, this message translates to:
  /// **'Бөлісу: {name}'**
  String trailSharePrefix(String name);

  /// No description provided for @editProfileTitle.
  ///
  /// In kk, this message translates to:
  /// **'Профильді өңдеу'**
  String get editProfileTitle;

  /// No description provided for @editProfilePersonalInfo.
  ///
  /// In kk, this message translates to:
  /// **'Жеке ақпарат'**
  String get editProfilePersonalInfo;

  /// No description provided for @editProfileNameLabel.
  ///
  /// In kk, this message translates to:
  /// **'Аты *'**
  String get editProfileNameLabel;

  /// No description provided for @editProfileNameRequired.
  ///
  /// In kk, this message translates to:
  /// **'Аты міндетті'**
  String get editProfileNameRequired;

  /// No description provided for @editProfileExperience.
  ///
  /// In kk, this message translates to:
  /// **'Тәжірибе деңгейі'**
  String get editProfileExperience;

  /// No description provided for @editProfileLocation.
  ///
  /// In kk, this message translates to:
  /// **'Орналасу'**
  String get editProfileLocation;

  /// No description provided for @editProfileBio.
  ///
  /// In kk, this message translates to:
  /// **'Өзі туралы'**
  String get editProfileBio;

  /// No description provided for @editProfileSave.
  ///
  /// In kk, this message translates to:
  /// **'Сақтау'**
  String get editProfileSave;

  /// No description provided for @profileUpdated.
  ///
  /// In kk, this message translates to:
  /// **'Профиль сәтті жаңартылды!'**
  String get profileUpdated;

  /// No description provided for @settingsTitle.
  ///
  /// In kk, this message translates to:
  /// **'Параметрлер'**
  String get settingsTitle;

  /// No description provided for @settingsPasswordChanged.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөз сәтті жаңартылды'**
  String get settingsPasswordChanged;

  /// No description provided for @settingsEmailChanged.
  ///
  /// In kk, this message translates to:
  /// **'Эл. пошта сәтті жаңартылды'**
  String get settingsEmailChanged;

  /// No description provided for @settingsLogout.
  ///
  /// In kk, this message translates to:
  /// **'Шығу'**
  String get settingsLogout;

  /// No description provided for @settingsPasswordNew.
  ///
  /// In kk, this message translates to:
  /// **'Жаңа құпия сөз'**
  String get settingsPasswordNew;

  /// No description provided for @settingsPasswordConfirm.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзді растау'**
  String get settingsPasswordConfirm;

  /// No description provided for @settingsPasswordMin.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөз кем дегенде 6 таңбадан тұруы керек'**
  String get settingsPasswordMin;

  /// No description provided for @settingsPasswordMismatch.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөздер сәйкес келмейді'**
  String get settingsPasswordMismatch;

  /// No description provided for @settingsAccount.
  ///
  /// In kk, this message translates to:
  /// **'Аккаунт'**
  String get settingsAccount;

  /// No description provided for @settingsEditProfile.
  ///
  /// In kk, this message translates to:
  /// **'Профильді өңдеу'**
  String get settingsEditProfile;

  /// No description provided for @settingsChangePassword.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзді өзгерту'**
  String get settingsChangePassword;

  /// No description provided for @settingsChangeEmail.
  ///
  /// In kk, this message translates to:
  /// **'Эл. поштаны өзгерту'**
  String get settingsChangeEmail;

  /// No description provided for @settingsPreferences.
  ///
  /// In kk, this message translates to:
  /// **'Қалаулар'**
  String get settingsPreferences;

  /// No description provided for @settingsPushNotifications.
  ///
  /// In kk, this message translates to:
  /// **'Push-хабарламалар'**
  String get settingsPushNotifications;

  /// No description provided for @settingsPushNotificationsSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Жорық жаңартулары мен еске салуларды алу'**
  String get settingsPushNotificationsSubtitle;

  /// No description provided for @settingsLocationServices.
  ///
  /// In kk, this message translates to:
  /// **'Орналасу қызметтері'**
  String get settingsLocationServices;

  /// No description provided for @settingsLocationServicesSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Маршруттық навигация үшін GPS іске қосу'**
  String get settingsLocationServicesSubtitle;

  /// No description provided for @settingsDarkMode.
  ///
  /// In kk, this message translates to:
  /// **'Күңгірт режим'**
  String get settingsDarkMode;

  /// No description provided for @settingsDarkModeSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Аз жарықта көзге жайлылық'**
  String get settingsDarkModeSubtitle;

  /// No description provided for @settingsUnitsLanguage.
  ///
  /// In kk, this message translates to:
  /// **'Өлшем бірлігі және тіл'**
  String get settingsUnitsLanguage;

  /// No description provided for @settingsDistanceUnit.
  ///
  /// In kk, this message translates to:
  /// **'Қашықтық бірлігі'**
  String get settingsDistanceUnit;

  /// No description provided for @settingsDistanceKm.
  ///
  /// In kk, this message translates to:
  /// **'Километр'**
  String get settingsDistanceKm;

  /// No description provided for @settingsDistanceMi.
  ///
  /// In kk, this message translates to:
  /// **'Миль'**
  String get settingsDistanceMi;

  /// No description provided for @settingsLanguage.
  ///
  /// In kk, this message translates to:
  /// **'Тіл'**
  String get settingsLanguage;

  /// No description provided for @settingsPrivacySecurity.
  ///
  /// In kk, this message translates to:
  /// **'Жекелік және қауіпсіздік'**
  String get settingsPrivacySecurity;

  /// No description provided for @settingsProfileVisibility.
  ///
  /// In kk, this message translates to:
  /// **'Профиль көрінісі'**
  String get settingsProfileVisibility;

  /// No description provided for @settingsProfileVisibilitySubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Профиліңізді кім көре алатынын басқарыңыз'**
  String get settingsProfileVisibilitySubtitle;

  /// No description provided for @settingsActivityHistory.
  ///
  /// In kk, this message translates to:
  /// **'Белсенділік тарихы'**
  String get settingsActivityHistory;

  /// No description provided for @settingsActivityHistorySubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Жорық тарихыңызды басқарыңыз'**
  String get settingsActivityHistorySubtitle;

  /// No description provided for @settingsDownloadData.
  ///
  /// In kk, this message translates to:
  /// **'Деректерімді жүктеу'**
  String get settingsDownloadData;

  /// No description provided for @settingsSupport.
  ///
  /// In kk, this message translates to:
  /// **'Қолдау'**
  String get settingsSupport;

  /// No description provided for @settingsHelpCenter.
  ///
  /// In kk, this message translates to:
  /// **'Анықтама орталығы'**
  String get settingsHelpCenter;

  /// No description provided for @settingsSendFeedback.
  ///
  /// In kk, this message translates to:
  /// **'Кері байланыс жіберу'**
  String get settingsSendFeedback;

  /// No description provided for @settingsAbout.
  ///
  /// In kk, this message translates to:
  /// **'Бағдарлама туралы'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In kk, this message translates to:
  /// **'1.0.0 нұсқасы'**
  String get settingsVersion;

  /// No description provided for @settingsChangePasswordTitle.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзді өзгерту'**
  String get settingsChangePasswordTitle;

  /// No description provided for @settingsCurrentPassword.
  ///
  /// In kk, this message translates to:
  /// **'Ағымдағы құпия сөз'**
  String get settingsCurrentPassword;

  /// No description provided for @settingsChangeEmailTitle.
  ///
  /// In kk, this message translates to:
  /// **'Эл. поштаны өзгерту'**
  String get settingsChangeEmailTitle;

  /// No description provided for @settingsNewEmail.
  ///
  /// In kk, this message translates to:
  /// **'Жаңа эл. пошта мекенжайы'**
  String get settingsNewEmail;

  /// No description provided for @settingsConfirmPasswordLabel.
  ///
  /// In kk, this message translates to:
  /// **'Құпия сөзді растау'**
  String get settingsConfirmPasswordLabel;

  /// No description provided for @settingsUpdate.
  ///
  /// In kk, this message translates to:
  /// **'Жаңарту'**
  String get settingsUpdate;

  /// No description provided for @settingsSelectLanguage.
  ///
  /// In kk, this message translates to:
  /// **'Тілді таңдаңыз'**
  String get settingsSelectLanguage;

  /// No description provided for @settingsProfileVisibilityTitle.
  ///
  /// In kk, this message translates to:
  /// **'Профиль көрінісі'**
  String get settingsProfileVisibilityTitle;

  /// No description provided for @settingsVisibilityEveryone.
  ///
  /// In kk, this message translates to:
  /// **'Барлығы'**
  String get settingsVisibilityEveryone;

  /// No description provided for @settingsVisibilityFriends.
  ///
  /// In kk, this message translates to:
  /// **'Достар ғана'**
  String get settingsVisibilityFriends;

  /// No description provided for @settingsVisibilityPrivate.
  ///
  /// In kk, this message translates to:
  /// **'Жабық'**
  String get settingsVisibilityPrivate;

  /// No description provided for @settingsSignOutTitle.
  ///
  /// In kk, this message translates to:
  /// **'Шығу'**
  String get settingsSignOutTitle;

  /// No description provided for @settingsSignOutConfirm.
  ///
  /// In kk, this message translates to:
  /// **'Шынымен шығасыз ба?'**
  String get settingsSignOutConfirm;

  /// No description provided for @settingsSignOut.
  ///
  /// In kk, this message translates to:
  /// **'Шығу'**
  String get settingsSignOut;

  /// No description provided for @settingsFeedbackTitle.
  ///
  /// In kk, this message translates to:
  /// **'Кері байланыс жіберу'**
  String get settingsFeedbackTitle;

  /// No description provided for @settingsFeedbackHint.
  ///
  /// In kk, this message translates to:
  /// **'Пікіріңізді жазыңыз...'**
  String get settingsFeedbackHint;

  /// No description provided for @settingsFeedbackSendEmail.
  ///
  /// In kk, this message translates to:
  /// **'Эл. пошта арқылы жіберу'**
  String get settingsFeedbackSendEmail;

  /// No description provided for @settingsFeedbackSubmit.
  ///
  /// In kk, this message translates to:
  /// **'Жіберу'**
  String get settingsFeedbackSubmit;

  /// No description provided for @settingsFeedbackThankYou.
  ///
  /// In kk, this message translates to:
  /// **'Пікіріңіз үшін рахмет!'**
  String get settingsFeedbackThankYou;

  /// No description provided for @settingsDataDownloadTitle.
  ///
  /// In kk, this message translates to:
  /// **'Деректерді жүктеу'**
  String get settingsDataDownloadTitle;

  /// No description provided for @settingsDataDownloadContent.
  ///
  /// In kk, this message translates to:
  /// **'Профиль, жорық тарихы және қалауларыңыздан тұратын деректер жиынтығын дайындаймыз.'**
  String get settingsDataDownloadContent;

  /// No description provided for @settingsDataExportEmail.
  ///
  /// In kk, this message translates to:
  /// **'Экспорттау және жіберу'**
  String get settingsDataExportEmail;

  /// No description provided for @settingsDataExportError.
  ///
  /// In kk, this message translates to:
  /// **'Деректерді дайындауда қате: {error}'**
  String settingsDataExportError(String error);

  /// No description provided for @settingsDataExportNoEmail.
  ///
  /// In kk, this message translates to:
  /// **'Деректер дайын. Эл. пошта клиентін ашу мүмкін болмады.'**
  String get settingsDataExportNoEmail;

  /// No description provided for @activityTitle.
  ///
  /// In kk, this message translates to:
  /// **'Белсенділік тарихы'**
  String get activityTitle;

  /// No description provided for @activityNoHistory.
  ///
  /// In kk, this message translates to:
  /// **'Жорық тарихы жоқ'**
  String get activityNoHistory;

  /// No description provided for @activityNoHistoryHint.
  ///
  /// In kk, this message translates to:
  /// **'Маршруттарды зерттеп, тарихыңызды жасаңыз!'**
  String get activityNoHistoryHint;

  /// No description provided for @helpTitle.
  ///
  /// In kk, this message translates to:
  /// **'Анықтама орталығы'**
  String get helpTitle;

  /// No description provided for @helpHowCanWeHelp.
  ///
  /// In kk, this message translates to:
  /// **'Қалай көмектесе аламыз?'**
  String get helpHowCanWeHelp;

  /// No description provided for @helpFindAnswers.
  ///
  /// In kk, this message translates to:
  /// **'Жиі қойылатын сұрақтардан жауап табыңыз'**
  String get helpFindAnswers;

  /// No description provided for @helpFAQTitle.
  ///
  /// In kk, this message translates to:
  /// **'Жиі қойылатын сұрақтар'**
  String get helpFAQTitle;

  /// No description provided for @helpStillNeedHelp.
  ///
  /// In kk, this message translates to:
  /// **'Тағы да көмек қажет пе?'**
  String get helpStillNeedHelp;

  /// No description provided for @helpEmailSupport.
  ///
  /// In kk, this message translates to:
  /// **'Эл. пошта арқылы қолдау'**
  String get helpEmailSupport;

  /// No description provided for @offlineMapSaved.
  ///
  /// In kk, this message translates to:
  /// **'\"{name}\" картасы офлайн үшін сақталды'**
  String offlineMapSaved(String name);

  /// No description provided for @offlineMapSaveError.
  ///
  /// In kk, this message translates to:
  /// **'Сақтау қатесі: {error}'**
  String offlineMapSaveError(String error);

  /// No description provided for @offlineMapSavedRoutes.
  ///
  /// In kk, this message translates to:
  /// **'Сақталған маршруттар'**
  String get offlineMapSavedRoutes;

  /// No description provided for @offlineMapSavedTooltip.
  ///
  /// In kk, this message translates to:
  /// **'Сақталды'**
  String get offlineMapSavedTooltip;

  /// No description provided for @offlineMapSaveTooltip.
  ///
  /// In kk, this message translates to:
  /// **'Офлайн үшін сақтау'**
  String get offlineMapSaveTooltip;

  /// No description provided for @addProductTitle.
  ///
  /// In kk, this message translates to:
  /// **'Тауар қосу'**
  String get addProductTitle;

  /// No description provided for @addProductSuccess.
  ///
  /// In kk, this message translates to:
  /// **'Тауар сәтті қосылды!'**
  String get addProductSuccess;

  /// No description provided for @addProductInfo.
  ///
  /// In kk, this message translates to:
  /// **'Тауар туралы ақпарат'**
  String get addProductInfo;

  /// No description provided for @addProductName.
  ///
  /// In kk, this message translates to:
  /// **'Тауар атауы *'**
  String get addProductName;

  /// No description provided for @addProductBrand.
  ///
  /// In kk, this message translates to:
  /// **'Бренд *'**
  String get addProductBrand;

  /// No description provided for @addProductPrice.
  ///
  /// In kk, this message translates to:
  /// **'Баға *'**
  String get addProductPrice;

  /// No description provided for @addProductOriginalPrice.
  ///
  /// In kk, this message translates to:
  /// **'Бастапқы баға'**
  String get addProductOriginalPrice;

  /// No description provided for @addProductCategory.
  ///
  /// In kk, this message translates to:
  /// **'Санат'**
  String get addProductCategory;

  /// No description provided for @addProductCondition.
  ///
  /// In kk, this message translates to:
  /// **'Жағдайы'**
  String get addProductCondition;

  /// No description provided for @addProductFeatures.
  ///
  /// In kk, this message translates to:
  /// **'Ерекшеліктер (үтір арқылы)'**
  String get addProductFeatures;

  /// No description provided for @addProductFeaturesHint.
  ///
  /// In kk, this message translates to:
  /// **'Су өткізбейтін, Жеңіл, Берік'**
  String get addProductFeaturesHint;

  /// No description provided for @addProductImageUrl.
  ///
  /// In kk, this message translates to:
  /// **'Сурет URL'**
  String get addProductImageUrl;

  /// No description provided for @addProductSellerInfo.
  ///
  /// In kk, this message translates to:
  /// **'Сатушы туралы ақпарат'**
  String get addProductSellerInfo;

  /// No description provided for @addProductSellerName.
  ///
  /// In kk, this message translates to:
  /// **'Сатушы аты *'**
  String get addProductSellerName;

  /// No description provided for @addProductSellerType.
  ///
  /// In kk, this message translates to:
  /// **'Сатушы түрі'**
  String get addProductSellerType;

  /// No description provided for @addProductSellerLocation.
  ///
  /// In kk, this message translates to:
  /// **'Орналасу *'**
  String get addProductSellerLocation;

  /// No description provided for @addProductSubmit.
  ///
  /// In kk, this message translates to:
  /// **'Тауар қосу'**
  String get addProductSubmit;

  /// No description provided for @addProductNameRequired.
  ///
  /// In kk, this message translates to:
  /// **'Аты міндетті'**
  String get addProductNameRequired;

  /// No description provided for @addProductBrandRequired.
  ///
  /// In kk, this message translates to:
  /// **'Бренд міндетті'**
  String get addProductBrandRequired;

  /// No description provided for @addProductPriceRequired.
  ///
  /// In kk, this message translates to:
  /// **'Баға міндетті'**
  String get addProductPriceRequired;

  /// No description provided for @addProductPriceInvalid.
  ///
  /// In kk, this message translates to:
  /// **'Жарамсыз баға'**
  String get addProductPriceInvalid;

  /// No description provided for @addProductSellerNameRequired.
  ///
  /// In kk, this message translates to:
  /// **'Сатушы аты міндетті'**
  String get addProductSellerNameRequired;

  /// No description provided for @addProductLocationRequired.
  ///
  /// In kk, this message translates to:
  /// **'Орналасу міндетті'**
  String get addProductLocationRequired;

  /// No description provided for @addTripButton.
  ///
  /// In kk, this message translates to:
  /// **'Жорық қосу'**
  String get addTripButton;

  /// No description provided for @addTripTitle.
  ///
  /// In kk, this message translates to:
  /// **'Жорық жасау'**
  String get addTripTitle;

  /// No description provided for @addTripSuccess.
  ///
  /// In kk, this message translates to:
  /// **'Жорық сәтті жасалды!'**
  String get addTripSuccess;

  /// No description provided for @addTripError.
  ///
  /// In kk, this message translates to:
  /// **'Жорық жасауда қате: {error}'**
  String addTripError(String error);

  /// No description provided for @addTripTitleLabel.
  ///
  /// In kk, this message translates to:
  /// **'Жорық атауы'**
  String get addTripTitleLabel;

  /// No description provided for @addTripTitleRequired.
  ///
  /// In kk, this message translates to:
  /// **'Атауы міндетті'**
  String get addTripTitleRequired;

  /// No description provided for @addTripDateLabel.
  ///
  /// In kk, this message translates to:
  /// **'Күні'**
  String get addTripDateLabel;

  /// No description provided for @addTripDateRequired.
  ///
  /// In kk, this message translates to:
  /// **'Күні міндетті'**
  String get addTripDateRequired;

  /// No description provided for @addTripLocationLabel.
  ///
  /// In kk, this message translates to:
  /// **'Орналасу'**
  String get addTripLocationLabel;

  /// No description provided for @addTripLocationRequired.
  ///
  /// In kk, this message translates to:
  /// **'Орналасу міндетті'**
  String get addTripLocationRequired;

  /// No description provided for @addTripDifficultyLabel.
  ///
  /// In kk, this message translates to:
  /// **'Қиындық'**
  String get addTripDifficultyLabel;

  /// No description provided for @addTripMaxParticipants.
  ///
  /// In kk, this message translates to:
  /// **'Макс. қатысушылар'**
  String get addTripMaxParticipants;

  /// No description provided for @addTripSubmit.
  ///
  /// In kk, this message translates to:
  /// **'Жорық жасау'**
  String get addTripSubmit;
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
      <String>['en', 'kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
