import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  String get helloWorld;

  String get sessionState;

  String get sessionDuration;

  String get main;

  String get search;

  String get most_popular;

  String get myAccount;

  String get library;

  String get myPrograms;

  String get thePrograms;

  String get mostPopular;

  String get forYou;

  String get mostSellers;

  String get back;

  String get aboutApp;

  String get accountData;

  String get settings;

  String get subscriptionManagement;

  String get studentManagement;

  String get couponsAndRewards;

  String get notifications;

  String get reportsAndComplaints;

  String get privacyPolicyAndUsage;

  String get renewNow;

  String get coursePrice;

  String get studentNumberInCourse;

  String get code;

  String get redeemPoints;

  String get pointsBalance;

  String get inviteFriends;

  String get home;

  String get messages;

  String get professors;

  String get appManagement;

  String get dates;

  String get currentLecture;

  String get assignments;

  String get quizzes;

  String get meetings;

  String get nextLecture;

  String get goals;

  String get competitorsMenu;

  String get myStudent;

  String get programLeader;

  String get leaderboardMenu;

  String get setAppointmenta;

  String get frommHour;

  String get toHour;

  String get students;

  String get days;

  String get chooseAppropriateLecturer;

  String get choose;

  String get studentSchedules;

  String get next;

  String get subscriptionDetails;

  String get packageDetails;

  String get completePaymentProcess;

  String get confirmPaymentProcess;

  String get cancelSession;

  String get my_name;

  String get createNewAccount;

  String get firstName;

  String get firstNameHint;

  String get lastName;

  String get lastNameHint;

  String get email;

  String get emailHint;

  String get countryCode;

  String get selectCountry;

  String get phoneNumber;

  String get phoneHint;

  String get invalidPhone;

  String get whatsappNumber;

  String get whatsappHint;

  String get invalidWhatsapp;

  String get useSameAsPhone;

  String get selectPhoneCode;

  String get selectWhatsappCode;

  String get username;

  String get usernameHint;

  String get usernameRequired;

  String get usernameMinLength;

  String get gender;

  String get chooseGender;

  String get male;

  String get female;

  String get password;

  String get passwordHint;

  String get confirmPassword;

  String get createAccount;

  String get retry;

  String get alreadyHaveAccount;

  String get login;

  String get profileImageOptional;

  String get tapToUpload;

  String get registrationSuccess;

  String get registrationFailed;

  String get pleaseWait;

  String get continueToLogin;

  String get acceptTerms;

  String get termsError;

  String get resetPassword;

  String get passwordResetSuccess;

  String get verificationCodeSentTo;

  String get verificationCode;

  String get enterVerificationCode;

  String get pleaseEnterVerificationCode;

  String get verificationCodeMinLength;

  String get newPassword;

  String get enterNewPassword;

  String get pleaseEnterNewPassword;

  String get passwordMinLength;

  String get confirmNewPassword;

  String get pleaseConfirmPassword;

  String get passwordsDoNotMatch;

  String get resendVerificationCode;

  String get resendingCode;

  String get ourCommunity;

  String get failedToLoadMessages;

  String get noMessagesWithInstructors;

  String get startConversationWithInstructors;

  String get noMessagesWithClients;

  String get startConversationWithClients;

  String get age;

  String get edit;

  String get forgotPassword;

  String get verificationCodeSent;

  String get forgotPasswordQuestion;

  String get forgotPasswordDescription;

  String get pleaseEnterEmail;

  String get pleaseEnterValidEmail;

  String get sendVerificationCode;

  String get backToLogin;

  String get skip;

  String get tutorialFinished;

  String get tutorialSkipped;

  String get reviewProgramsTutorial;

  String get noSubscriptions;

  String get subscribeNow;

  String get programsUnderReview;

  String get tapToAddSessions;

  String get alreadyStarted;

  String get ongoingNow;

  String get notSpecified;

  String get noDescription;

  String get minutes;

  String get audios;

  String get menus;

  String get favourite;

  String get noAudios;

  String get noMenus;

  String get noFavs;

  String get language;

  String get arabic;

  String get english;

  String get upcomingLectures;

  String get noUpcomingLectures;

  String get noAudioContentAvailable;

  String get noItemsInThisList;

  String get noNotifications;

  String get noNotificationsFound;

  String get refresh;

  String get programDetails;

  String get programs;

  String get dataLoadError;

  String get checkInternetConnection;

  String get subscribeNowButton;

  String get choosePlanDescription;

  String get saveDiscount;

  String get noAvailablePlans;

  String get planName;

  String get monthly;

  String get studentsCount;

  String get subscribe;

  String get startDate;

  String get startDateHint;

  String get yes;

  String get no;

  String get confirmLogout;

  String get logout;

  String get deleteAccount;

  String get confirmDeleteAccount;

  String get deleteAccountWarning;

  String get programSubscriptionLoadError;

  String get librarySubscriptionLoadError;

  String get noProgramSubscription;

  String get noLibrarySubscription;

  String get all;

  String get remain;

  String get welcomeBack;

  String get educationJourneyStartsHere;

  String get emailOrPhone;

  String get example;

  String get getStarted;

  String get noAccount;

  String get oneToMany;

  String get oneToOne;

  String get sessionPerWeek;

  String get expired;

  String get expires;

  String get pending;

  String get started;

  String get ended;

  String get finished;

  String get missed;

  String get canceled;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
