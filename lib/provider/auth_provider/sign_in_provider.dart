import 'package:cinem/model/auth_model.dart';
import 'package:cinem/services/auth_services/log_in_services.dart';
import 'package:cinem/services/auth_services/sign_up_services.dart';
import 'package:flutter/material.dart';

class SignInProvider extends ChangeNotifier {
  AuthModel? model;
  Future<bool> logInProvider({
    required String name,
    required String password,
    required String email,
    required String phone,
  }) async {
    final tempmodel = await SignUpServices.signUp(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );

    return tempmodel.status;
  }
}
