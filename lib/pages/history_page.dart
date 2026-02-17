import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ibmi/widgets/info_card.dart';
import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});

  double? _deviceHeight, _deviceWidth;

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;
    return CupertinoPageScaffold(child: _dataCard());
  }

  //a future builder takes in the future and waits for it to complete, and then depending upon what the state of the future, it calls its builder function and renders outthe widget that its going to display for whatever the state the futrue is in

  Widget _dataCard() {
    return FutureBuilder(
      future: SharedPreferences.getInstance(),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasData) {
          final prefs = snapshot.data as SharedPreferences;
          final date = prefs.getString('bmi_date');
          final data = prefs.getStringList('bmi_data');
          return Center(
            child: InfoCard(
              height: _deviceHeight! * 0.25,
              width: _deviceWidth! * 0.75,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _statusText(data![1]),
                  _dateText(date!),
                  _bmiText(data[0]),
                ],
              ),
            ),
          );
        } else {
          return const Center(
            child: CupertinoActivityIndicator(color: Colors.blue),
          );
        }
      },
    );
  }

  Widget _statusText(String status) {
    return Text(
      status,
      style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
    );
  }

  Widget _dateText(String date) {
    DateTime parsedDate = DateTime.parse(date);
    return Text(
      "${parsedDate.day} / ${parsedDate.month} / ${parsedDate.year}",
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w300),
    );
  }

  Widget _bmiText(String bmi) {
    return Text(
      double.parse(bmi).toStringAsFixed(2),
      style: TextStyle(fontSize: 60, fontWeight: FontWeight.w600),
    );
  }
}
