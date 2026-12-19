import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/core/constans/app_strings.dart';
import 'package:mungry_app/core/network/api_errors.dart';

import 'package:mungry_app/feature/auth/data/auth_repo.dart';

import 'package:mungry_app/feature/auth/widgets/custom_textformfiled.dart';
import 'package:mungry_app/feature/auth/widgets/custome_auth_buttom.dart';

import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';
import 'package:mungry_app/root.dart';

class LoginView extends StatefulWidget {
  LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool isActive = false;
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController Passwordcontroller = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  AuthRepo authRepo = AuthRepo();
  bool _obscureText = true;

  Future<void> login() async {
    try {
      final user = await authRepo.login(
        emailcontroller.text.trim(),
        Passwordcontroller.text.trim(),
      );
      if (user != null) {
        ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Logged in successfully')));
        Navigator.push(context, MaterialPageRoute(builder: (_) => Root()));
      }
    } catch (e) {
      String errormessage = 'Error while logging in';
      if (e is ApiErrors) {
        errormessage = e.message;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errormessage)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Form(
        key: _formkey,
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(150),
              Center(
                child: SvgPicture.asset(
                  'assets/images/Hungry_.svg',
                  color: maincolor,
                  height: 65,
                ),
              ),
              Gap(8),
              Center(
                child: Text(
                  'Welcome back to discover fast food',
                  style: TextStyle(color: maincolor, fontSize: 18),
                ),
              ),
              Gap(40),

              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(64),
                      topRight: Radius.circular(64),
                    ),
                    color: maincolor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Gap(40),
                          Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontFamily: fontFamily,
                            ),
                          ),
                          Gap(30),
                          Custome_Textformfield(
                            hintText: 'E-mail',
                            suffixicon: IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.email),
                            ),
                            controller: emailcontroller,
                            ispassword: false,
                          ),
                          Gap(40),
                          Custome_Textformfield(
                            hintText: 'Password',
                            suffixicon: IconButton(
                              onPressed: () {
                                setState(() {
                                  if (_obscureText == true) {
                                    _obscureText = false;
                                  } else {
                                    _obscureText = true;
                                  }
                                });
                              },
                              icon: Icon(
                                _obscureText
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                            ),
                            controller: Passwordcontroller,
                            ispassword: _obscureText,
                          ),
                          Gap(60),
                          GestureDetector(
                            onTap: ()async {
                              await login();
                            },
                            child: Custome_auth_buttom.CustomeButtom(
                              progres: 'Log In',
                              color: Colors.grey,
                              colortext: Colors.white,
                            ),
                          ),
                          Gap(30),
                          GestureDetector(
                            onTap: () async {
                              await login();
                            },

                            child: Custome_auth_buttom.CustomeButtom(
                              progres: 'Create account',
                            ),
                          ),
                          Gap(30),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => Root()),
                              );
                            },
                            child: CustomeText(text: 'Continue as guest'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
