part of '../place_detail_screen.dart';

/// {@template _place_details_content.class}
/// Основной текстовый контент для детальной страницы с анимацией появления.
/// {@endtemplate}
class _PlaceDetailsContent extends StatefulWidget {
  final PlaceEntity place;

  /// {@macro _place_details_content.class}
  const _PlaceDetailsContent({required this.place});

  @override
  State<_PlaceDetailsContent> createState() => _PlaceDetailsContentState();
}

class _PlaceDetailsContentState extends State<_PlaceDetailsContent> with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  // Анимации для каждого элемента
  late final Animation<double> _nameAnimation;
  late final Animation<double> _typeAnimation;
  late final Animation<double> _descriptionAnimation;

  @override
  void initState() {
    super.initState();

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

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorTheme = AppColorTheme.of(context);
    final textTheme = AppTextTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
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
            widget.place.type.label(context.l10n),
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
      ],
    );
  }
}
