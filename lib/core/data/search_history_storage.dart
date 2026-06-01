import 'package:shared_preferences/shared_preferences.dart';

class SearchHistoryStorage {
  static const _key = 'nirmaan_recent_searches';
  static const _maxItems = 10;

  Future<List<String>> loadRecent() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  Future<void> addRecent(String query) async {
    final trimmed = query.trim();
    if (trimmed.length < 2) return;

    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(_key) ?? [];
    final updated = [
      trimmed,
      ...current.where((e) => e.toLowerCase() != trimmed.toLowerCase()),
    ].take(_maxItems).toList();

    await prefs.setStringList(_key, updated);
  }

  Future<void> clearRecent() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  Future<void> removeRecent(String query) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(_key) ?? [];
    current.removeWhere((e) => e.toLowerCase() == query.toLowerCase());
    await prefs.setStringList(_key, current);
  }
}
