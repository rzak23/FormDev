import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MarkdownviewController extends GetxController {
  TextEditingController txtPath = TextEditingController();

  RxString outputMd = "".obs;

  void onClickOpen() async {
    PlatformFile? pickFile = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: ['md']);
    if (pickFile == null) return;

    txtPath.text = pickFile.path!;
    final Stream<Uint8List> stream = pickFile.readAsByteStream();
    outputMd.value = await utf8.decodeStream(stream);
  }

  void onClickBack() => Get.back();
}
