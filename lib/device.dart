import 'package:flutter/material.dart';

class Device {
  String name;
  double watts;
  int quantity;
  IconData icon;

  Device(this.name, this.watts, this.icon, {this.quantity = 1});

  double totalWatts() {
    return watts * quantity;
  }
}

List<Device> commonDevices() {
  return [
    Device('Router', 10, Icons.wifi),
    Device('Laptop', 60, Icons.laptop),
    Device('LED light', 10, Icons.lightbulb),
    Device('TV', 80, Icons.tv),
    Device('Fan', 50, Icons.air),
    Device('Fridge', 150, Icons.kitchen),
    Device('Phone charger', 10, Icons.phone_android),
    Device('Desktop PC', 200, Icons.computer),
  ];
}
