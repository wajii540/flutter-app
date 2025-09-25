import 'package:flutter/material.dart';

Widget Apptextformfield({
  required TextEditingController controller,
  required String hinttext,
  bool? isenabled = true,
}) {
  return TextFormField(
    enabled: isenabled,
    decoration: InputDecoration(
      hintText: hinttext,
      // focusedBorder: OutlineInputBorder(
      //   borderRadius: BorderRadius.all(Radius.circular(20)),
      //   borderSide: BorderSide(color: Colors.blue, width: 2),
      // ),
      // enabledBorder: OutlineInputBorder(
      //   borderRadius: BorderRadius.all(Radius.circular(20)),
      //   borderSide: BorderSide(color: Colors.blue, width: 2),
      // ),
      // disabledBorder: OutlineInputBorder(
      //   borderRadius: BorderRadius.all(Radius.circular(20)),
      //   borderSide: BorderSide(color: Colors.red, width: 2),
      // ),
    ),
  );
}
