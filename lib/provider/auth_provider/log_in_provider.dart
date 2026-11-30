import 'package:cinem/model/auth_model.dart';
import 'package:cinem/services/auth_services/log_in_services.dart';
import 'package:flutter/material.dart';

class LogInProvider extends ChangeNotifier {
  AuthModel? model;
  Future<bool> logIn({required String email, required String password}) async {
    final tempmodel = await LogInServices.loginDataw(
      email: email,
      pass: password,
    );
    model = tempmodel;

    return tempmodel.status;
  }
}
