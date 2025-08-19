import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/app_theme.dart';
import '../../core/widgets/sticky_bottom_button.dart';
import 'basic_info_controller.dart';

class BasicInfoPage extends GetView<BasicInfoController> {
  const BasicInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('기본 정보'),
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
                _buildIdField(),
                const SizedBox(height: AppTheme.spacing16),
                _buildEmailField(),
                const SizedBox(height: AppTheme.spacing16),
                _buildPhoneField(),
                const SizedBox(height: AppTheme.spacing16),
                _buildNicknameField(),
                const SizedBox(height: AppTheme.spacing16),
                _buildInstagramField(),
                const SizedBox(height: AppTheme.spacing16),
                _buildPortfolioLinkField(),
                const SizedBox(height: AppTheme.spacing16),
                _buildFileUploadField(),
                const SizedBox(height: 80), // Space for bottom button
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Obx(() => StickyBottomButton(
            label: '저장하기',
            enabled: controller.formValid.value,
            onPressed: controller.saveBasicInfo,
          )),
    );
  }

  Widget _buildIdField() {
    return TextFormField(
      controller: controller.idController,
      decoration: const InputDecoration(
        labelText: '아이디',
        hintText: '아이디',
        enabled: false,
      ),
      readOnly: true,
    );
  }

  Widget _buildEmailField() {
    return Obx(() => TextFormField(
          controller: controller.emailController,
          decoration: InputDecoration(
            labelText: '이메일',
            hintText: '이메일 주소를 입력하세요',
            errorText: controller.emailError.value.isEmpty ? null : controller.emailError.value,
          ),
          keyboardType: TextInputType.emailAddress,
        ));
  }

  Widget _buildPhoneField() {
    return Obx(() => TextFormField(
          controller: controller.phoneController,
          decoration: InputDecoration(
            labelText: '휴대폰 번호',
            hintText: '000-0000-0000',
            errorText: controller.phoneError.value.isEmpty ? null : controller.phoneError.value,
            suffixIcon: TextButton(
              onPressed: controller.verifyPhone,
              child: Text(
                '인증하기',
                style: TextStyle(
                  color: controller.isPhoneVerified.value ? Colors.green : AppTheme.primaryColor,
                ),
              ),
            ),
          ),
          keyboardType: TextInputType.phone,
          inputFormatters: [controller.phoneMaskFormatter],
        ));
  }

  Widget _buildNicknameField() {
    return Obx(() => TextFormField(
          controller: controller.nicknameController,
          decoration: InputDecoration(
            labelText: '닉네임',
            hintText: '닉네임을 입력하세요',
            errorText: controller.nicknameError.value.isEmpty ? null : controller.nicknameError.value,
          ),
        ));
  }

  Widget _buildInstagramField() {
    return TextFormField(
      controller: controller.instagramController,
      decoration: const InputDecoration(
        labelText: '인스타그램 아이디',
        hintText: '인스타그램 아이디를 입력하세요',
      ),
    );
  }

  Widget _buildPortfolioLinkField() {
    return TextFormField(
      controller: controller.portfolioLinkController,
      decoration: const InputDecoration(
        labelText: '대표 작업 링크',
        hintText: '대표 작업 링크를 입력하세요',
      ),
      keyboardType: TextInputType.url,
    );
  }

  Widget _buildFileUploadField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('포트폴리오'),
        const SizedBox(height: AppTheme.spacing8),
        Row(
          children: [
            Expanded(
              child: Obx(() => Text(
                    controller.selectedFile.value.isEmpty
                        ? '파일을 선택해주세요'
                        : controller.selectedFile.value,
                    style: TextStyle(
                      color: controller.selectedFile.value.isEmpty ? Colors.grey : Colors.black,
                    ),
                  )),
            ),
            OutlinedButton(
              onPressed: controller.selectFile,
              child: const Text('파일 선택'),
            ),
          ],
        ),
      ],
    );
  }
}