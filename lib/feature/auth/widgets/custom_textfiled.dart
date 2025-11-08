import 'package:flutter/material.dart';

class Custome_Textfield extends StatelessWidget {
  const Custome_Textfield({
    super.key, required this.hintText, required this.prefixIcon,

  });
final String hintText;
final Icon prefixIcon;
  @override
  Widget build(BuildContext context) {
    
    return TextField(
     decoration: InputDecoration(
       filled: true,
       fillColor: Colors.white,
       prefixIcon: prefixIcon,
       hintStyle: TextStyle(color: Colors.grey),
       hintText: hintText,
       focusColor: Colors.white,
       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
       enabledBorder: OutlineInputBorder(
         borderSide: BorderSide(
           color: Colors.white
         ) 
       ),
       focusedBorder: OutlineInputBorder(
         borderSide: BorderSide(
           color: Colors.white
         ) 
     ),
            
    ));
  }
}