import 'package:surf_mad_teacher_training/assets/images/app_svg_icons.dart';
import 'package:surf_mad_teacher_training/feature/onboarding/domain/entities/onboarding_step_type.dart';
import 'package:surf_mad_teacher_training/l10n/generated/app_localizations.dart';

extension OnboardingStepExtension on OnboardingStepType {
  /// Возвращает путь к иконке шага.
  String get icon {
    switch (this) {
      case OnboardingStepType.first:
        return AppSvgIcons.onboardingPage1;
      case OnboardingStepType.second:
        return AppSvgIcons.onboardingPage2;
      case OnboardingStepType.third:
        return AppSvgIcons.onboardingPage3;
    }
  }

  /// Возвращает заголовок шага.
  String title(AppLocalizations l10n) {
    switch (this) {
      case OnboardingStepType.first:
        return l10n.onboardingPage1Title;
      case OnboardingStepType.second:
        return l10n.onboardingPage2Title;
      case OnboardingStepType.third:
        return l10n.onboardingPage3Title;
    }
  }

  /// Возвращает описание шага.
  String description(AppLocalizations l10n) {
    switch (this) {
      case OnboardingStepType.first:
        return l10n.onboardingPage1Description;
      case OnboardingStepType.second:
        return l10n.onboardingPage2Description;
      case OnboardingStepType.third:
        return l10n.onboardingPage3Description;
    }
  }
}
