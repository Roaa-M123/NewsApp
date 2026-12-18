enum AuthValidationError {
  nameRequired,
  nameTooShort,
  emailRequired,
  emailInvalid,
  passwordRequired,
  passwordWeak,
  confirmRequired,
  passwordsMismatch,
}

/// Returns an [AuthValidationError] (or null when valid).
/// The screens turn the error into a translated message.
class AuthValidator {
  // Password: at least 8 characters, including uppercase,
  // lowercase, number, and special character.
  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$',
  );

  static final RegExp _emailRegex = RegExp(
    r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$',
  );

  static AuthValidationError? validateName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return AuthValidationError.nameRequired;
    }
    if (name.trim().length < 2) return AuthValidationError.nameTooShort;
    return null;
  }

  static AuthValidationError? validateEmail(String? email) {
    if (email == null || email.trim().isEmpty) {
      return AuthValidationError.emailRequired;
    }
    if (!_emailRegex.hasMatch(email.trim())) {
      return AuthValidationError.emailInvalid;
    }
    return null;
  }

  static AuthValidationError? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return AuthValidationError.passwordRequired;
    }
    if (!_passwordRegex.hasMatch(password)) {
      return AuthValidationError.passwordWeak;
    }
    return null;
  }

  static AuthValidationError? validateConfirmPassword(
      String? confirmPassword,
      String? password,
      ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return AuthValidationError.confirmRequired;
    }
    if (confirmPassword != password) return AuthValidationError.passwordsMismatch;
    return null;
  }
}
