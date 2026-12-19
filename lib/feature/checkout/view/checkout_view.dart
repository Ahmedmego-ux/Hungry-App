import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/feature/cart/widget/customeRow.dart';
import 'package:mungry_app/feature/checkout/view/gender_payment.dart';
import 'package:mungry_app/feature/checkout/widget/check_out_widget.dart';
import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  double total = 0;
  String selectedPayment='cash' ;
  bool isActive=false;
 

  final List<Map<String, dynamic>> items = [
    {'title': 'Order', 'price': 18.5},
    {'title': 'Taxes', 'price': 0.3},
    {'title': 'Delivery fees', 'price': 1.5},
  ];

  @override
  Widget build(BuildContext context) {
    total = items.fold(0, (sum, item) => sum + item['price']);

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(10),
            CustomeText(
              text: 'Order summary',
              textStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xff3C2F2F),
                fontSize: 25,
              ),
            ),
            const Gap(20),
            Column(
              children: List.generate(
                items.length,
                (index) => CheckOutwidget(
                  Title: items[index]['title'],
                  price: items[index]['price'],
                ),
              ),
            ),
            const Gap(20),
            CheckOutwidget(
              Title: 'Total',
              price: total,
              color: const Color(0xff3C2F2F),
              fontSize: 23,
            ),
            const Gap(10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomeText(
                    text: 'Estimated delivery time:',
                    textStyle: const TextStyle(
                      color: Color(0xff3C2F2F),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  CustomeText(
                    text: '15 - 30 mins',
                    textStyle: const TextStyle(
                      color: Color(0xff3C2F2F),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Gap(16),
            CustomeText(
              text: 'Payment methods',
              textStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xff3C2F2F),
                fontSize: 25,
              ),
            ),
            const Gap(10),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16)
                ),
                contentPadding:  EdgeInsets.symmetric(vertical: 16),
                tileColor: maincolor,
                leading:Image.asset(
                      'assets/images/dollar.png',
                      fit: BoxFit.contain,
                    ), 
                    title: Text(
                      'Cash on Delivery',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    trailing:Radio<String>(
                      value: 'cash', 
                      groupValue: selectedPayment,
                      activeColor: Colors.white,
                      onChanged: (value) {
                        setState(() {
                        selectedPayment=value!;
                        });
                      },
                    ), 
              ),
            ),
            ListTile(
               contentPadding:  EdgeInsets.symmetric(vertical: 5),
                tileColor: const Color.fromARGB(255, 3, 5, 162),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16)
                ),
                leading:Image.asset(
                      'assets/images/download (2).jpg',
                      fit: BoxFit.contain,
                    ), 
                    title: Text(
                      'Debit card',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    subtitle: Text(
                      '3566 **** **** 0505',
                      style: TextStyle(color: Colors.white),),
                    trailing:Radio<String>(
                      value: 'visa', 
                      groupValue: selectedPayment,
                      activeColor: Colors.white,
                      onChanged: (value) {
                        setState(() {
                        selectedPayment=value!;
                        });
                      },
                    ), 
              ),
              Gap(10),
              Row(
                children: [
                  Checkbox(
                    activeColor: Colors.red,
                    value: isActive,
                     onChanged: (v){
                      setState(() {
                      isActive=v!;
                      });

                     },
                     ),
                     Expanded(
                       child: CustomeText(text: 'Save card details for future payments',
                       textStyle: TextStyle(color: Color(0xff3C2F2F),fontSize: 18),),
                     )
                ],
              ),
              Spacer(flex: 2,),
              CustomeRow(text: 'Pay', screan: GenderPayment(),total: total,),
              Spacer()
            
          ],
        ),
      ),
    );
  }
}

