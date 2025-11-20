import 'package:flutter/material.dart';
import 'package:mungry_app/feature/prouduct/widget/topic_item.dart';

class ListItemTopics extends StatelessWidget {
  const ListItemTopics({
    super.key, required this.circlecolor,
  });
final Color circlecolor;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
     scrollDirection: Axis.horizontal,
     child: Row(
       children: List.generate(10, (index) {
         return Padding(
           padding: const EdgeInsets.symmetric(horizontal: 15),
           child: TopicItem(circlecolor: circlecolor,),
           
         );
       }),
     ),
                  );
  }
}
