import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';

class CustomeSlider extends StatelessWidget {
  const CustomeSlider({super.key, required this.levelspicy, required this.onchange});
final double levelspicy;
final dynamic onchange;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       Text('Spicy',
                          maxLines: 3,style: TextStyle(fontFamily: 'Roboto',fontSize: 18,fontWeight: FontWeight.w600),)
                     ,Slider(
                      padding: EdgeInsets.only(right: 8,top: 8,bottom: 8),
                      value: levelspicy,
                      min: 0,
                      max: 10,
                      activeColor: maincolor,
                      inactiveColor: maincolor,
                      onChanged: onchange
                                
                     ),
                      Row(
                       
                        children: [
                         Text('🥶',style: TextStyle(fontSize: 20),),
                        Spacer(),
                           Text('🌶️',style: TextStyle(fontSize: 20),),

                        ],
                      )
    ],);
  }
}
