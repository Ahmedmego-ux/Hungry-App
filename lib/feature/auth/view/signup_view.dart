import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/core/constans/app_strings.dart';
import 'package:mungry_app/feature/auth/view/login_view.dart';
import 'package:mungry_app/feature/auth/widgets/custom_textfiled.dart';


class SignupView extends StatefulWidget {
   SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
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
           Text('Sign in',style: TextStyle(fontSize: 30,color: Colors.white,fontFamily: fontFamily),),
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
            child: Center(child: Text('Sign in',style: TextStyle(fontSize: 30,color: maincolor,fontFamily:fontFamily ),)),
           ),
           Gap(15),
           MouseRegion(
            onEnter: (event) => setState(() {
              isActive=true;
            }),
            onExit: (event) =>setState(() {
              isActive=false;
            }), 
             child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginView()));
              },
              child: Text('already have account? log in',
              style: TextStyle(fontSize: 20,
              color:isActive==true?Colors.lightBlueAccent: Colors.white,fontFamily: fontFamily,
              decoration: isActive? TextDecoration.underline : TextDecoration.none,
              ),)),
           )
          ],
        ),
      ),
    );
  }
}

