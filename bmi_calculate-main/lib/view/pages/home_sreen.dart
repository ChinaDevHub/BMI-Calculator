import 'package:bmi_calculator/utils/helper/go.dart';
import 'package:bmi_calculator/view/pages/result_page.dart';
import 'package:bmi_calculator/view/pages/widgets/gender_page.dart';
import 'package:bmi_calculator/view/widgets/custom_counter.dart';
import 'package:bmi_calculator/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int age = 20;
  int weight = 85;
  double height = 180;
  String gender = "Female";
  bool isMale = false;
  bool isSwitch = false;
  double result = 0;

  void changeGender() {
    setState(() {
      isSwitch = !isSwitch;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BMI CALCULATOR")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.9,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.4,
                    child: CustomCounterCard(
                      title: "Age",
                      value: age,
                      onIncrement: () => setState(() => age++),
                      onDecrement: () => setState(() => age--),
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.4,
                    child: CustomCounterCard(
                      title: "Weight (KG)",
                      value: weight,
                      onIncrement: () => setState(() => weight++),
                      onDecrement: () => setState(() => weight--),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text(
                    "Height (CM)",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    height.toStringAsFixed(0),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Slider(
                    value: height,
                    min: 50,
                    max: 230,
                    onChanged: (value) {
                      setState(() => height = value);
                    },
                  ),
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.9,
                    child: const Row(
                      children: [
                        CustomText(
                          text: '50cm',
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                          color: Colors.black54,
                        ),
                        Spacer(),
                        CustomText(
                          text: '230cm',
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: MediaQuery.sizeOf(context).width * 0.9,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const GenderPage(),
            ),
            const Spacer(),
            SafeArea(
              bottom: true,
              child: SizedBox(
                width: double.infinity,
                child: GestureDetector(
                  onTap: () => {
                    height = height / 100,
                    result = weight / (height * height),
                    Go.to(context, ResultPage(result: result)),
                  },
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Center(
                      child: Padding(
                        padding: EdgeInsets.all(10.0),
                        child: CustomText(
                          text: 'Calculate BMI',
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
