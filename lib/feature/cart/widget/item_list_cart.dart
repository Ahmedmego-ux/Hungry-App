import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/feature/cart/widget/custome_butome.dart';
import 'package:mungry_app/feature/cart/widget/custome_icon.dart';
import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';

class ItemListCart extends StatefulWidget {
  const ItemListCart({super.key});

  @override
  State<ItemListCart> createState() => _ItemListCartState();
}

class _ItemListCartState extends State<ItemListCart> {
   int numberitem=1;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
      child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)
          ),
          
          elevation: 4,
          shadowColor: Colors.grey.shade300,
           child: Padding(
             padding: const EdgeInsets.all(16),
             child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceAround,
               children: [
                 Column( 
                   crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 Center(child: Image.asset('assets/images/e2fc379b8bc1ce4e56845fb6c9ad32c843fa3aa7.png',height: 121,width: 120,)),
                 Gap(8),
                 Text('Hamburger',style: TextStyle(color: Color(0xff3C2F2F),fontSize: 18,fontFamily: 'Roboto',fontWeight: FontWeight.w600),),
                 Text('Veggie Burger',style: TextStyle(color: Color(0xff3C2F2F),fontSize: 18,fontFamily: 'Roboto',fontWeight: FontWeight.w400)),
                 ]),
              
               Column(
                 
                 children: [
                   Gap(30),
                   Row(
                     children: [
                      CustomeIcon(ontap:() {setState(() {
                        if(numberitem!=1){
                         numberitem--;
                        }
                      });}, icon: Icons.remove),
                      Gap(10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: CustomeText(text: '$numberitem',textStyle:TextStyle(color: maincolor),),
                      ),
                         Gap(10),
                       CustomeIcon(ontap:() {setState(() {
                        numberitem++;
                      });}, icon: Icons.add),
             
             
                     ],
                     
                   ),
                   Gap(40),
                   CustomeButome(text: 'Remove',)
                 ],
               )
               ]
             ),
           ),
         ),
    );
  }
}

