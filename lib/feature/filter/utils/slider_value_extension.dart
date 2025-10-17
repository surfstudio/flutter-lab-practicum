import 'package:surf_mad_teacher_training/l10n/generated/app_localizations.dart';

extension SliderValueExtension on double {
  /// Возвращает форматированное значение слайдера.
  String formattedSliderValue(AppLocalizations l10n) {
    if (this < 1000) {
      return '${toInt()} ${l10n.filterDistanceM}';
    }

    final kmValue = (this / 1000).toStringAsFixed(1);

    return '${kmValue.endsWith('.0') ? kmValue.substring(0, kmValue.length - 2) : kmValue} ${l10n.filterDistanceKm}';
  }
}
