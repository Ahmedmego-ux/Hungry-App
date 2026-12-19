import 'package:flutter/material.dart';
import 'package:mungry_app/feature/home/widget/item_grade_view.dart';
import 'package:mungry_app/feature/prouduct/view/prouduct_view.dart';

class ListGridView extends StatelessWidget {
  const ListGridView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.70,
        crossAxisCount: 2,
      ),
      itemCount: 10,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ProuductView()));
          },
          child: ItemGradeView());
      },
    );
  }
}
