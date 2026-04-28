import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:appointment_booking/main.dart';

void main() {
  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const DoctorBookingApp());
    expect(find.text('SRMC'), findsWidgets);
  });
}
