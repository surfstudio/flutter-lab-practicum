// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onboardingSkipButton => 'Skip';

  @override
  String get onboardingPage1Title => 'Welcome\nto the Guide';

  @override
  String get onboardingPage1Description => 'Search for new places and save\nyour favorites.';

  @override
  String get onboardingPage2Title => 'Build a route\nand hit the road';

  @override
  String get onboardingPage2Description => 'Reach your destination as\nquickly and comfortably as possible.';

  @override
  String get onboardingPage3Title => 'Add places\nyou discovered';

  @override
  String get onboardingPage3Description => 'Share the most interesting ones\nand help us get better!';

  @override
  String get onboardingStartButton => 'Start';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonEmptyStateTitle => 'Nothing found.';

  @override
  String get commonEmptyStateDescription => 'Try changing your search parameters';

  @override
  String get placesAppBarTitle => 'List of\ninteresting places';

  @override
  String get placesAppBarTitleSmall => 'Interesting places';

  @override
  String get placeDetailsRouteButton => 'Build route';

  @override
  String get placeDetailsAddToFavouritesButton => 'Add to Favorites';

  @override
  String get placeDetailsIsFavouritesButton => 'In Favorites';

  @override
  String get errorRetryButton => 'Retry';

  @override
  String get errorNoInternetTitle => 'No internet connection';

  @override
  String get errorNoInternetDescription => 'Check your network connection or try again later';

  @override
  String get errorDefaultTitle => 'Error';

  @override
  String get errorDefaultDescription => 'Something went wrong. Please try again.';

  @override
  String get filterClearButtonTitle => 'Clear';

  @override
  String get filterCategories => 'Categories';

  @override
  String get placeTypeMuseum => 'Museum';

  @override
  String get placeTypePark => 'Park';

  @override
  String get placeTypeCafe => 'Cafe';

  @override
  String get placeTypeRestaurant => 'Restaurant';

  @override
  String get placeTypeHotel => 'Hotel';

  @override
  String get placeTypeTemplate => 'Temple';

  @override
  String get placeTypeMonument => 'Monument';

  @override
  String get placeTypeTheatre => 'Theater';

  @override
  String get placeTypeOther => 'Special place';

  @override
  String get filterDistance => 'Distance';

  @override
  String get filterDistanceM => 'm';

  @override
  String get filterDistanceKm => 'km';

  @override
  String filterResultButtonTitle(int count) {
    return 'Show ($count)';
  }

  @override
  String get settingsAppBarTitle => 'Settings';

  @override
  String get settingThemeDarkTitle => 'Dark theme';

  @override
  String get settingTutorialTitle => 'View tutorial';

  @override
  String get language => 'Language';

  @override
  String get systemLanguage => 'System';

  @override
  String get favoritesAppBarTitle => 'Favorites';

  @override
  String get favoritesEmptyStateTitle => 'Empty';

  @override
  String get favoritesEmptyStateDescription => 'Mark places you like and they will appear here.';

  @override
  String get searchAppBarTitle => 'List of interesting places';

  @override
  String get searchHistoryListTitle => 'You searched';

  @override
  String get searchClearHistory => 'Clear history';
}
