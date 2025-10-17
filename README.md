# 🎬 ЛР7: Анимации во Flutter

## 🎨 Эволюция пользовательского опыта

В предыдущих лабораторных работах мы создали полноценное приложение с сетевым взаимодействием и локальным хранилищем, а также покрыли его тестами.

---

### ⚠️ Текущая проблема

Нашему приложению не хватает анимаций, для того чтобы пользовательский опыт был более плавным и естественным.

## 🎯 Что мы будем реализовывать

Теперь пришло время превратить наше приложение в **живой и отзывчивый интерфейс** с красивыми анимациями.

Анимация — это иллюзия движения, которая достигается за счет быстрой смены кадров.

### 📋 Зачем нужны анимации?

- Они позволяют сделать пользовательский интерфейс красивым и приятным в использовании.
- Привлечение внимания пользователя к важным элементам интерфейса и информации.
- Помогают сделать приложение более интерактивным и удобным в использовании.

### 🔮 Что лучше анимировать?

- Свойства виджетов (цвет, размер, положение, прозрачность и т.д.)
- Интерактивные элементы
- Переходы между экранами
- Состояние загрузки

> 💡 **Важно помнить:** Анимации - это **не просто украшение**, а важная часть пользовательского опыта. Правильные анимации делают приложение понятным, отзывчивым и приятным в использовании.

## 🎭 Виды анимаций во Flutter

### Встроенные анимации

#### Анимация нажатий
Во Flutter множество встроенных анимаций. В нашем проекте уже есть анимации нажатия в виде волнового эффекта (ripple effect из Material Design). Его можно создать обернув виджет в InkWell и передать обработчик нажатия.

```dart
InkWell(
    onTap: onHistoryClearPressed,
    highlightColor: colorTheme.accent.withValues(alpha: 0),
    borderRadius: const BorderRadius.all(Radius.circular(12)),
    child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(
        AppStrings.searchClearHistory,
        style: textTheme.textMedium.copyWith(color: colorTheme.accent),
        ),
    ),
),
```

> 💡 **Примечание:** Анимация нажатия также встроена в виджеты кнопок, например, в FilledButton, который используется в MainButton.


#### Переходы между экранами

Во Flutter также есть встроенные анимации переходов между экранами. Одной из таких анимаций является **Hero анимация**.

Hero анимация - это анимация перехода между двумя экранами, которая используется для перехода между двумя экранами, которые имеют общий элемент. В результате этот элемент "перелетает" с одного экрана на другой.

Для того чтобы реализовать Hero анимацию, нужно обернуть элементы на обоих экранах в Hero виджет и передать тег элемента.

В качестве примера представлена анимация перехода между экранами списка мест и поиском. У этих экранов есть общий виджет - поисковая строка, только в списке она фейковая, а в поиске является настоящим полем ввода.


```dart
/// _PlacesListWidget
Hero(
    tag: 'search_bar',
    child: _FakeSearchBarWidget(onSearchPressed: onSearchPressed, onFilterPressed: onFilterPressed),
),

/// SearchScreen
Hero(
    tag: 'search_bar',
    child: _SearchBarWidget(
        controller: wm.keywordsController,
        onControllerClearPressed: wm.onSearchFieldClearPressed,
    ),
),
```

Имеется возможность настроить анимацию перехода между экранами на уровне навигации. Пакет auto_route предоставляет несколько готовых вариантов, а также возможность создать свою анимацию.

Для того чтобы анимировать переход необходимо обернуть маршрут в `CustomRoute`, а затем передать в него функцию `transitionsBuilder` и длительность анимации `durationInMilliseconds`.

**Пример: анимация перехода на экран фильтров**
```dart
CustomRoute(
  page: FilterRouteBuilder.page,
  path: RoutePaths.filter,
  transitionsBuilder: TransitionsBuilders.fadeIn,
  durationInMilliseconds: 300,
),
```
Таким образом при переходе/закрытии экрана фильтров будет использоваться анимация плавного появления/исчезновения. Она будет происходить в течение 300 миллисекунд.

Если недостаточно встроенных анимаций, то можно создать собственную анимацию. Во Flutter есть два типа анимаций: неявные и явные.

### Неявные анимации

Неявная анимация - это «базовая» анимация.
В ней анимируются какие-либо параметры виджета (размер, цвет, прозрачность и т.д.).
Такая анимация не может повторяться бесконечно.
В ней анимируется только один виджет (или дерево виджетов).

Для того чтобы их создать нужно использовать один из виджетов-наследников класса `ImplicitlyAnimatedWidget`. Они обычно имеют префикс `Animated-`.

#### 📉 Интерполяция

Процесс перехода от старого значения к новому называется интерполяцией.
Анимированные виджеты обрабатывают интерполированные значения от начального к конечному.
Можно использовать готовые кривые интерполяции (линейную, кубическую функцию и др.), а также создать свой вариант, реализуя класс `Curve`.

**💡 Пример: кнопка добавления в избранное**

Для плавного изменения состояния кнопки будем использовать виджет `AnimatedSwitcher`, в котором необходимо указать  длительность `duration`.
В child нужно добавить условие отображения состояний. При изменении переменной `isFavorite` будет происходить анимация.

