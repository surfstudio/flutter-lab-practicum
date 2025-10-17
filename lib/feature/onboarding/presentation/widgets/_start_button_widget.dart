part of '../onboarding_screen.dart';

/// {@template _start_button_widget.class}
/// Кнопка "На старт" для онбординга.
/// {@endtemplate}
class _StartButtonWidget extends StatefulWidget {
  final bool isLastPage;
  final VoidCallback onStartPressed;

  /// {@macro _start_button_widget.class}
  const _StartButtonWidget({required this.isLastPage, required this.onStartPressed});

  @override
  State<_StartButtonWidget> createState() => _StartButtonWidgetState();
}

class _StartButtonWidgetState extends State<_StartButtonWidget> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(covariant _StartButtonWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLastPage && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.isLastPage && _controller.isAnimating) {
      _controller
        ..stop()
        ..reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child:
          widget.isLastPage
              ? ScaleTransition(
                key: const ValueKey('isLastPage'),
                scale: _scaleAnimation,
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: MainButton(
                    onPressed: widget.onStartPressed,
                    child: Text(context.l10n.onboardingStartButton.toUpperCase()),
                  ),
                ),
              )
              : const SizedBox.square(dimension: 48),
    );
  }
}
