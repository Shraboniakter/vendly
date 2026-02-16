// core/utils/validation_manager.dart

class ValidationManager {
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Full name is required";
    }
    // if (value.length < 3) {
    //   return "Name must be at least 3 characters";
    // }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    // ignore: deprecated_member_use
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return "Invalid email format";
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 8) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? password,
    String? confirmPassword,
  ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return "Confirm password is required";
    }
    if (password != confirmPassword) {
      return "Passwords do not match";
    }
    return null;
  }

  // mask email
  static String maskEmail(String email) {
    if (email.isEmpty || !email.contains('@')) return email;

    final parts = email.split('@');
    final name = parts[0];
    final domain = parts[1];

    if (name.length <= 2) {
      return "${name[0]}***@$domain";
    }

    final maskedName = name.replaceRange(
      2,
      name.length - 1,
      '*' * (name.length - 3),
    );
    return "$maskedName@$domain";
  }
}
