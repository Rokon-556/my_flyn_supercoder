import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/validators.dart';

class PasswordController extends GetxController {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  
  final RxString newPasswordError = ''.obs;
  final RxString confirmPasswordError = ''.obs;
  final RxBool formValid = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    _setupListeners();
  }
  
  void _setupListeners() {
    newPasswordController.addListener(_validateForm);
    confirmPasswordController.addListener(_validateForm);
  }
  
  void _validateForm() {
    // Validate new password
    if (newPasswordController.text.isNotEmpty && !Validators.isValidPassword(newPasswordController.text)) {
      newPasswordError.value = '비밀번호는 8-16자의 영문, 숫자, 특수문자를 포함해야 합니다.';
    } else {
      newPasswordError.value = '';
    }
    
    // Validate confirm password
    if (confirmPasswordController.text.isNotEmpty && 
        confirmPasswordController.text != newPasswordController.text) {
      confirmPasswordError.value = '비밀번호가 일치하지 않습니다.';
    } else {
      confirmPasswordError.value = '';
    }
    
    // Check if form is valid
    formValid.value = newPasswordError.isEmpty && 
                      confirmPasswordError.isEmpty && 
                      newPasswordController.text.isNotEmpty && 
                      confirmPasswordController.text.isNotEmpty;
  }
  
  void savePassword() {
    if (!formValid.value) {
      Get.snackbar(
        '오류',
        '모든 필수 항목을 올바르게 입력해주세요.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
      return;
    }
    
    // Mock password save
    Get.snackbar(
      '저장 완료',
      '비밀번호가 변경되었습니다.',
      snackPosition: SnackPosition.BOTTOM,
    );
    
    Get.back();
  }
  
  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}