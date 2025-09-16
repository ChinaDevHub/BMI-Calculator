import 'package:bmi_calculator/view/widgets/custom_icon_button.dart';
import 'package:bmi_calculator/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomCounterCard extends StatelessWidget {
  final String title;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CustomCounterCard({
    super.key,
    required this.title,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [Colors.grey.shade400, Colors.grey.shade200],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
      ),
      child: Column(
        children: [
          CustomText(text: title, fontSize: 18, fontWeight: FontWeight.bold,color: Colors.black,),
          const SizedBox(height: 8),
          CustomText(text: '$value', fontSize: 28, fontWeight: FontWeight.bold,color: Colors.black,),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomIconButton(onTap: onDecrement, icon: Icons.remove_circle),
              CustomIconButton(onTap: onIncrement, icon: Icons.add_circle),
            ],
          ),
        ],
      ),
    );
  }
}
