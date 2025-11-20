import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ItemGradeView extends StatelessWidget {
  const ItemGradeView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.only(left: 10,top: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset('assets/images/e2fc379b8bc1ce4e56845fb6c9ad32c843fa3aa7.png',height: 121,width: 120,)),
            Gap(8),
            Text('Hamburger',style: TextStyle(color: Color(0xff3C2F2F),fontSize: 18,fontFamily: 'Roboto',fontWeight: FontWeight.w600),),
            Text('Veggie Burger',style: TextStyle(color: Color(0xff3C2F2F),fontSize: 18,fontFamily: 'Roboto',fontWeight: FontWeight.w400)),
            Gap(5),
            Row(children: [
              Text('4.5',style: TextStyle(color: Color(0xff3C2F2F), fontSize: 18,fontFamily: 'Roboto',fontWeight: FontWeight.w500)),
              Gap(5),
              Icon(CupertinoIcons.star_fill,color: Colors.amber,)
            ],)
                     
                     
          ],
        ),
      ),
    );
  }
}

