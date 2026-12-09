import 'package:flutter/material.dart';
import 'package:formdev/core/utils/clip_utils.dart';
import 'package:formdev/core/utils/notif_utils.dart';
import 'package:get/get.dart';
import 'package:hashlib/hashlib.dart';
import 'package:toastification/toastification.dart';

class HashGeneratorController extends GetxController {
  TextEditingController txtInput = TextEditingController();
  TextEditingController txtHasilMD5 = TextEditingController();
  TextEditingController txtHasilSHA1 = TextEditingController();
  TextEditingController txtHasilSHA256 = TextEditingController();
  TextEditingController txtHasilSHA512 = TextEditingController();

  String input = "";

  Future<void> onClickHash() async {
    Map<String, HashDigest> hashValue = _generateHash();

    txtHasilMD5.text = hashValue["md5"].toString();
    txtHasilSHA1.text = hashValue["sha1"].toString();
    txtHasilSHA256.text = hashValue["sha256"].toString();
    txtHasilSHA512.text = hashValue["sha512"].toString();
  }

  Map<String, HashDigest> _generateHash() {
    Map<String, HashDigest> data;

    data = {
      "md5": md5.string(input),
      "sha1": sha1.string(input),
      "sha256": sha256.string(input),
      "sha512": sha512.string(input),
    };
    return data;
  }

  void onClickCopy({String tipe = "md5"}) async {
    String message = "";
    switch (tipe) {
      case "md5":
        message = txtHasilMD5.text;
        break;
      case "sha1":
        message = txtHasilSHA1.text;
        break;
      case "sha256":
        message = txtHasilSHA256.text;
        break;
      case "sha512":
        message = txtHasilSHA512.text;
        break;
      default:
        message = "error";
    }

    if (message == "error") {
      NotifUtils.showToast("Tipe hash tidak didukung", type: ToastificationType.error);
      return;
    }

    await ClipUtils.copyText(message);
    NotifUtils.showToast("Copied successfully");
  }

  void onClickBack() {
    Get.back();
  }
}
