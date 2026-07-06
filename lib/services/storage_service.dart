import 'package:hive/hive.dart';

class StorageService {
  static final Box _box = Hive.box('untiling');

  /// 저장
  static Future<void> save(String key, dynamic value) async {
    await _box.put(key, value);
  }

  /// 불러오기
  static T? load<T>(String key) {
    return _box.get(key);
  }

  /// 삭제
  static Future<void> remove(String key) async {
    await _box.delete(key);
  }

  /// 전체 삭제
  static Future<void> clear() async {
    await _box.clear();
  }
}