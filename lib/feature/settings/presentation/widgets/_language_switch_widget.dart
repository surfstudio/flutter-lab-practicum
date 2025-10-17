part of '../settings_screen.dart';

class _LanguageSwitchWidget extends StatelessWidget {
  const _LanguageSwitchWidget();

  @override
  Widget build(BuildContext context) {
    final localeNotifier = context.watch<LocaleNotifier>();
    final l10n = context.l10n;

    return ListTile(
      title: Text(
        l10n.language,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      trailing: DropdownButton<Locale?>(
        items: [
          DropdownMenuItem(
            child: Text(l10n.systemLanguage),
          ),
          ...AppLocalizations.supportedLocales.map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(
                e.toLanguageTag(),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
        ],
        value: localeNotifier.locale,
        onChanged: localeNotifier.changeLocale,
        underline: const SizedBox.shrink(),
      ),
      contentPadding: EdgeInsets.zero,
    );
  }
}
