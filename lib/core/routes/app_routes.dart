import 'package:formdev/apps/config/route_name.dart';
import 'package:formdev/core/bindings/app_bindings.dart';
import 'package:formdev/core/routes/cryptograf_routes.dart';
import 'package:formdev/core/routes/encoder_routes.dart';
import 'package:formdev/core/routes/generator_routes.dart';
import 'package:formdev/views/converter.dart';
import 'package:formdev/views/main_menu.dart';
import 'package:formdev/views/markdownview.dart';
import 'package:formdev/views/splashscreen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static String initial = RouteName.splashscreen;
  static final pages = <GetPage>[
    GetPage(name: RouteName.splashscreen, page: () => Splashscreen(), binding: SplashscreenBinding()),
    GetPage(name: RouteName.mainMenu, page: () => const MainMenu(), binding: MainMenuBinding()),
    GetPage(name: RouteName.converter, page: () => const Converter(), binding: ConverterBinding()),
    GetPage(name: RouteName.markdownview, page: () => const Markdownview(), binding: MarkdownViewBinding()),
    ...GeneratorRoutes.pages,
    ...EncoderRoutes.pages,
    ...CryptografRoutes.pages,
  ];
}
