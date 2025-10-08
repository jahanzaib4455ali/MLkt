import 'package:hive/hive.dart';
import '../model/text_item.dart';

class HiveService {
  static final _box = Hive.box('texts');

  static List<TextItem> getAllTexts() {
    return _box.values
        .map((e) => TextItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  static void addText(TextItem item) {
    _box.add(item.toJson());
  }

  static void deleteText(int index) {
    _box.deleteAt(index);
  }
}
