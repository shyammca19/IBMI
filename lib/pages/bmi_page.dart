import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ibmi/utils/calculator.dart';
import 'package:ibmi/widgets/info_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:developer' as developer;

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _BmiPageState();
  }
}

class _BmiPageState extends State<BmiPage> {
  double? _deviceHeight, _deviceWidth;
  int _age = 24, _weight = 160, _height = 70, _gender = 0;

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;
    return CupertinoPageScaffold(
      child: Center(
        child: Container(
          height: _deviceHeight! * 0.85,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [_ageSelectContainer(), _weightSelectContainer()],
              ),
              _heightSelectContainer(),
              _genderSelectContainer(),
              _calculateBmiButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _ageSelectContainer() {
    return InfoCard(
      height: _deviceHeight! * 0.2,
      width: _deviceWidth! * 0.45,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Text(
            "Age yr",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
          ),
          Text(
            _age.toString(),
            style: TextStyle(fontSize: 45, fontWeight: FontWeight.w700),
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CupertinoButton(
                key: const Key('age_minus'),
                child: Icon(CupertinoIcons.minus, color: Colors.red),
                onPressed: () {
                  setState(() {
                    _age--;
                  });
                },
              ),
              CupertinoButton(
                key: const Key('age_plus'),
                child: Icon(CupertinoIcons.plus, color: Colors.blue),
                onPressed: () {
                  setState(() {
                    _age++;
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _weightSelectContainer() {
    return InfoCard(
      height: _deviceHeight! * 0.2,
      width: _deviceWidth! * 0.45,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Text(
            "Weight lbs",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
          ),
          Text(
            _weight.toString(),
            style: TextStyle(fontSize: 45, fontWeight: FontWeight.w700),
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CupertinoButton(
                key: const Key('weight_minus'),
                child: Icon(CupertinoIcons.minus, color: Colors.red),
                onPressed: () {
                  setState(() {
                    _weight--;
                  });
                },
              ),
              CupertinoButton(
                key: const Key('weight_plus'),
                child: Icon(CupertinoIcons.plus, color: Colors.blue),
                onPressed: () {
                  setState(() {
                    _weight++;
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _heightSelectContainer() {
    return InfoCard(
      height: _deviceHeight! * 0.18,
      width: _deviceWidth! * 0.90,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Height in',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
          ),
          Text(
            _height.toString(),
            style: TextStyle(fontSize: 45, fontWeight: FontWeight.w700),
          ),
          SizedBox(
            width: _deviceWidth! * 0.80,
            child: CupertinoSlider(
              min: 0,
              max: 96,
              divisions: 96,
              value: _height.toDouble(),
              onChanged: (value) {
                setState(() {
                  _height = value.toInt();
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _genderSelectContainer() {
    return InfoCard(
      height: _deviceHeight! * 0.11,
      width: _deviceWidth! * 0.90,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Gender',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
          ),
          CupertinoSlidingSegmentedControl(
            groupValue: _gender,
            children: const {0: Text("Male"), 1: Text("Female")},
            onValueChanged: (value) {
              setState(() {
                _gender = value as int;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _calculateBmiButton() {
    return Container(
      height: _deviceHeight! * 0.07,
      child: CupertinoButton.filled(
        key: Key('calculate_bmi'),
        onPressed: () {
          if (_height > 0 && _weight > 0 && _age > 0) {
            //double bmi = 703 * (_weight / pow(_height, 2));
            //print(bmi);
            double bmi = calculateBmi(_height, _weight);
            _showResultDialog(bmi);
          }
        },
        child: Text('Calculate BMI'),
      ),
    );
  }

  void _showResultDialog(double bmi) {
    String? status;
    if (bmi < 18.5) {
      status = "Underweight";
    } else if (bmi >= 18.5 && bmi < 25) {
      status = "Normal";
    } else if (bmi >= 25 && bmi < 30) {
      status = "Overweight";
    } else if (bmi > 30) {
      status = "Obese";
    }
    showCupertinoDialog(
      context: context,
      builder: (BuildContext _context) {
        return CupertinoAlertDialog(
          title: Text(status!),
          content: Text(bmi.toStringAsFixed(2)),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                _saveResult(
                  bmi.toString(),
                  status!,
                ); //not write await because i dont care how long the result to be saved...so now it wil be put on to the another thread..so pop quickly done
                Navigator.pop(_context);
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  void _saveResult(String bmi, String status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('bmi_date', DateTime.now().toString());
    await prefs.setStringList('bmi_data', <String>[bmi, status]);
    //print("BMI Result Saved");
    //developer.log('[ANSI color code][your text][ANSI reset code]');
    developer.log("\x1B[32mBMI Result Saved\x1B[0m");
  }
}
