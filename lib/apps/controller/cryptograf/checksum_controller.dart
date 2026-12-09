import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:formdev/apps/config/enum.dart';
import 'package:formdev/apps/models/dropdown_model.dart';
import 'package:formdev/core/utils/clip_utils.dart';
import 'package:formdev/core/utils/list_options.dart';
import 'package:formdev/core/utils/notif_utils.dart';
import 'package:get/get.dart';
import 'package:hashlib/hashlib.dart';

class ChecksumController extends GetxController {
  TextEditingController txtHasil = TextEditingController();
  TextEditingController txtCompare = TextEditingController();

  PlatformFile? _selectedFile;

  RxList<DropdownModel> opsiHash = <DropdownModel>[].obs;
  Rx<ModeHash> selectedOpsi = ModeHash.md5.obs;

  @override
  onInit() async {
    await initData();
    super.onInit();
  }

  Future<void> initData() async {
    opsiHash.value = ListOptions.opsiHash();
  }

  Future<void> onChangOpsi(ModeHash value) async {
    selectedOpsi.value = value;
    if (_selectedFile != null) {
      HashDigest hash = await _checkFileSum(_selectedFile!.readAsByteStream());
      txtHasil.text = hash.toString();
    }
  }

  Future<void> onClickPilihFile() async {
    final resultPicker = await FilePicker.pickFile(type: FileType.any);
    if (resultPicker == null) return;

    _selectedFile = resultPicker;
    HashDigest hash = await _checkFileSum(_selectedFile!.readAsByteStream());
    txtHasil.text = hash.toString();
  }

  Future<HashDigest> _checkFileSum(Stream<List<int>> stream) async {
    HashDigest hashValue;
    switch (selectedOpsi.value) {
      case ModeHash.md5:
        hashValue = await md5.bind(stream).first;
        break;
      case ModeHash.sha1:
        hashValue = await sha1.bind(stream).first;
        break;
      case ModeHash.sha256:
        hashValue = await sha256.bind(stream).first;
        break;
      case ModeHash.sha512:
        hashValue = await sha512.bind(stream).first;
        break;
    }

    return hashValue;
  }

  Future<void> onClickCopy() async {
    await ClipUtils.copyText(txtHasil.text);
    NotifUtils.showToast("Copied successfully");
  }

  void onClickBack() {
    Get.back();
  }
}
