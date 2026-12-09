import 'package:flutter/services.dart';

class ClipUtils {
  static Future<void> copyText(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }
}
