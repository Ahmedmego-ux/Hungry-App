import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class custome_textfield extends StatelessWidget {
  const custome_textfield({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 25, horizontal: 16),
         focusColor: Colors.white,
        filled: true,
        fillColor: Colors.white,
        prefixIcon: Icon(CupertinoIcons.search,color: Colors.black,size: 30,),
        hintText: 'Search',
        hintStyle: TextStyle(color: Colors.black,fontSize: 18),
        enabledBorder: OutlineInputBorder(
          
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(16),
    
        )
        ,focusedBorder: OutlineInputBorder(
       borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(16),
      ),
    ));
  }
}
