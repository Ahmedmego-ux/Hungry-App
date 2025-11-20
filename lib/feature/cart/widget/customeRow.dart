import 'package:flutter/material.dart';
import 'package:mungry_app/core/constans/app_colors.dart';

import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';

class CustomeRow extends StatelessWidget {
  const CustomeRow({
    super.key, required this.text, required this.screan, this.total,
  });
final String text;
final Widget screan;
final double? total;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: CustomeText(text: 'Total',textStyle: TextStyle(color: maincolor),)
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: CustomeText(text: '${total??4.3}\$',textStyle: TextStyle(color: maincolor),)
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>screan));
            },
            child: Container(
              height: 70,
              width: 200,
              decoration: BoxDecoration(
                color: maincolor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: CustomeText(text: text,),
              ),
            ),
          ),
        ),
      ],
    );
  }
}