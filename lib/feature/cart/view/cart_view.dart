import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/feature/cart/widget/customeRow.dart';
import 'package:mungry_app/feature/cart/widget/item_list_cart.dart';
import 'package:mungry_app/feature/checkout/view/checkout_view.dart';
import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';


class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        automaticallyImplyLeading: false,
       backgroundColor: Colors.white,
      ),
     body: SafeArea(
       child: Column(
        children: [
       
          Expanded(
            child: SingleChildScrollView(
              child: Column(children: List.generate(10,(index){
                return ItemListCart();
                     
              }),),
            ),
          ),
           Gap(30),
              CustomeRow(text: 'Check Out', screan: CheckoutView(),),
                Gap(15),
        ],
       )
     ),
    );
  }
}

