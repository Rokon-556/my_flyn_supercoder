import 'package:get/get.dart';

import '../../features/campaigns/campaigns_controller.dart';
import '../../features/dashboard/my_controller.dart';
import '../../features/my_info/basic_info_controller.dart';
import '../../features/my_info/password_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyController(), fenix: true);
    Get.lazyPut(() => CampaignsController(), fenix: true);
    Get.lazyPut(() => BasicInfoController(), fenix: true);
    Get.lazyPut(() => PasswordController(), fenix: true);
  }
}