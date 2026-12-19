import 'package:flutter/material.dart';

import 'package:mungry_app/core/constans/app_colors.dart';

import 'package:mungry_app/feature/cart/widget/custome_butome.dart';
import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';

class ItemOrderHistory extends StatelessWidget {
  const ItemOrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15,),
      child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)
          ),
          
          elevation: 6,
          shadowColor: Colors.grey.shade300,
           child: Column(
             children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                 children: [
                   Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                     child: Column( 
                       crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                     Center(child: Image.asset('assets/images/e2fc379b8bc1ce4e56845fb6c9ad32c843fa3aa7.png',height: 121,width: 120,)),
                     
                     
                     ]),
                   ),
                
                 Column(
                   mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                    CustomeText(text:'Hamburger',textStyle: TextStyle(color: maincolor), ),
                    CustomeText(text:'Veggie Burger',textStyle: TextStyle(color: maincolor), ),
                     CustomeText(text:'Qty : 3' ,textStyle: TextStyle(color: maincolor),),
                      CustomeText(text:'Price : 20\$' ,textStyle: TextStyle(color: maincolor),),
                   ],
                 )
                 ]
               ),
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: CustomeButome(width: double.infinity,borderRadius: 16, text: 'Re-Order',),
               )
             ],
           ),
         ),
    );
  }
}
