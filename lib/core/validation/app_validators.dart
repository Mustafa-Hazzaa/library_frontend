import 'package:flutter/widgets.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../widgets/l10n.dart';

class AppValidators {
  static String? Function(String?) fullName(BuildContext context) {
    final l10n = context.l10n;

    return FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: l10n.validationRequired),
      FormBuilderValidators.maxLength(
        50,
        errorText: l10n.validationMaxLength(50),
      ),
      FormBuilderValidators.match(
        RegExp(r'^[a-zA-Z\u0600-\u06FF\s]+$'),
        errorText: l10n.validationNameLetters,
      ),
    ]);
  }

  static String? Function(String?) email(BuildContext context) {
    final l10n = context.l10n;

    return FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: l10n.validationRequired),
      FormBuilderValidators.email(errorText: l10n.validationEmail),
      FormBuilderValidators.maxLength(
        255,
        errorText: l10n.validationMaxLength(255),
      ),
    ]);
  }

  static String? Function(String?) password(BuildContext context) {
    final l10n = context.l10n;

    return FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: l10n.validationRequired),
      FormBuilderValidators.minLength(8, errorText: l10n.authErrorWeakPassword),
      FormBuilderValidators.match(
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^\w\s]).+$'),
        errorText: l10n.validationPasswordStrength,
      ),
    ]);
  }

  static String? Function(String?) phoneNumber(BuildContext context) {
    final l10n = context.l10n;

    return FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: l10n.validationRequired),
      FormBuilderValidators.maxLength(
        15,
        errorText: l10n.validationMaxLength(15),
      ),
      FormBuilderValidators.match(
        RegExp(r'^09\d{8}$'),
        errorText: l10n.validationPhone,
      ),
    ]);
  }

  static String? Function(String?) address(BuildContext context) {
    return FormBuilderValidators.maxLength(
      255,
      errorText: context.l10n.validationMaxLength(255),
      checkNullOrEmpty: false,
    );
  }

  static String? Function(String?) confirmPassword(
    BuildContext context,
    String password,
  ) {
    final l10n = context.l10n;

    return FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: l10n.validationRequired),
      (value) {
        if (value != password) {
          return l10n.validationPasswordMismatch;
        }
        return null;
      },
    ]);
  }

  static String? Function(DateTime?) birthDate(BuildContext context) {
    final l10n = context.l10n;

    return (value) {
      if (value == null) {
        return l10n.validationBirthDate;
      }
      return null;
    };
  }
}
