import 'package:bmi_calculator/view/widgets/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GenderPage extends StatefulWidget {
  const GenderPage({super.key});

  @override
  State<GenderPage> createState() => _GenderPageState();
}

class _GenderPageState extends State<GenderPage> {
  bool isSwitch = false;
  void changeGender() {
    setState(() {
      isSwitch = !isSwitch;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomText(
          text: 'Gender',
          fontSize: 18,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const CustomText(
              text: 'Male',
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Colors.black87,
            ),
            const Spacer(),
            CupertinoSwitch(
              value: isSwitch,
              onChanged: (value) => {changeGender()},
            ),
            const Spacer(),
            const CustomText(
              text: 'Female',
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Colors.black87,
            ),
          ],
        ),
      ],
    );
  }
}
