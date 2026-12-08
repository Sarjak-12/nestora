enum ResetStep { email, code, newPassword }

class ResetPasswordModel {
  String email = '';
  String code = '';
  ResetStep step = ResetStep.email;
}