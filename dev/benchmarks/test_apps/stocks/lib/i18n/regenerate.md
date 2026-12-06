# Regenerating the i18n files

The arb files in this directory are used to generate `stock_strings.dart`,
which contains the `StockStrings` class. This localizations class is
used by the stocks application to look up localized message strings.
The stocks app uses the [Dart `intl` package](https://github.com/dart-lang/intl).

To update the English, Spanish and French localizations, modify the
`stocks_en_US.arb`, `stocks_en.arb`, `stocks_es.arb` or `stocks_fr.arb`
files, then run `flutter gen-l10n` from the app's directory. See the
[ARB specification](https://github.com/google/app-resource-bundle/wiki/ApplicationResourceBundleSpecification)
for more info.

To modify the project's configuration of the localizations tool,
change the `l10n.yaml` file.

The `StockStrings` class creates a delegate that performs message lookups
based on the locale of the device. In this case, the stocks app supports
`en`, `en_US`, `es` and `fr` locales. Thus, the `StockStringsEn`,
`StockStringsEs` and `StockStringsFr` classes extend `StockStrings`.
`StockStringsEnUs` extends `StockStringsEn`. This allows `StockStringsEnUs`
to fall back on messages in `StockStringsEn`. Messages missing from
`stocks_es.arb` fall back on the English text of `stocks_en.arb`.
