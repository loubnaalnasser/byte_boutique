import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// المفضلة محلية لأن الـ API ما فيه مفضلة. منحفظ أرقام المنتجات بس.
class FavoritesStore {
  static const _key = 'favorite_ids';
  static final ids = ValueNotifier<Set<int>>({});
  static Future<void>? _loading;

  static Future<void> load() => _loading ??= _read();

  static Future<void> _read() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      ids.value = (prefs.getStringList(_key) ?? [])
          .map(int.tryParse)
          .whereType<int>()
          .toSet();
    } catch (error) {
      debugPrint('Load favorites failed: ${error.runtimeType}');
      _loading = null;
    }
  }

  static Future<void> toggle(int id) async {
    await load();
    final updated = {...ids.value};
    if (!updated.remove(id)) updated.add(id);
    ids.value = updated;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, [for (final id in updated) '$id']);
    } catch (error) {
      debugPrint('Save favorites failed: ${error.runtimeType}');
    }
  }
}
