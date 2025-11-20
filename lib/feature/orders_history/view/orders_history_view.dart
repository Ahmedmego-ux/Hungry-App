import 'package:flutter/material.dart';
import 'package:mungry_app/feature/orders_history/widget/item_order_history.dart';

class ordersHistoryView extends StatelessWidget {
  const ordersHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(child: SingleChildScrollView(
              child: Column(children: List.generate(10,(index){
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: ItemOrderHistory(),
                );
                     
              }),),
            ),
      ),
    );;
  }
}