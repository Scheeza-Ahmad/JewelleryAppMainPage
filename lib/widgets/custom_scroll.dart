import 'package:flutter/material.dart';
import 'package:jewellery/utils/String_utils.dart';
import 'package:jewellery/widgets/custom_button.dart';

class CustomScroll extends StatelessWidget {
  final String headText;
  final String deals;
  final String image;

  const CustomScroll({super.key, required this.headText, required this.deals,required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  headText,
                  style: TextStyle(
                    fontSize: StringUtils.fontSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  deals,
                  style: TextStyle(
                    color: Colors.brown[400],
                    fontSize: StringUtils.f_size,
                  ),
                ),
                const SizedBox(height: 12),
                CustomButton(
                  color: Colors.brown.shade700,
                  text: "Shop Now",
                  ontap: () {
                    print('Shop now is clicked');
                  },
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 1,
            child: Image.asset(
              image,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
