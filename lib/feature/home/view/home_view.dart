
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:mungry_app/core/constans/app_colors.dart';
import 'package:mungry_app/feature/home/widget/categorychip.dart';
import 'package:mungry_app/feature/home/widget/custome_textfield.dart';
import 'package:mungry_app/feature/home/widget/list_grid_view.dart';

class HomeView extends StatefulWidget {
  HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  TextEditingController controller = TextEditingController();

  final List categores = ['All', 'Combos', 'Sliders', 'classic'];
  int indexselected = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(25),
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/Hungry_.svg',
                      color: maincolor,
                      height: 46,
                    ),
      
                    const Spacer(),
      
                    Container(
                      width: 70,
                      height: 70,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.grey.shade200,
                        shape: BoxShape.rectangle,
                      ),
      
                      child: CircleAvatar(
                        backgroundColor: maincolor,
                        child: Text(
                          'A',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  'Hello, Ahmed',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff6A6A6A),
                  ),
                ),
                Gap(10),
                Material(
                  elevation: 8,
                  shadowColor: Colors.grey.withOpacity(0.5),
                  child: custome_textfield(),
                ),
                Gap(25),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(categores.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: CategoryChip(
                          label: categores[index],
                          isSelected: indexselected == index,
                          onTap: () {
                            setState(() {
                              indexselected = index;
                            });
                          },
                        ),
                      );
                    }),
                  ),
                ),
                Gap(20),
                Expanded(
                  child: ListGridView(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
