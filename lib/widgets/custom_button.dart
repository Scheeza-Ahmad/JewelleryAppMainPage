import 'package:flutter/material.dart';
import 'package:jewellery/utils/String_utils.dart';

class CustomButton extends StatelessWidget {
  final double width;
  final double height;
  final Color color;
  final String text;
  final Color btntextclr;
  final VoidCallback ontap;
  final Color borderclr;
  final double radius;
  const CustomButton({
    super.key,
    this.width = 90,
    this.height = 30,
    required this.color,
    this.text = 'Shop Now',
    this.btntextclr = Colors.white,
    required this.ontap,
    this.radius = 12,
    this.borderclr = Colors.brown,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          border: Border.all(color: borderclr, width: 1),
          borderRadius: BorderRadius.circular(radius),

          color: color,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: btntextclr,
              fontSize: StringUtils.f_size,
            ),
          ),
        ),
      ),
    );
  }
}
