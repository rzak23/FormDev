import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:formdev/core/utils/clip_utils.dart';
import 'package:formdev/core/utils/notif_utils.dart';
import 'package:get/get.dart';

class Base64TextController extends GetxController {
  TextEditingController txtInput = TextEditingController();
  TextEditingController txtHasil = TextEditingController();

  RxString mode = "Encoder".obs;
  RxBool isEncoder = true.obs;

  String input = "";

  void onChangeMode(bool value) {
    isEncoder.value = value;
    mode.value = value ? "Encoder" : "Decoder";
    txtInput.text = "";
    txtHasil.text = "";
  }

  void onClickProses() {
    String result;
    if (isEncoder.value) {
      result = Base64Encoder().convert(input.codeUnits);
    } else {
      List<int> decodeBytes = Base64Decoder().convert(input);
      result = String.fromCharCodes(decodeBytes);
    }

    txtHasil.text = result.toString();
  }

  void onClickCopy() async {
    await ClipUtils.copyText(txtHasil.text);
    NotifUtils.showToast("Copied successfully");
  }

  void onClickBack() {
    Get.back();
  }
}
