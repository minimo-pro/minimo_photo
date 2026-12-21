import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/compression/domain/compression_settings.dart';

class AppSettingsService extends ChangeNotifier {
  static const _addMinimoPrefixKey = 'add_minimo_prefix';
  static const _savePhotosToAlbumKey = 'save_photos_to_album';
  static const _preventScreenSleepKey = 'prevent_screen_sleep';
  static const _qualityKey = 'compression_quality';
  static const _keepExifKey = 'keep_exif';
  static const _saveBesideOriginalKey = 'save_beside_original';
  static const _removeLocationKey = 'remove_location';
  static const _languageCodeKey = 'language_code';
  static const _darkThemeKey = 'dark_theme';
  static const appPrefix = 'minimo_';
  static const albumName = 'Minimo';

  static final instance = AppSettingsService._();

  AppSettingsService._();

  late SharedPreferences _preferences;
  bool addMinimoPrefix = true;
  bool savePhotosToAlbum = false;
  bool preventScreenSleep = true;
  bool removeLocation = false;
  String? languageCode;
  bool? darkTheme;
  SimpleCompressionQuality _quality = SimpleCompressionQuality.medium;
  bool _keepExif = true;
  bool _saveBesideOriginal = false;

  bool get saveBesideOriginal => _saveBesideOriginal;

  CompressionSettings compressionSettings({SimpleCompressionQuality? preset}) =>
      CompressionSettings.forSimpleQuality(preset ?? _quality)
          .copyWith(keepExif: _keepExif);

  Locale? get locale => languageCode == null ? null : Locale(languageCode!);
  ThemeMode get themeMode => switch (darkTheme) {
    true => ThemeMode.dark,
    false => ThemeMode.light,
    null => ThemeMode.system,
  };

  Future<void> load() async {
    _preferences = await SharedPreferences.getInstance();
    addMinimoPrefix =
        _preferences.getBool(_addMinimoPrefixKey) ?? addMinimoPrefix;
    savePhotosToAlbum =
        _preferences.getBool(_savePhotosToAlbumKey) ?? savePhotosToAlbum;
    preventScreenSleep =
        _preferences.getBool(_preventScreenSleepKey) ?? preventScreenSleep;
    final savedQuality = _preferences.get(_qualityKey);
    _quality =
        SimpleCompressionQuality.values.asNameMap()[savedQuality] ??
        SimpleCompressionQuality.medium;
    _keepExif = _preferences.get(_keepExifKey) != false;
    _saveBesideOriginal = _preferences.get(_saveBesideOriginalKey) == true;
    removeLocation = _preferences.getBool(_removeLocationKey) ?? false;
    languageCode = _preferences.getString(_languageCodeKey);
    darkTheme = _preferences.getBool(_darkThemeKey);
  }

  Future<void> setAddMinimoPrefix(bool value) =>
      _setBool(_addMinimoPrefixKey, value, (v) => addMinimoPrefix = v);

  Future<void> setSavePhotosToAlbum(bool value) =>
      _setBool(_savePhotosToAlbumKey, value, (v) => savePhotosToAlbum = v);

  Future<void> setPreventScreenSleep(bool value) =>
      _setBool(_preventScreenSleepKey, value, (v) => preventScreenSleep = v);

  Future<void> setRemoveLocation(bool value) =>
      _setBool(_removeLocationKey, value, (v) => removeLocation = v);

  Future<void> setCompressionQuality(SimpleCompressionQuality quality) async {
    _quality = quality;
    await _preferences.setString(_qualityKey, quality.name);
  }

  Future<void> setKeepExif(bool value) async {
    _keepExif = value;
    await _preferences.setBool(_keepExifKey, value);
  }

  Future<void> setSaveBesideOriginal(bool value) async {
    _saveBesideOriginal = value;
    await _preferences.setBool(_saveBesideOriginalKey, value);
  }

  Future<void> setDarkTheme(bool value) =>
      _setBool(_darkThemeKey, value, (v) => darkTheme = v);

  Future<void> setLanguageCode(String? value) async {
    languageCode = value;
    if (value == null) {
      await _preferences.remove(_languageCodeKey);
    } else {
      await _preferences.setString(_languageCodeKey, value);
    }
    notifyListeners();
  }

  Future<void> _setBool(
    String key,
    bool value,
    ValueChanged<bool> update,
  ) async {
    update(value);
    await _preferences.setBool(key, value);
    notifyListeners();
  }
}
