import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';

import 'package:mungry_app/feature/prouduct/widget/custome_slider.dart';
import 'package:mungry_app/feature/prouduct/widget/custome_text.dart';
import 'package:mungry_app/feature/prouduct/widget/list_item_topics.dart';

class ProuductView extends StatefulWidget {
  const ProuductView({super.key});

  @override
  State<ProuductView> createState() => _ProuductViewState();
}

class _ProuductViewState extends State<ProuductView> {
  double levelspicy = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(right: 5),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/Burger.png',
                    fit: BoxFit.contain,
                    height: 250,
                  ),

                  Expanded(
                    child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Gap(40),
                       CustomeText(text: 'Customize Your \nBurger to Your Tastes.\n Ultimate Experience',
                       textStyle: TextStyle(fontSize: 16,color: maincolor),)
                       , Gap(10),
                        CustomeSlider(
                          levelspicy: levelspicy,
                          onchange: (v) {
                            setState(() {
                              levelspicy = v;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  ),
                ],
              ),
              Gap(40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: CustomeText(text: "Topics",textStyle: TextStyle(color: maincolor),)
              ),
              Gap(20),
              ListItemTopics(circlecolor: Colors.green),
              Gap(40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child:CustomeText(text: 'Side options',textStyle: TextStyle(color: maincolor),)
              ),
              Gap(20),
              ListItemTopics(circlecolor: Colors.red),
              Gap(20),
              Row(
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
                        child: CustomeText(text: '4.33\$',textStyle: TextStyle(color: maincolor),)
                      ),
                    ],
                  ),
                  Container(
                    height: 70,
                    width: 200,
                    decoration: BoxDecoration(
                      color: maincolor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: CustomeText(text: 'Add to Cart',),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
