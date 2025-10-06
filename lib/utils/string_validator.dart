abstract class StringValidator {
  bool isValid(String value);
}

class RegexValidator extends StringValidator {
  final RegExp regex;

  RegexValidator(this.regex);

  @override
  bool isValid(String value) {
    if (regex.hasMatch(value)) {
      return true;
    }
    return false;
  }
}

class EmailValidator extends RegexValidator {
  EmailValidator()
      : super(RegExp(
            r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$"));
}

class PasswordValidator extends RegexValidator {
  PasswordValidator()
      : super(RegExp(r"^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$"));
}
