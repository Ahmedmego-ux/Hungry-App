import 'package:flutter/material.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';

class CustomeButome extends StatelessWidget {
  const CustomeButome({
    super.key, this.width, this.borderRadius, required this.text,
  });
  final String text;
final double? width;
final double? borderRadius;
  @override
  Widget build(BuildContext context) {
    return Container(
      width:width?? MediaQuery.widthOf(context)*0.4,
      height: 50,
      decoration: BoxDecoration(
        color: maincolor,
        borderRadius: BorderRadius.circular(borderRadius??32)
      ),
      child: Center(child: CustomeText(text: text),),
    );
  }
}