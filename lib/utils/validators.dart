class Validators {
  static bool isValidEmail(String email) {
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegExp.hasMatch(email);
  }

  static bool isValidPhone(String phone) {
    // Check if the phone number matches the format 000-0000-0000
    final phoneRegExp = RegExp(r'^\d{3}-\d{4}-\d{4}$');
    return phoneRegExp.hasMatch(phone);
  }

  static bool isValidPassword(String password) {
    // Password must be 8-16 characters and include letters, numbers, and special characters
    final passwordRegExp = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,16}$');
    return passwordRegExp.hasMatch(password);
  }
}