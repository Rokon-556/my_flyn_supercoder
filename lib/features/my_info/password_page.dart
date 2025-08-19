import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/app_theme.dart';
import '../../core/widgets/sticky_bottom_button.dart';
import 'password_controller.dart';

class PasswordPage extends GetView<PasswordController> {
  const PasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('비밀번호 설정'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: constraints.maxWidth > 600 ? 32 : 16,
              vertical: AppTheme.spacing16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildNewPasswordField(),
                const SizedBox(height: AppTheme.spacing16),
                _buildConfirmPasswordField(),
                const SizedBox(height: AppTheme.spacing16),
                _buildPasswordRules(),
                const SizedBox(height: 80), // Space for bottom button
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Obx(() => StickyBottomButton(
            label: '완료',
            enabled: controller.formValid.value,
            onPressed: controller.savePassword,
          )),
    );
  }

  Widget _buildNewPasswordField() {
    return Obx(() => TextFormField(
          controller: controller.newPasswordController,
          decoration: InputDecoration(
            labelText: '새 비밀번호',
            hintText: '새 비밀번호를 입력하세요',
            errorText: controller.newPasswordError.value.isEmpty ? null : controller.newPasswordError.value,
          ),
          obscureText: true,
        ));
  }

  Widget _buildConfirmPasswordField() {
    return Obx(() => TextFormField(
          controller: controller.confirmPasswordController,
          decoration: InputDecoration(
            labelText: '비밀번호 확인',
            hintText: '비밀번호를 다시 입력하세요',
            errorText: controller.confirmPasswordError.value.isEmpty ? null : controller.confirmPasswordError.value,
          ),
          obscureText: true,
        ));
  }

  Widget _buildPasswordRules() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(AppTheme.radius8),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '비밀번호 규칙',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: AppTheme.spacing8),
          Text('• 8-16자의 영문, 숫자, 특수문자를 포함해야 합니다.'),
          Text('• 연속된 숫자나 문자는 사용할 수 없습니다.'),
          Text('• 이전에 사용한 비밀번호는 사용할 수 없습니다.'),
        ],
      ),
    );
  }
}