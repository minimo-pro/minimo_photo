# Localization

## Supported Locales

The app follows the system locale by default. Settings lists the 13 languages
in `S.supportedLocales` with English first as the fallback.

Flutter reads `lib/l10n/intl_*.arb` using `l10n.yaml`. The English template
`intl_en.arb` defines message keys and placeholder types.

## Workflow

1. Add the same key to all 13 ARB files.
2. Include placeholder metadata where needed.
3. Run:

```bash
flutter gen-l10n
```

4. Run `flutter analyze` and `flutter test`.

Generated files under `lib/generated/` must not be edited manually.

## Usage

UI code reads strings through `S.of(context)`. Avoid hardcoded user-visible text in Dart and native platform code where Flutter can own the message.

---

[Back to SKILLS.md](../../SKILLS.md)
