import 'package:get/get.dart';

import '../features/splash/splash_page.dart';
import '../features/dashboard/my_page.dart';
import '../features/campaigns/campaigns_page.dart';
import '../features/my_info/my_info_page.dart';
import '../features/my_info/basic_info_page.dart';
import '../features/my_info/password_page.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const MyPage(),
    ),
    GetPage(
      name: AppRoutes.campaigns,
      page: () => const CampaignsPage(),
    ),
    GetPage(
      name: AppRoutes.my,
      page: () => const MyInfoPage(),
    ),
    GetPage(
      name: AppRoutes.myBasic,
      page: () => const BasicInfoPage(),
    ),
    GetPage(
      name: AppRoutes.myPassword,
      page: () => const PasswordPage(),
    ),
  ];
}