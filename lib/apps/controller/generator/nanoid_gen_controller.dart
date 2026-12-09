import 'package:flutter/material.dart';
import 'package:formdev/apps/models/dropdown_model.dart';
import 'package:formdev/core/utils/clip_utils.dart';
import 'package:formdev/core/utils/list_options.dart';
import 'package:formdev/core/utils/notif_utils.dart';
import 'package:get/get.dart';
import 'package:nanoid2/nanoid2.dart';

class NanoidGenController extends GetxController {
  RxList<DropdownModel> listOpsi = <DropdownModel>[].obs;

  TextEditingController txtPanjangChar = TextEditingController();
  TextEditingController txtHasil = TextEditingController();

  RxString selectedOpsi = Alphabet.alphanumeric.obs;
  RxInt panjangChar = 16.obs;

  @override
  onInit() async {
    await initData();
    super.onInit();
  }

  Future<void> initData() async {
    listOpsi.value = ListOptions.opsiNanoId();
    onChangeOpsi(selectedOpsi.value);

    txtPanjangChar.text = panjangChar.value.toString();
  }

  void onChangeOpsi(String value) {
    selectedOpsi.value = value;
  }

  void onClickGenerate() {
    String nanoid = _generateNano();
    txtHasil.text = nanoid;
  }

  String _generateNano() {
    String id = nanoid(alphabet: selectedOpsi.value, length: panjangChar.value);
    return id;
  }

  void onClickCopy() async {
    await ClipUtils.copyText(txtHasil.text);
    NotifUtils.showToast("Copied successfully");
  }

  void onClickBack() {
    Get.back();
  }
}
