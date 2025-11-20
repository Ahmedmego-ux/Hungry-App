import 'package:flutter/material.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/core/constans/app_strings.dart';
import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';
import 'package:mungry_app/root.dart';

class GenderPayment extends StatelessWidget {
  const GenderPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(219, 255, 255, 255) ,
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Container(
              width: MediaQuery.widthOf(context)*0.8,
              height: MediaQuery.heightOf(context)*0.4,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16)
              ),
              child: Column(
                
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor: maincolor,
                      child: Icon(Icons.check,color: Colors.white,size: 60,),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: CustomeText(text: 'Success !',textStyle: TextStyle(color: maincolor,fontFamily:"Poppins",fontSize: 30),),
                  ),
                    CustomeText(text: 'Your payment was successful.\n A receipt for this purchase has\n been sent to your email.',
                    textStyle: TextStyle(color:Colors.grey.shade400,fontSize: 16),),
                     Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Root()));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Container(
                height: 70,
                width: 200,
                decoration: BoxDecoration(
                  color: maincolor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: CustomeText(text: 'Go Back',textStyle: TextStyle(fontFamily: "Poppins",fontSize: 30),),
                ),
              ),
            ),
          ),
        ),
 
 

                ],
              ),
            ),
          ),
        ],
      )
    );
  }
}