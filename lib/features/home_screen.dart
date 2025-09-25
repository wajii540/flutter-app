import 'package:flutter/material.dart';
import 'package:flutter_pract/ui/app_text.dart';
import 'package:flutter_pract/ui/text_form_field.dart';
import 'package:flutter_pract/utils/colors.dart';
import 'package:flutter_pract/utils/font.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  /// Constructs a [HomeScreen]
  HomeScreen({super.key});
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController agecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Padding(
        padding: const EdgeInsets.all(40),

        child: Column(
          children: [
            AppText(
              text: "Enter your details",
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
              colorsPalatte: null,
            ),
            SizedBox(height: 10),
            AppText(
              text: "Hello every one",
              colorsPalatte: colorsPalatte.primaryColor,
              fontfamily: AppFont.primaryfont,
            ),
            Apptextformfield(
              controller: namecontroller,
              hinttext: "Enter your name",
              isenabled: false,
            ),
            SizedBox(height: 20),
            Apptextformfield(
              controller: emailcontroller,
              hinttext: "Enter your email",
            ),
            SizedBox(height: 20),
            Apptextformfield(
              controller: agecontroller,
              hinttext: "Enter your age",
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/details'),
              child: const Text('Go to the Details screen'),
            ),
          ],
        ),
      ),
    );
  }
}
