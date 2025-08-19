import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/app_routes.dart';
import '../../app/app_theme.dart';
import 'my_controller.dart';
import 'widgets/stat_counter.dart';
import 'widgets/setting_tile.dart';

class MyPage extends GetView<MyController> {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MY FLYN'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGreeting(),
            _buildStatsRow(),
            const SizedBox(height: AppTheme.spacing16),
            _buildSettingsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildGreeting() {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacing20),
      child: Obx(() => Text(
            '안녕하세요, ${controller.nickname.value}님',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          )),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Obx(() => Row(
            children: [
              StatCounter(
                label: '신청',
                count: controller.pendingCount.value,
                onTap: () {
                  controller.setSelectedTab(0);
                  Get.toNamed(AppRoutes.campaigns);
                },
                isSelected: controller.selectedTab.value == 0,
              ),
              StatCounter(
                label: '진행중',
                count: controller.inProgressCount.value,
                onTap: () {
                  controller.setSelectedTab(1);
                  Get.toNamed(AppRoutes.campaigns);
                },
                isSelected: controller.selectedTab.value == 1,
              ),
              StatCounter(
                label: '완료',
                count: controller.completedCount.value,
                onTap: () {
                  controller.setSelectedTab(2);
                  Get.toNamed(AppRoutes.campaigns);
                },
                isSelected: controller.selectedTab.value == 2,
              ),
            ],
          )),
    );
  }

  Widget _buildSettingsList() {
    return Column(
      children: [
        SettingTile(
          title: '내 정보',
          onTap: () => Get.toNamed(AppRoutes.my),
        ),
        SettingTile(
          title: '정산내역',
          onTap: () => Get.snackbar('알림', '준비 중인 기능입니다.'),
        ),
        SettingTile(
          title: 'FAQ',
          onTap: () => Get.snackbar('알림', '준비 중인 기능입니다.'),
        ),
        SettingTile(
          title: '약관 및 정책',
          onTap: () => Get.snackbar('알림', '준비 중인 기능입니다.'),
        ),
        SettingTile(
          title: '로그아웃',
          onTap: () => _showLogoutDialog(),
        ),
        SettingTile(
          title: '회원탈퇴',
          onTap: () => _showDeleteAccountDialog(),
          showDivider: false,
          textColor: Colors.red,
        ),
      ],
    );
  }

  void _showLogoutDialog() {
    Get.defaultDialog(
      title: '로그아웃',
      middleText: '정말 로그아웃 하시겠습니까?',
      textConfirm: '확인',
      textCancel: '취소',
      confirmTextColor: Colors.white,
      onConfirm: () {
        Get.back();
        Get.offAllNamed(AppRoutes.splash);
      },
    );
  }

  void _showDeleteAccountDialog() {
    Get.defaultDialog(
      title: '회원탈퇴',
      middleText: '정말 탈퇴 하시겠습니까? 이 작업은 되돌릴 수 없습니다.',
      textConfirm: '확인',
      textCancel: '취소',
      confirmTextColor: Colors.white,
      onConfirm: () {
        Get.back();
        Get.offAllNamed(AppRoutes.splash);
      },
    );
  }
}