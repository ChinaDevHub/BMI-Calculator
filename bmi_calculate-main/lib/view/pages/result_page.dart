import 'package:bmi_calculator/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key, required this.result});
  final double result;
  String resultMessage() {
    switch (result) {
      case < 18.5:
        return 'You are underweight.';
      case > 18.5 && < 24.9:
        return 'You are normal weighted person.';
      case > 25 && < 29.9:
        return 'You are overweighted person';
      case > 30 && < 40:
        return 'You are obesity person.';
      default:  
        return 'Invalid result';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: double.infinity,
          child: DecoratedBox(
            decoration:  BoxDecoration(
              color: Colors.white,
              gradient: LinearGradient(
                colors: [Colors.grey.shade700,Colors.grey.shade200],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                )
              ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CustomText(
                  text: 'BMI Results',
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                const SizedBox(height: 30),
                CustomText(
                  text: result.toStringAsFixed(2),
                  fontSize: 100,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF6C63FF),
                ),
                const SizedBox(height: 20),
                CustomText(
                  text: resultMessage(),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
