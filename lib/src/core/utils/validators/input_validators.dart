class InputValidator {
  // Validates if the email format is correct
  static String? email(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Enter a valid email address';
    }

    return null;
  }

  // Validates if the phone number format is correct (supports international format)
  static String? phone(String? phone) {
    if (phone == null || phone.isEmpty) {
      return 'Phone number is required';
    }

    final phoneRegex = RegExp(r'^\+?[1-9]\d{1,14}$');
    if (!phoneRegex.hasMatch(phone)) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  // Validates if the password meets certain criteria (e.g., minimum length)
  static String? password(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < 8) {
      return 'Password must be at least 8 characters long';
    }

    return null;
  }

  // Validates if the name is not empty and has a minimum length
  static String? name(String? name) {
    if (name == null || name.isEmpty) {
      return 'Name is required';
    }

    if (name.length < 2) {
      return 'Name must be at least 2 characters long';
    }

    return null;
  }

  // Validates if the name is not empty and has a minimum length
  static String? address(String? name) {
    if (name == null || name.isEmpty) {
      return 'Address is required';
    }

    if (name.length < 5) {
      return 'Address must be at least 5 characters long';
    }

    return null;
  }

  // Validates if the name is not empty and has a minimum length
  static String? pin(String? pin) {
    if (pin == null || pin.isEmpty) {
      return 'Pin is required';
    }

    if (pin.length < 6) {
      return 'Pin must be at least 6 characters long';
    }

    return null;
  }

  // Example: Validates if an input is not empty
  static String? required(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Example: Validates if an input is not empty
  static String? ratingReview(String? value, int rating) {
    if (value!.length > 10) {
      return null;
    }
    if (rating < 3) {
      return 'Tell us more about it';
    }
    if (value.isEmpty) {
      return null;
    }
    if (value.length < 5) {
      return 'Please provide a valid review';
    }
    return null;
  }
}
