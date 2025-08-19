import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../utils/validators.dart';

class BasicInfoController extends GetxController {
  final storage = GetStorage();
  
  // Form controllers
  final TextEditingController idController = TextEditingController(text: 'user123');
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nicknameController = TextEditingController();
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController portfolioLinkController = TextEditingController();
  final RxString selectedFile = ''.obs;
  
  // Form validation
  final RxString emailError = ''.obs;
  final RxString phoneError = ''.obs;
  final RxString nicknameError = ''.obs;
  final RxString instagramError = ''.obs;
  final RxBool isPhoneVerified = false.obs;
  final RxBool formValid = false.obs;
  
  // Phone mask formatter
  final phoneMaskFormatter = MaskTextInputFormatter(
    mask: '###-####-####',
    filter: {'#': RegExp(r'[0-9]')},
  );
  
  @override
  void onInit() {
    super.onInit();
    _loadUserData();
    _setupListeners();
  }
  
  void _loadUserData() {
    final savedEmail = storage.read<String>('email');
    final savedNickname = storage.read<String>('nickname');
    final savedPhone = storage.read<String>('phone');
    final savedInstagram = storage.read<String>('instagram');
    final savedPortfolioLink = storage.read<String>('portfolioLink');
    
    if (savedEmail != null) emailController.text = savedEmail;
    if (savedNickname != null) nicknameController.text = savedNickname;
    if (savedPhone != null) phoneController.text = savedPhone;
    if (savedInstagram != null) instagramController.text = savedInstagram;
    if (savedPortfolioLink != null) portfolioLinkController.text = savedPortfolioLink;
  }
  
  void _setupListeners() {
    emailController.addListener(_validateForm);
    phoneController.addListener(_validateForm);
    nicknameController.addListener(_validateForm);
    instagramController.addListener(_validateForm);
    portfolioLinkController.addListener(_validateForm);
  }
  
  void _validateForm() {
    // Validate email
    if (emailController.text.isNotEmpty && !Validators.isValidEmail(emailController.text)) {
      emailError.value = '유효한 이메일 주소를 입력해주세요.';
    } else {
      emailError.value = '';
    }
    
    // Validate phone
    if (phoneController.text.isNotEmpty && !Validators.isValidPhone(phoneController.text)) {
      phoneError.value = '유효한 전화번호를 입력해주세요.';
    } else {
      phoneError.value = '';
    }
    
    // Validate nickname
    if (nicknameController.text.isEmpty) {
      nicknameError.value = '닉네임을 입력해주세요.';
    } else {
      nicknameError.value = '';
    }
    
    // Check if form is valid
    formValid.value = emailError.isEmpty && 
                      phoneError.isEmpty && 
                      nicknameError.isEmpty && 
                      emailController.text.isNotEmpty && 
                      phoneController.text.isNotEmpty && 
                      nicknameController.text.isNotEmpty && 
                      isPhoneVerified.value;
  }
  
  void verifyPhone() {
    if (phoneController.text.isEmpty) {
      phoneError.value = '전화번호를 입력해주세요.';
      return;
    }
    
    if (!Validators.isValidPhone(phoneController.text)) {
      phoneError.value = '유효한 전화번호를 입력해주세요.';
      return;
    }
    
    // Mock verification
    isPhoneVerified.value = true;
    Get.snackbar(
      '인증 완료',
      '전화번호가 인증되었습니다.',
      snackPosition: SnackPosition.BOTTOM,
    );
    
    _validateForm();
  }
  
  void selectFile() {
    // Mock file selection
    selectedFile.value = '포트폴리오.pdf';
    Get.snackbar(
      '파일 선택됨',
      '${selectedFile.value} 파일이 선택되었습니다.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
  
  void saveBasicInfo() {
    if (!formValid.value) {
      Get.snackbar(
        '오류',
        '모든 필수 항목을 올바르게 입력해주세요.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
      return;
    }
    
    // Save to storage
    storage.write('email', emailController.text);
    storage.write('nickname', nicknameController.text);
    storage.write('phone', phoneController.text);
    storage.write('instagram', instagramController.text);
    storage.write('portfolioLink', portfolioLinkController.text);
    
    Get.snackbar(
      '저장 완료',
      '기본 정보가 저장되었습니다.',
      snackPosition: SnackPosition.BOTTOM,
    );
    
    Get.back();
  }
  
  @override
  void onClose() {
    emailController.dispose();
    phoneController.dispose();
    nicknameController.dispose();
    instagramController.dispose();
    portfolioLinkController.dispose();
    super.onClose();
  }
}