import 'package:flutter/material.dart';
import 'package:formdev/apps/controller/main_menu_controller.dart';
import 'package:formdev/apps/models/menu_model.dart';
import 'package:formdev/core/widgets/fd_appbar.dart';
import 'package:formdev/core/widgets/fd_main.dart';
import 'package:get/get.dart';

class MainMenu extends GetView<MainMenuController> {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FdAppbar(
        titleBar: FdAppTitle(title: "List of Tools"),
        moreActions: [
          Obx(
            () => Switch(
              value: controller.isDarkTheme.value,
              onChanged: (value) => controller.onClickChangeTheme(value),
              thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
                if (controller.isDarkTheme.value) {
                  return const Icon(Icons.dark_mode, size: 16);
                }
                return const Icon(Icons.light_mode, size: 16);
              }),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final int crossAxisCount;

            if (width >= 1200) {
              crossAxisCount = 6;
            } else if (width >= 800) {
              crossAxisCount = 4;
            } else if (width >= 500) {
              crossAxisCount = 2;
            } else {
              crossAxisCount = 1;
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(width > 800 ? 32 : 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              mainAxisSpacing: 14,
                              crossAxisSpacing: 14,
                              mainAxisExtent: 140,
                            ),
                            itemCount: _menuItems.length,
                            itemBuilder: (context, index) {
                              final menu = _menuItems[index];
                              return MenuCard(
                                label: menu.label,
                                deskripsi: menu.deskripsi,
                                onTap: menu.onTap,
                                icon: menu.icon,
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  List<MenuModel> get _menuItems => [
    MenuModel(
      label: "UUID Generator",
      deskripsi: "Generating a UUID",
      onTap: () => controller.onClickUuid(),
      icon: Icons.interests_outlined,
    ),
    MenuModel(
      label: "Lorem Ipsum",
      deskripsi: "Generating Lorem Ipsum Text",
      onTap: () => controller.onClickLorem(),
      icon: Icons.text_fields,
    ),
    MenuModel(
      label: "Nano ID Generator",
      deskripsi: "Creating a Nano ID",
      onTap: () => controller.onClickNano(),
      icon: Icons.interests_outlined,
    ),
    MenuModel(
      label: "Base64 Text",
      deskripsi: "Encoder/Decoder Base64 Text",
      onTap: () => controller.onClickBase64Text(),
      icon: Icons.text_snippet,
    ),
    MenuModel(
      label: "Hash Generator",
      deskripsi: "Generator Text to Hash",
      onTap: () => controller.onCliCkHashGenerator(),
      icon: Icons.numbers,
    ),
    MenuModel(
      label: "Checksum",
      deskripsi: "Checksum file",
      onTap: () => controller.onClickChecksum(),
      icon: Icons.search,
    ),
    MenuModel(
      label: "Password Generator",
      deskripsi: "Generating a random password",
      onTap: () => controller.onClickPasswordGenerator(),
      icon: Icons.password,
    ),
    MenuModel(
      label: "QR Generator",
      deskripsi: "Creating a QR Code",
      onTap: () => controller.onClickQrGenerator(),
      icon: Icons.qr_code,
    ),
    MenuModel(
      label: "Base64 Image",
      deskripsi: "Encoder/Decoder Base64 Image",
      onTap: () => controller.onClickBase64Image(),
      icon: Icons.image,
    ),
    MenuModel(
      label: "Markdown Viewer",
      deskripsi: "Read markdown file or text",
      onTap: () => controller.onClickMarkdownViewer(),
      icon: Icons.file_open_outlined,
    ),
    MenuModel(
      label: "Converter",
      deskripsi: "Data conversion, length",
      onTap: () => controller.onClickConverter(),
      icon: Icons.change_circle_outlined,
    ),
  ];
}
