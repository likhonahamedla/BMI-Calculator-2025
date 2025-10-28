import 'package:bmi_assignment/theme/texttheme.dart';
import 'package:flutter/material.dart';

enum WeightType { kg, lb }

enum HeightType { cm, m, feet }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController kgController = TextEditingController();
  TextEditingController lbController = TextEditingController();
  TextEditingController mController = TextEditingController();
  TextEditingController cmController = TextEditingController();
  TextEditingController feetController = TextEditingController();
  TextEditingController inchController = TextEditingController();
  WeightType weightType = WeightType.kg;
  HeightType heightType = HeightType.m;
  String bmiResult = '';
  String? category;

  double? lbTOkg() {
    try {
      double lb = double.parse(lbController.text);
      if (lb == null || lb <= 0) return null;
      return lb * 0.453592;
    } catch (e) {
      return null;
    }
  }

  double? cmTOmeter() {
    double cm = double.parse(cmController.text);
    if (cm == null || cm < 0) return null;

    return cm / 100;
  }

  double? feetTOMeter() {
    double feet = double.parse(feetController.text);
    double inch = double.parse(inchController.text);
    if (feet == null || feet <= 0 || inch <= 0 || inch > 12 || inch == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid Value')));
      return null;
    }
    final totalInch = (feet * 12) + inch;
    return totalInch * 0.0254;
  }

  void calculateBMI() {
    double? weight;
    double? height;

    if (weightType == WeightType.kg) {
      weight = double.tryParse(kgController.text);
    } else {
      weight = lbTOkg();
    }

    if (heightType == HeightType.m) {
      height = double.tryParse(mController.text);
    } else if (heightType == HeightType.cm) {
      height = cmTOmeter();
    } else {
      height = feetTOMeter();
    }

    if (weight == null || height == null || weight <= 0 || height <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter valid Weight and Height values.')),
      );
      setState(() {
        bmiResult = 'N/A';
      });
      return;
    }

    final bmi = weight / (height * height);
    final cat = categoryResult(bmi);

    setState(() {
      bmiResult = bmi.toStringAsFixed(2);
      category = cat;
      kgController.clear();
      lbController.clear();
      mController.clear();
      cmController.clear();
      feetController.clear();
      inchController.clear();
    });
  }

  String categoryResult(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  Color categoryColor(String category) {
    switch (category) {
      case "Underweight":
        return Colors.blue;
      case "Normal":
        return Colors.green;
      case "Overweight":
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  void dispose() {
    kgController.dispose();
    lbController.dispose();
    mController.dispose();
    cmController.dispose();
    feetController.dispose();
    inchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'BMI Calculator',
          style: textStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            SegmentedButton<WeightType>(
              segments: [
                ButtonSegment<WeightType>(
                  value: WeightType.kg,
                  label: Text(
                    'Kg',
                    style: textStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                ),
                ButtonSegment<WeightType>(
                  value: WeightType.lb,
                  label: Text(
                    'lb',
                    style: textStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
              selected: {weightType},
              onSelectionChanged: (value) {
                setState(() {
                  weightType = value.first;
                });
              },
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: Colors.teal[400],
                backgroundColor: Colors.grey[300],
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            if (weightType == WeightType.kg) ...[
              TextField(
                controller: kgController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter your weight',
                  hintText: "Enter your weight in kg",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                  ),
                ),
              ),
            ] else ...[
              TextField(
                controller: lbController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter your weight',
                  hintText: "Enter your weight in pounds",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                ),
              ),
            ],
            SizedBox(height: 20),
            SegmentedButton<HeightType>(
              segments: [
                ButtonSegment(
                  value: HeightType.cm,
                  label: Text(
                    'Cm',
                    style: textStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                ),
                ButtonSegment(
                  value: HeightType.m,
                  label: Text(
                    'Meter',
                    style: textStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                ),
                ButtonSegment(
                  value: HeightType.feet,
                  label: Text(
                    'Feet',
                    style: textStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
              selected: {heightType},
              onSelectionChanged: (value) {
                setState(() {
                  heightType = value.first;
                });
              },
              style: SegmentedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                selectedBackgroundColor: Colors.teal[400],
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            if (heightType == HeightType.m) ...[
              TextField(
                controller: mController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter your Height',
                  hintText: "Enter your height in meter",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                  ),
                ),
              ),
            ] else if (heightType == HeightType.cm) ...[
              TextField(
                controller: cmController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter your Height',
                  hintText: "Enter your height in cm",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                ),
              ),
            ] else ...[
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: TextField(
                      controller: feetController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Enter your Height',
                        hintText: "feet",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: inchController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Enter your Height',
                        hintText: "inch",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: calculateBMI,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal[500],
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
              child: Text(
                'Calculate',
                style: textStyle(fontWeight: FontWeight.w700, fontSize: 26),
              ),
            ),
            SizedBox(height: 20),
            Divider(thickness: 2),
            Center(
              child: Text(
                'Result',
                style: textStyle(fontSize: 30, fontWeight: FontWeight.w900),
              ),
            ),
            Divider(thickness: 2),
            SizedBox(height: 10),
            RichText(
              text: TextSpan(
                text: 'Your BMI : ',
                style: textStyle(fontSize: 26, fontWeight: FontWeight.w600),
                children: [
                  TextSpan(
                    text: bmiResult,
                    style: textStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            RichText(
              text: TextSpan(
                text: 'Category : ',
                style: textStyle(fontSize: 26, fontWeight: FontWeight.w600),
                children: [
                  TextSpan(
                    text: category ?? '',
                    style: textStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: categoryColor(category ?? ''),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
