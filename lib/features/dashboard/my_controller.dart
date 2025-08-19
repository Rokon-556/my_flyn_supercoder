import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class MyController extends GetxController {
  final storage = GetStorage();
  final RxString nickname = '홍길동'.obs;
  final RxInt pendingCount = 2.obs;
  final RxInt inProgressCount = 3.obs;
  final RxInt completedCount = 5.obs;
  final RxInt selectedTab = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  void _loadUserData() {
    final savedNickname = storage.read<String>('nickname');
    if (savedNickname != null && savedNickname.isNotEmpty) {
      nickname.value = savedNickname;
    }
  }

  void setSelectedTab(int index) {
    selectedTab.value = index;
  }
}