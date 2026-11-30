import 'package:cinem/coustome_wedgts/custom_text_form_field.dart';
import 'package:cinem/provider/auth_provider/log_in_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController phone = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LogInProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: Colors.white60,
      body: SafeArea(
        child: Form(
          key: formkey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SizedBox(height: 20),
                Center(
                  child: Image.asset(
                    'D:\Fluter\11-29\cinem\lib\images\login.png',
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'LogIn Page',
                  style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),

                CustomTextFormField(
                  controller: name,
                  labule: 'Name',
                  prifex: Icons.person,
                ),
                SizedBox(height: 20),

                CustomTextFormField(
                  controller: email,
                  labule: 'Email',
                  prifex: Icons.email,
                ),
                SizedBox(height: 20),

                CustomTextFormField(
                  controller: phone,
                  labule: 'phone',
                  prifex: Icons.phone_missed_outlined,
                ),
                SizedBox(height: 20),

                CustomTextFormField(
                  controller: password,
                  labule: 'PassWord',
                  prifex: Icons.remove_red_eye,
                  isPassword: true,
                  sufix: Icons.lock_person,
                ),
                SizedBox(height: 20),
                SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff123B63),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () async {
                      if ((formkey.currentState!.validate())) {
                        bool success = await provider.logIn(
                          email: email.text,
                          password: password.text,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(provider.model?.message ?? ''),
                            backgroundColor: success
                                ? Colors.green
                                : Colors.red,
                          ),
                        );
                        if (success) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => Placeholder()),
                          );
                        }
                      }
                    },
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(color: Colors.deepOrange),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
