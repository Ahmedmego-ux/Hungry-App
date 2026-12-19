import 'package:flutter/material.dart';
import 'package:mungry_app/feature/prouduct/widget/topic_item.dart';

class ListItemTopics extends StatelessWidget {
  const ListItemTopics({
    super.key, required this.circlecolor,
  });
final Color circlecolor;
  @override
  Widget build(BuildContext context) {
    const double outerPadding = 15;
    const double gap = 12;
    return LayoutBuilder(
      builder: (context, constraints) {
        final double itemWidth =
            (constraints.maxWidth - outerPadding - gap * 2) / 3;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: outerPadding),
          child: Row(
            children: List.generate(10, (index) {
              return Padding(
                padding: const EdgeInsets.only(right: gap),
                child: TopicItem(
                  circlecolor: circlecolor,
                  width: itemWidth,
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
