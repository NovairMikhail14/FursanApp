class DValidator {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    // Regular expression for email validation
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegExp.hasMatch(value)) {
      return 'Invalid email address.';
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    // Check for minimum password length
    if (value.length < 6) {
      return 'Password must be at least 6 characters long.';
    }

    // Check for uppercase letters
    if (value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }

    // Check for number
    if (value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number.';
    }

    // Check for specific characters
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one specific characters.';
    }

    return null;
  }

  static String? validatePhoneNumber(String? phoneNumber, String? countryCode) {
    if (phoneNumber == null || phoneNumber.isEmpty) {
      return 'Phone number is required';
    }
    if ((countryCode == '+20' || countryCode == '+966') && phoneNumber.length != 10) {
    return 'You must fill in ten numbers';
  }
    // Regular expression for phone number validation (assuming a 10-digits US phone number format)
    final phoneRegExp = RegExp(r'^\d{d10}$');
    if (!phoneRegExp.hasMatch(phoneNumber)) {
      return 'Invalid phone number format (10 digits required).';
    }

    return null;
  }

  static String? validateLocation(String? currentLocation) {
    if(currentLocation == 'Loading...') {
      return 'Wait for it to fetch the current location';
    }
    return null;
  }

  static String? validatorUserName(String? userName) {
    if(userName == null || userName.isEmpty) {
      return 'You must fill out this field';
    } else if(userName.length < 2) {
      return 'You must enter a valid username';
    }
    return null;
  }
}