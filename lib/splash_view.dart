import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/core/constans/app_strings.dart';
import 'package:mungry_app/feature/auth/view/signup_view.dart';


class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  Alignment _alignmenttext = Alignment.centerLeft;
  Alignment _alignmentimage = Alignment.topCenter;

  @override
  void initState() {
    super.initState();
  



    Future.delayed(const Duration(milliseconds: 250), () {
      setState(() {
        _alignmenttext = Alignment.center;
        _alignmentimage = Alignment.center;
      });
    });
   
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>  SignupView()),
      );
    });
 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: maincolor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Gap(280),
            AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              alignment: _alignmenttext,
              child: const Text(
                'Hungry?',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w400,
                  fontSize: 65,
                ),
              ),
            ),
            const Spacer(),
            AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              alignment: _alignmentimage,
              child: Image.asset('assets/images/image_1.png'),
            ),
          ],
        ),
      ),
    );
  }
}
