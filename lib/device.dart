import 'package:flutter/material.dart';

// A device connected to the battery, like a router or a laptop
class Device {
  String name;
  double watts;
  int quantity;
  IconData icon;

  Device(this.name, this.watts, this.icon, {this.quantity = 1});

  // power of all the units together
  double totalWatts() {
    return watts * quantity;
  }
}

// List of common devices shown in the "Add devices" pop-up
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
