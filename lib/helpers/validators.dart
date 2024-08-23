String? emailValidator(value) {
  if (value != null) {
    if (value!.isEmpty) {
      return 'Email is required';
    } else if (!RegExp(
            r'^[\w-]+(\.[\w-]+)*@[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)*(\.[a-zA-Z]{2,})$')
        .hasMatch(value)) {
      return 'Invalid email';
    }
    return null;
  }
  return value;
}

String? passwordValidator(String? value) {
  if (value != null) {
    if (value.isEmpty) {
      return 'Please enter your password';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }
  return value;
}

String? phoneValidator(String? value) {
  if (value != null) {
    if (value.isEmpty) {
      return 'Phone is required';
    } else if (value.length < 11) {
      return 'Invalid phone number';
    }
    return null;
  }
  return value;
}