```dart
AnimatedSwitcher(
    duration: const Duration(milliseconds: 300),
    child: IconActionButton(
    svgPath: isFavorite ? AppSvgIcons.icFavoritesFull : AppSvgIcons.icFavorites,
    color: colorTheme.neutralWhite,
    onPressed: onPressed,
    key: ValueKey(isFavorite),
    ),
)
```

**💡 Пример: анимация аппбара**

С помощью виджета `AnimatedOpacity` можно плавно изменять прозрачность виджета. Нужно указать `opacity` и `duration`. Когда переменная `showSmallTitle` будет изменяться, будет происходить анимация изменения прозрачности.

```dart
AnimatedOpacity(
    opacity: showSmallTitle ? 1.0 : 0.0,
    duration: const Duration(milliseconds: 300),
    child: Text(
    AppStrings.placesAppBarTitleSmall,
    style: textTheme.subtitle.copyWith(color: colorTheme.textPrimary),
    textAlign: TextAlign.center,
    ),
),
```

### Явные анимации

Если необходим больший контроль над анимацией, то следует использовать явные анимации.

#### Animation

Явные анимации во Flutter основываются на типизированных объектах класса Animation<T>, которые содержат значения типа T и статус анимации:
- dismissed → анимация остановлена вначале;
- forward → анимация происходит от начала и до конца;
- reverse → анимация происходит в обратном порядке с конца к началу;
- completed → анимация закончилась в конце.

#### Tween

Для создания сущности анимации нужно использовать `Tween<T>` (образовано от between). С помощью Tween нужно задать диапазон значений, которые будут меняться.
Tween отображают вещественное число 0 → 1 в тип (например, Size, Color).
Tween — мутабельны и без состояния.

#### AnimationController

Анимацией можно управлять с помощью AnimationController.
У него есть методы:
- forward()
- reverse()
- repeat()
- reset()

#### Ticker

Для синхронизации контроллера необходимо передать тикер в параметр vsync. Тикер - это сущность, которая вызывает колбек на каждый такт. Получить тикер можно добавив к классу стейта `with SingleTickerProviderStateMixin`.

Для создания явных анимаций нужно использовать виджеты-наследники класса `AnimatedWidget`. Они обычно имеют суффикс `-Transition`.

**💡 Пример: анимация кнопки "На старт"**

```dart

// Добавляем SingleTickerProviderStateMixin к классу стейта для синхронизации контроллера
class _StartButtonWidgetState extends State<_StartButtonWidget> with SingleTickerProviderStateMixin {

...

// Создаем контроллер и сущность анимации
late final AnimationController _controller;
late final Animation<double> _scaleAnimation;

@override
void initState() {
  super.initState();
  _controller = AnimationController(
     // передаем тикер
    vsync: this,
    // указываем длительность
    duration: const Duration(milliseconds: 1200),
  );
  // Создаем сущность анимации
  // Создаем сущность Tween который будет менять свое значение от 0.9 до 1
  _scaleAnimation = Tween<double>(begin: 0.9, end: 1).animate(
    CurvedAnimation(
      // связываем сущность анимации с контроллером
      parent: _controller,
      // указываем кривую интерполяции
      curve: Curves.easeInOut
    ),
  );
}

@override
void didUpdateWidget(covariant _StartButtonWidget oldWidget) {
  super.didUpdateWidget(oldWidget);
  // Тригер запуска анимации - перешли на последнюю страницу
  if (widget.isLastPage && !_controller.isAnimating) {
    _controller.repeat(reverse: true);
    // тригер остановки анимации - ушли с последней страницы
  } else if (!widget.isLastPage && _controller.isAnimating) {
    _controller
      ..stop()
      ..reset();
  }
}

@override
void dispose() {
  // освобождаем ресурсы
  _controller.dispose();
  super.dispose();
}

  ...

// используем виджет ScaleTransition для анимации масштабирования
ScaleTransition(
  key: const ValueKey('isLastPage'),
  scale: _scaleAnimation,
  child: SizedBox(
  width: double.infinity,
  height: 48,
  child: MainButton(
      onPressed: widget.onStartPressed,
      child: Text(AppStrings.onboardingStartButton.toUpperCase()),
    ),
  ),
)
```

### Ступенчатые (Staggered) анимации 

Ступенчатая анимация - это анимация, которая состоит из нескольких частей.
Каждая часть имеет свою длительность и кривую интерполяции.

Для создания ступенчатой анимации необходимо использовать класс `Interval`.

`Interval` - это разновидность кривой (`Curve`), которая до определенного момента (`begin`) равна 0, затем принимает значение некоторой функции (`curve`) от 0 до 1, затем остается равной 1 до конца (`end`).

Комбинируя несколько `Interval` можно создать анимацию, в которую входит несколько различных преобразований.

Такой анимацией можно управлять с помощью одного общего контроллера.

**Пример: ступенчатая анимация появления элементов на экране детального просмотра места (_PlaceDetailsContent)**

Анимация появления элементов на экране детального просмотра места будет состоять из нескольких частей: сначала появляется название, затем тип, затем описание.

