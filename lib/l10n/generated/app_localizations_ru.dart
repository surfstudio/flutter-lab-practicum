// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get onboardingSkipButton => 'Пропустить';

  @override
  String get onboardingPage1Title => 'Добро пожаловать\nв Путеводитель';

  @override
  String get onboardingPage1Description => 'Ищи новые локации и сохраняй\nсамые любимые.';

  @override
  String get onboardingPage2Title => 'Построй маршрут\nи отправляйся в путь';

  @override
  String get onboardingPage2Description => 'Достигай цели максимально\nбыстро и комфортно.';

  @override
  String get onboardingPage3Title => 'Добавляй места,\nкоторые нашёл сам';

  @override
  String get onboardingPage3Description => 'Делись самыми интересными\nи помоги нам стать лучше!';

  @override
  String get onboardingStartButton => 'На старт';

  @override
  String get commonSearch => 'Поиск';

  @override
  String get commonClear => 'Очистить';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonSave => 'Сохранить';

  @override
  String get commonRemove => 'Удалить';

  @override
  String get commonEmptyStateTitle => 'Ничего не найдено.';

  @override
  String get commonEmptyStateDescription => 'Попробуйте изменить параметры поиска';

  @override
  String get placesAppBarTitle => 'Список\nинтересных мест';

  @override
  String get placesAppBarTitleSmall => 'Интересные места';

  @override
  String get placeDetailsRouteButton => 'Построить маршрут';

  @override
  String get placeDetailsAddToFavouritesButton => 'В Избранное';

  @override
  String get placeDetailsIsFavouritesButton => 'В Избранном';

  @override
  String get errorRetryButton => 'Повторить';

  @override
  String get errorNoInternetTitle => 'Нет соединения с интернетом';

  @override
  String get errorNoInternetDescription => 'Проверьте подключение к сети или попробуйте подключиться позже';

  @override
  String get errorDefaultTitle => 'Ошибка';

  @override
  String get errorDefaultDescription => 'Что то пошло не так. Попробуйте повторить.';

  @override
  String get filterClearButtonTitle => 'Очистить';

  @override
  String get filterCategories => 'Категории';

  @override
  String get placeTypeMuseum => 'Музей';

  @override
  String get placeTypePark => 'Парк';

  @override
  String get placeTypeCafe => 'Кафе';

  @override
  String get placeTypeRestaurant => 'Ресторан';

  @override
  String get placeTypeHotel => 'Отель';

  @override
  String get placeTypeTemplate => 'Храм';

  @override
  String get placeTypeMonument => 'Памятник';

  @override
  String get placeTypeTheatre => 'Театр';

  @override
  String get placeTypeOther => 'Особое место';

  @override
  String get filterDistance => 'Расстояние';

  @override
  String get filterDistanceM => 'м';

  @override
  String get filterDistanceKm => 'км';

  @override
  String filterResultButtonTitle(int count) {
    return 'Показать ($count)';
  }

  @override
  String get settingsAppBarTitle => 'Настройки';

  @override
  String get settingThemeDarkTitle => 'Тёмная тема';

  @override
  String get settingTutorialTitle => 'Смотреть туториал';

  @override
  String get language => 'Язык';

  @override
  String get systemLanguage => 'Системный';

  @override
  String get favoritesAppBarTitle => 'Избранное';

  @override
  String get favoritesEmptyStateTitle => 'Пусто';

  @override
  String get favoritesEmptyStateDescription => 'Отмечайте понравившиеся места и они появятся здесь.';

  @override
  String get searchAppBarTitle => 'Список интересных мест';

  @override
  String get searchHistoryListTitle => 'Вы искали';

  @override
  String get searchClearHistory => 'Очистить историю';
}
