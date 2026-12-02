import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:battery_backup_calculator/device.dart';
import 'package:battery_backup_calculator/result_page.dart';

void main() {
  test('100Ah 12V lithium with 90W lasts 9.6 hours', () {
    List<Device> devices = [
      Device('Router', 10, Icons.wifi),
      Device('Laptop', 60, Icons.laptop),
      Device('LED light', 10, Icons.lightbulb, quantity: 2),
    ];
    double hours = calculateHours(100, 12, true, devices);
    expect(hours, closeTo(9.6, 0.001));
  });
}