| #   | Элемент UI | Переменная анимации | Интервал (начало/конец)  | Длительность | Описание                                  |
| --- | -------------- | ----------------------- | ------------------------ | ------------ | ----------------------------------------- |
| 1   | Название места | `_nameAnimation`        | 0с - 4с  | 4с           | Плавное появление названия.               |
| 2   | Тип места      | `_typeAnimation`        | 3с - 7с  | 4с           | Появление типа с задержкой.               |
| 3   | Описание места | `_descriptionAnimation` | 6с - 10с | 4с           | Появление описания после типа.            |

```dart
// Инициализация контроллера анимации
_animationController = AnimationController(
  duration: const Duration(seconds: 10),
  vsync: this,
);

// Создание анимаций с разными интервалами для ступенчатого появления
_nameAnimation = CurvedAnimation(
  parent: _animationController,
  curve: const Interval(0, 0.4, curve: Curves.easeOutCubic),
);

_typeAnimation = CurvedAnimation(
  parent: _animationController,
  curve: const Interval(0.3, 0.7, curve: Curves.easeOutCubic),
);

_descriptionAnimation = CurvedAnimation(
  parent: _animationController,
  curve: const Interval(0.6, 1, curve: Curves.easeOutCubic),
);

...

// Передаем сущности анимаций в AnimatedBuilder для разных элементов

// Анимированное имя места
AnimatedBuilder(
  animation: _nameAnimation,
  builder:
      (context, child) => Opacity(
        opacity: _nameAnimation.value,
        child: Transform.translate(
          offset: Offset(0, (1 - _nameAnimation.value) * 20),
          child: Transform.scale(
            scale: _nameAnimation.value * 0.05 + 0.95,
            alignment: Alignment.centerLeft,
            child: child,
          ),
        ),
      ),
  child: Text(
    widget.place.name,
    style: textTheme.title.copyWith(color: colorTheme.textSecondary),
  ),
),
SizedBox(height: 2),
// Анимированный тип места
AnimatedBuilder(
  animation: _typeAnimation,
  builder:
      (context, child) => Opacity(
        opacity: _typeAnimation.value,
        child: Transform.translate(
          offset: Offset(0, (1 - _typeAnimation.value) * 20),
          child: Transform.scale(
            scale: _typeAnimation.value * 0.05 + 0.95,
            alignment: Alignment.centerLeft,
            child: child,
          ),
        ),
      ),
  child: Text(
    widget.place.type.label.toLowerCase(),
    style: textTheme.smallBold.copyWith(color: colorTheme.textSecondary),
  ),
),
SizedBox(height: 24),
// Анимированное описание места
AnimatedBuilder(
  animation: _descriptionAnimation,
  builder:
      (context, child) => Opacity(
        opacity: _descriptionAnimation.value,
        child: Transform.translate(
          offset: Offset(0, (1 - _descriptionAnimation.value) * 20),
          child: Transform.scale(
            scale: _descriptionAnimation.value * 0.05 + 0.95,
            alignment: Alignment.centerLeft,
            child: child,
          ),
        ),
      ),
  child: Text(
    widget.place.description,
    style: textTheme.small.copyWith(color: colorTheme.textSecondary),
  ),
),

...

// Запускаем анимацию
_animationController.forward();
```

# 📋 Задания для самостоятельной работы

## 🟢 Задание на оценку "3" *(базовый уровень)*

**🎯 Цель:** Изучить существующие анимации в проекте и научиться реализовывать Hero-анимацию

### 📋 Задачи для реализации:

- Изучить как устроены существующие анимации в проекте. Поменять в нескольких из них конфигурацию (параметры или логику).
- Реализовать Hero-анимацию для перехода на экран деталей просмотра места.

---

## 🟡 Задание на оценку "4" *(продвинутый уровень)*

**🎯 Цель:** Научиться реализовывать неявные и явные анимации

**🎯 Дополнительно к предыдущим требованиям:**

### 📋 Задачи для реализации:

- Анимируйте цвет фона карточки при добавлении в избранное.
- Добавьте анимацию для иконки избранного. При добавлении в избранное иконка должна увеличиваться и уменьшаться
- Анимируйте SkeletonPlaceCardWidget с помощью пакета [shimmer](https://pub.dev/packages/shimmer)

---

## 🔴 Задание на оценку "5" *(экспертный уровень)*

**🎯 Цель:** Научиться реализовывать ступенчатые анимации и анимировать переходы между экранами

**🎯 Дополнительно к предыдущим требованиям:**

### 📋 Основные задачи:

- Анимируйте переход на экран детального просмотра места
- Анимируйте переход на экран поиска
- Создайте ступенчатую анимацию появления элементов на экране онбординга. Сначала появляется иконка, затем текст.

### 🔗 Полезные ссылки:

- [Введение в анимации](https://docs.flutter.dev/ui/animations)
- [Неявные анимации](https://docs.flutter.dev/ui/animations/implicit-animations)
- [Явные анимации](https://docs.flutter.dev/ui/animations/tutorial)
- [Hero анимации](https://docs.flutter.dev/ui/animations/hero-animations)

