import 'package:flutter/material.dart';
import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';

class CheckOutwidget extends StatelessWidget {
  const CheckOutwidget({
    super.key, required this.Title, required this.price, this.color, this.fontSize,
  });
final String Title;
final double price;
final Color? color;
final double? fontSize;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomeText(text: Title,textStyle: TextStyle(color:color?? Color(0xff7D7D7D),fontSize:fontSize?? 18),),
          CustomeText(text: '$price\$',textStyle: TextStyle(color:color?? Color(0xff7D7D7D),fontSize:fontSize?? 18)),
      
        ],
      ),
    );
  }
}