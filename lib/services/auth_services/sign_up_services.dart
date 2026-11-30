import 'package:cinem/model/auth_model.dart';
import 'package:dio/dio.dart';

class SignUpServices {
  static Dio dio = Dio();
  static String baseUrl = 'https://e-shoppingapi.runasp.net/api';
  static Future<AuthModel> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        '$baseUrl/auth/register',
        data: {
          "name": name,
          "phone": phone,
          "email": email,
          "password": password,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception('dio error is : ${dioError.toString()}');
    } catch (error) {
      throw Exception('other errors is :${error.toString()}');
    }
  }
}
