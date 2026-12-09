import 'package:flutter/material.dart';
import 'package:formdev/apps/config/route_name.dart';
import 'package:formdev/apps/controller/theme_controller.dart';
import 'package:formdev/core/utils/preference.dart';
import 'package:get/get.dart';

class MainMenuController extends GetxController {
  RxBool isDarkTheme = false.obs;

  @override
  onInit() async {
    await onLoadTheme();
    super.onInit();
  }

  void onClickUuid() {
    Get.toNamed(RouteName.genUuid);
  }

  void onClickLorem() {
    Get.toNamed(RouteName.genLoremIpsum);
  }

  void onClickNano() {
    Get.toNamed(RouteName.genNanoId);
  }

  void onClickBase64Text() {
    Get.toNamed(RouteName.base64Text);
  }

  void onCliCkHashGenerator() {
    Get.toNamed(RouteName.hashGenerator);
  }

  void onClickChecksum() {
    Get.toNamed(RouteName.checksum);
  }

  void onClickPasswordGenerator() {
    Get.toNamed(RouteName.genPassword);
  }

  void onClickQrGenerator() {
    Get.toNamed(RouteName.genQR);
  }

  void onClickBase64Image() {
    Get.toNamed(RouteName.base64Image);
  }

  void onClickConverter() {
    Get.toNamed(RouteName.converter);
  }

  void onClickMarkdownViewer() {
    Get.toNamed(RouteName.markdownview);
  }

  Future<void> onLoadTheme() async {
    Preference preference = Preference();

    ThemeMode theme = await preference.getThemeDefault();
    if (theme == ThemeMode.dark || theme == ThemeMode.system) {
      isDarkTheme.value = true;
    } else {
      isDarkTheme.value = false;
    }
  }

  Future<void> onClickChangeTheme(bool isDark) async {
    ThemeController themeController = ThemeController();
    if (isDark) {
      themeController.setThemeMode(ThemeMode.dark);
    } else {
      themeController.setThemeMode(ThemeMode.light);
    }

    isDarkTheme.value = isDark;
  }
}
