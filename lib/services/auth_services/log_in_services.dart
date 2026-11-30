import 'package:cinem/model/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LogInServices {
  static Dio dio = Dio();
  static final String baseurl = 'https://e-shoppingapi.runasp.net/api';
  static Future<AuthModel> loginDataw({
    required String email,
    required String pass,
  }) async {
    try {
      Response response = await dio.post(
        '$baseurl/auth/login',
        data: {'email': email, 'password': pass},
      );

      AuthModel authModel = AuthModel.fromJson(response.data);
      SharedPreferences preferences = await SharedPreferences.getInstance();
      await preferences.setString('token', authModel.data!['token']);
      return authModel;
    } on DioException catch (dioError) {
      throw Exception('dio error is :${dioError.toString()}');
    } catch (error) {
      throw Exception('other errors: ${error.toString()}');
    }
  }
}
