import 'package:cupertino_icons/cupertino_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:ibmi/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  group('end-to-end app test', () {
    //Arrange
    var weightIncrementButton = find.byKey(Key('weight_plus'));
    var ageIncrementButton = find.byKey(Key('age_plus'));
    var calculateBmiButton = find.byKey(Key('calculate_bmi'));

    testWidgets(
      'Given app is ran When height, age data input and calculate BMI button pressed Then correct BMI returned',
      (tester) async {
        //Arrange
        app.main();
        //Act
        await tester.pumpAndSettle();
        await tester.tap(weightIncrementButton);
        await tester.pumpAndSettle();
        await tester.tap(ageIncrementButton);
        await tester.pumpAndSettle();
        await tester.tap(calculateBmiButton);
        await tester.pumpAndSettle();
        final resultText = find.text('Normal');
        //Assert
        expect(resultText, findsOneWidget);
      },
    );
  });
}
