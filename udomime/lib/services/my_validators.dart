class MyValidators {
  static String? requiredText(String? value, {String field = 'Ovo polje'}) =>
      value == null || value.trim().isEmpty ? '$field je obavezno.' : null;
  static String? validateName(String? value) {
    final error = requiredText(value, field: 'Ime');
    if (error != null) return error;
    return value!.trim().length < 2 ? 'Ime mora imati najmanje 2 slova.' : null;
  }

  static String? validateEmail(String? value) {
    final error = requiredText(value, field: 'Imejl adresa');
    if (error != null) return error;
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value!.trim())
        ? null
        : 'Unesite ispravnu imejl adresu.';
  }

  static String? validatePassword(String? value) {
    final error = requiredText(value, field: 'Lozinka');
    if (error != null) return error;
    return value!.length >= 8 ? null : 'Lozinka mora imati najmanje 8 znakova.';
  }

  static String? validateRepeatPassword(String? value, String password) =>
      value != password ? 'Lozinke se ne podudaraju.' : null;
}
