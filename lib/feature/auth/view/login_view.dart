import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/core/constans/app_strings.dart';

import 'package:mungry_app/feature/auth/widgets/custom_textfiled.dart';


class LoginView extends StatefulWidget {
   LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
bool isActive=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: maincolor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(200),
           Center(child: SvgPicture.asset('assets/images/Hungry_.svg')),
           Gap(80),
           Text('Login',style: TextStyle(fontSize: 30,color: Colors.white,fontFamily: fontFamily),),
            Gap(30),
           Custome_Textfield(hintText: 'E-mail', prefixIcon: Icon(Icons.email),),
           Gap(40),
           Custome_Textfield(hintText: 'Password', prefixIcon: Icon(Icons.remove_red_eye_outlined)),
           Gap(60),
           Container(
            height: MediaQuery.heightOf(context)*0.07,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white
            ),
            child: Center(child: Text('Login',style: TextStyle(fontSize: 30,color: maincolor,fontFamily:fontFamily ),)),
           ),
           Gap(20),
           GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            onTapDown: (_) => setState(() => isActive = true),
            onTapCancel: () => setState(() => isActive = false),
            onTapUp: (_) => setState(() => isActive = false),
            child: Text('already have account? sing up',
            style: TextStyle(fontSize: 20,
            color:isActive==true?Colors.lightBlueAccent: Colors.white,fontFamily: fontFamily,
            decoration: isActive? TextDecoration.underline : TextDecoration.none,
            ),))
           
          ],
        ),
      ),
    );
  }
}

