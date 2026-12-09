import 'package:flutter/material.dart';
import 'package:formdev/apps/controller/markdownview_controller.dart';
import 'package:formdev/core/utils/string_utils.dart';
import 'package:formdev/core/widgets/fd_appbar.dart';
import 'package:formdev/core/widgets/fd_form.dart';
import 'package:get/get.dart';
import 'package:markdown_editor_pro/markdown_editor_pro.dart';

class Markdownview extends GetView<MarkdownviewController> {
  const Markdownview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FdAppbar(
        titleBar: FdAppTitle(title: "Markdown Viewer"),
        onBack: IconButton(icon: Icon(Icons.arrow_back_outlined), onPressed: () => controller.onClickBack()),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            spacing: 10,
            children: [
              Card(
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: FdTextForm(
                    labelText: "Path",
                    controller: controller.txtPath,
                    readOnly: true,
                    suffixIcon: Icons.folder_open_outlined,
                    suffixAction: () => controller.onClickOpen(),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Obx(() {
                      if (StringUtils.isNullOrEmpty(controller.outputMd.value)) {
                        return Placeholder();
                      } else {
                        return SingleChildScrollView(child: MarkdownRenderer(data: controller.outputMd.value));
                      }
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
