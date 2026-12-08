import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class Base64ImageController extends GetxController {
  TextEditingController txtHasil = TextEditingController();

  PlatformFile? _selectedFile;
  Rx<Uint8List?> image = Rx<Uint8List?>(null);

  String base64codec = "";

  Future<void> onClickPilihFile() async {
    final filePicker = await FilePicker.pickFile(type: FileType.image);
    if (filePicker == null) return;

    _selectedFile = filePicker;
    image.value = await _selectedFile?.readAsBytes();
    await _prosesEncoder();
  }

  Future<void> _prosesEncoder() async {
    String result = "";

    result = Base64Encoder().convert(image.value!);
    String extension = _selectedFile?.extension?.toLowerCase() ?? "jpeg";
    String mimeType = _getMimeType(extension);
    txtHasil.text = "data:$mimeType;base64,$result";
  }

  void prosesDecoder(String decodeText) {
    String baseImage = "";
    if (decodeText.contains(';base64,')) {
      baseImage = decodeText.split(';base64,').last;
    }

    try {
      Uint8List imageBytes = Base64Decoder().convert(baseImage);
      if (imageBytes.isEmpty) return;
      image.value = imageBytes;
    } catch (e) {
      return;
    }
  }

  void onClickBack() {
    Get.back();
  }

  String _getMimeType(String extension) {
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      default:
        return 'image/jpeg';
    }
  }
}
