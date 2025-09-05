import 'package:flutter/material.dart';
import 'package:jewellery/utils/String_utils.dart';

class CustomHeading extends StatelessWidget {
  final String text;
  const CustomHeading({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: StringUtils.fontSize,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
