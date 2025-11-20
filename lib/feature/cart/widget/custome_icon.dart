import 'package:flutter/material.dart';
import 'package:mungry_app/core/constans/app_colors.dart';

class CustomeIcon extends StatelessWidget {
  const CustomeIcon( {super.key, required this.ontap, required this.icon});
final VoidCallback ontap;
final IconData icon;
  @override
  Widget build(BuildContext context) {
    return  CircleAvatar(
                      radius: 20,
                      backgroundColor: maincolor,
                      child: Center(
                        child: IconButton(icon:Icon( icon , color: Colors.white), 
                        onPressed: ontap,),
                      ),
                    );
  }
}