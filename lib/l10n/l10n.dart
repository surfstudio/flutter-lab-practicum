// ignore_for_file: prefer-match-file-name

import 'package:flutter/material.dart';
import 'package:surf_mad_teacher_training/l10n/generated/app_localizations.dart';

/// Extension для упрощенного получения строк.
extension AppLocalizationsX on BuildContext {
  /// Геттер для получения строк.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
