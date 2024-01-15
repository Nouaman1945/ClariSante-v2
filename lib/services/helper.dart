import 'package:shared_preferences/shared_preferences.dart';

class PreferenceManager {
  static final PreferenceManager _instance = PreferenceManager._internal();
  late SharedPreferences _prefs;

  factory PreferenceManager() {
    return _instance;
  }

  PreferenceManager._internal();

  init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  bool get isFirstTimeLaunch {
    return _prefs.getBool('isFirstTimeLaunch') ?? true;
  }

  set isFirstTimeLaunch(bool value) {
    _prefs.setBool('isFirstTimeLaunch', value);
  }

  bool get isLanguageSelected {
    return _prefs.getBool('isLanguageSelected') ?? false;
  }

  set isLanguageSelected(bool value) {
    _prefs.setBool('isLanguageSelected', value);
  }

  bool get isDisclaimerAccepted {
    return _prefs.getBool('isDisclaimerAccepted') ?? false;
  }

  set isDisclaimerAccepted(bool value) {
    _prefs.setBool('isDisclaimerAccepted', value);
  }
}