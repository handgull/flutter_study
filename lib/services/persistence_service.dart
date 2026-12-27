import 'package:shared_preferences/shared_preferences.dart';

abstract class PersistenceService {
  Future<void> saveStringList(String key, List<String> value);
  List<String>? getStringList(String key);
}

class PersistenceServiceImpl implements PersistenceService {
  const PersistenceServiceImpl(this._preferences);

  final SharedPreferences _preferences;

  @override
  Future<void> saveStringList(String key, List<String> value) async {
    await _preferences.setStringList(key, value);
  }

  @override
  List<String>? getStringList(String key) => _preferences.getStringList(key);
}
