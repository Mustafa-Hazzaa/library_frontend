import 'package:form_builder_validators/form_builder_validators.dart';

class AppValidators {
  static String? Function(String?) fullName() {
    return FormBuilderValidators.compose([
      FormBuilderValidators.required(),
      FormBuilderValidators.maxLength(50),
      FormBuilderValidators.match(
        RegExp(r'^[a-zA-Z\u0600-\u06FF\s]+$'),
        errorText: 'Name must contain only letters',
      ),
    ]);
  }

  static String? Function(String?) email() {
    return FormBuilderValidators.compose([
      FormBuilderValidators.required(),
      FormBuilderValidators.email(),
      FormBuilderValidators.maxLength(255),
    ]);
  }

  static String? Function(String?) password() {
    return FormBuilderValidators.compose([
      FormBuilderValidators.required(),
      FormBuilderValidators.minLength(8),
    ]);
  }

  static String? Function(String?) phoneNumber() {
    return FormBuilderValidators.compose([
      FormBuilderValidators.required(),
      FormBuilderValidators.maxLength(15),
      FormBuilderValidators.match(
        RegExp(r'^09\d{8}$'),
        errorText: 'Enter a valid phone number starting with 09',
      ),
    ]);
  }

  static String? Function(String?) address() {
    return FormBuilderValidators.maxLength(255);
  }

  static String? Function(String?) confirmPassword(String password) {
    return FormBuilderValidators.compose([
      FormBuilderValidators.required(),
      (value) {
        if (value != password) {
          return 'Passwords do not match';
        }

        return null;
      },
    ]);
  }

  static String? Function(DateTime?) birthDate() {
    return (value) {
      if (value == null) {
        return 'Birth date is required';
      }
      return null;
    };
  }
}
