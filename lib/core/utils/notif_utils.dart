import 'package:flutter/widgets.dart';
import 'package:toastification/toastification.dart';

class NotifUtils {
  static void showToast(String message, {ToastificationType type = ToastificationType.success}) {
    toastification.show(
      title: Text(message),
      autoCloseDuration: Duration(seconds: 3),
      type: type,
      showProgressBar: true,
      style: ToastificationStyle.flatColored,
    );
  }
}
