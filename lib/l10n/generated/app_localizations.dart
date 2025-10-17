import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('ru')];

  /// No description provided for @onboardingSkipButton.
  ///
  /// In ru, this message translates to:
  /// **'Пропустить'**
  String get onboardingSkipButton;

  /// No description provided for @onboardingPage1Title.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать\nв Путеводитель'**
  String get onboardingPage1Title;

  /// No description provided for @onboardingPage1Description.
  ///
  /// In ru, this message translates to:
  /// **'Ищи новые локации и сохраняй\nсамые любимые.'**
  String get onboardingPage1Description;

  /// No description provided for @onboardingPage2Title.
  ///
  /// In ru, this message translates to:
  /// **'Построй маршрут\nи отправляйся в путь'**
  String get onboardingPage2Title;

  /// No description provided for @onboardingPage2Description.
  ///
  /// In ru, this message translates to:
  /// **'Достигай цели максимально\nбыстро и комфортно.'**
  String get onboardingPage2Description;

  /// No description provided for @onboardingPage3Title.
  ///
  /// In ru, this message translates to:
  /// **'Добавляй места,\nкоторые нашёл сам'**
  String get onboardingPage3Title;

  /// No description provided for @onboardingPage3Description.
  ///
  /// In ru, this message translates to:
  /// **'Делись самыми интересными\nи помоги нам стать лучше!'**
  String get onboardingPage3Description;

  /// No description provided for @onboardingStartButton.
  ///
  /// In ru, this message translates to:
  /// **'На старт'**
  String get onboardingStartButton;

  /// No description provided for @commonSearch.
  ///
  /// In ru, this message translates to:
  /// **'Поиск'**
  String get commonSearch;

  /// No description provided for @commonClear.
  ///
  /// In ru, this message translates to:
  /// **'Очистить'**
  String get commonClear;

  /// No description provided for @commonCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get commonSave;

  /// No description provided for @commonRemove.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get commonRemove;

  /// No description provided for @commonEmptyStateTitle.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено.'**
  String get commonEmptyStateTitle;

  /// No description provided for @commonEmptyStateDescription.
  ///
  /// In ru, this message translates to:
  /// **'Попробуйте изменить параметры поиска'**
  String get commonEmptyStateDescription;

  /// No description provided for @placesAppBarTitle.
  ///
  /// In ru, this message translates to:
  /// **'Список\nинтересных мест'**
  String get placesAppBarTitle;

  /// No description provided for @placesAppBarTitleSmall.
  ///
  /// In ru, this message translates to:
  /// **'Интересные места'**
  String get placesAppBarTitleSmall;

  /// No description provided for @placeDetailsRouteButton.
  ///
  /// In ru, this message translates to:
  /// **'Построить маршрут'**
  String get placeDetailsRouteButton;

  /// No description provided for @placeDetailsAddToFavouritesButton.
  ///
  /// In ru, this message translates to:
  /// **'В Избранное'**
  String get placeDetailsAddToFavouritesButton;

  /// No description provided for @placeDetailsIsFavouritesButton.
  ///
  /// In ru, this message translates to:
  /// **'В Избранном'**
  String get placeDetailsIsFavouritesButton;

  /// No description provided for @errorRetryButton.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get errorRetryButton;

  /// No description provided for @errorNoInternetTitle.
  ///
  /// In ru, this message translates to:
  /// **'Нет соединения с интернетом'**
  String get errorNoInternetTitle;

  /// No description provided for @errorNoInternetDescription.
  ///
  /// In ru, this message translates to:
  /// **'Проверьте подключение к сети или попробуйте подключиться позже'**
  String get errorNoInternetDescription;

  /// No description provided for @errorDefaultTitle.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка'**
  String get errorDefaultTitle;

  /// No description provided for @errorDefaultDescription.
  ///
  /// In ru, this message translates to:
  /// **'Что то пошло не так. Попробуйте повторить.'**
  String get errorDefaultDescription;

  /// No description provided for @filterClearButtonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Очистить'**
  String get filterClearButtonTitle;

  /// No description provided for @filterCategories.
  ///
  /// In ru, this message translates to:
  /// **'Категории'**
  String get filterCategories;

  /// No description provided for @placeTypeMuseum.
  ///
  /// In ru, this message translates to:
  /// **'Музей'**
  String get placeTypeMuseum;

  /// No description provided for @placeTypePark.
  ///
  /// In ru, this message translates to:
  /// **'Парк'**
  String get placeTypePark;

  /// No description provided for @placeTypeCafe.
  ///
  /// In ru, this message translates to:
  /// **'Кафе'**
  String get placeTypeCafe;

  /// No description provided for @placeTypeRestaurant.
  ///
  /// In ru, this message translates to:
  /// **'Ресторан'**
  String get placeTypeRestaurant;

  /// No description provided for @placeTypeHotel.
  ///
  /// In ru, this message translates to:
  /// **'Отель'**
  String get placeTypeHotel;

  /// No description provided for @placeTypeTemplate.
  ///
  /// In ru, this message translates to:
  /// **'Храм'**
  String get placeTypeTemplate;

  /// No description provided for @placeTypeMonument.
  ///
  /// In ru, this message translates to:
  /// **'Памятник'**
  String get placeTypeMonument;

  /// No description provided for @placeTypeTheatre.
  ///
  /// In ru, this message translates to:
  /// **'Театр'**
  String get placeTypeTheatre;

  /// No description provided for @placeTypeOther.
  ///
  /// In ru, this message translates to:
  /// **'Особое место'**
  String get placeTypeOther;

  /// No description provided for @filterDistance.
  ///
  /// In ru, this message translates to:
  /// **'Расстояние'**
  String get filterDistance;

  /// No description provided for @filterDistanceM.
  ///
  /// In ru, this message translates to:
  /// **'м'**
  String get filterDistanceM;

  /// No description provided for @filterDistanceKm.
  ///
  /// In ru, this message translates to:
  /// **'км'**
  String get filterDistanceKm;

  /// No description provided for @filterResultButtonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Показать ({count})'**
  String filterResultButtonTitle(int count);

  /// No description provided for @settingsAppBarTitle.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settingsAppBarTitle;

  /// No description provided for @settingThemeDarkTitle.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная тема'**
  String get settingThemeDarkTitle;

  /// No description provided for @settingTutorialTitle.
  ///
  /// In ru, this message translates to:
  /// **'Смотреть туториал'**
  String get settingTutorialTitle;

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get language;

  /// No description provided for @systemLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Системный'**
  String get systemLanguage;

  /// No description provided for @favoritesAppBarTitle.
  ///
  /// In ru, this message translates to:
  /// **'Избранное'**
  String get favoritesAppBarTitle;

  /// No description provided for @favoritesEmptyStateTitle.
  ///
  /// In ru, this message translates to:
  /// **'Пусто'**
  String get favoritesEmptyStateTitle;

  /// No description provided for @favoritesEmptyStateDescription.
  ///
  /// In ru, this message translates to:
  /// **'Отмечайте понравившиеся места и они появятся здесь.'**
  String get favoritesEmptyStateDescription;

  /// No description provided for @searchAppBarTitle.
  ///
  /// In ru, this message translates to:
  /// **'Список интересных мест'**
  String get searchAppBarTitle;

  /// No description provided for @searchHistoryListTitle.
  ///
  /// In ru, this message translates to:
  /// **'Вы искали'**
  String get searchHistoryListTitle;

  /// No description provided for @searchClearHistory.
  ///
  /// In ru, this message translates to:
  /// **'Очистить историю'**
  String get searchClearHistory;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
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
