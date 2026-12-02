import 'package:flutter/material.dart';
import 'devices_page.dart';

// Page 1: the user enters the battery information
class BatteryPage extends StatefulWidget {
  const BatteryPage({super.key});

  @override
  State<BatteryPage> createState() => _BatteryPageState();
}

class _BatteryPageState extends State<BatteryPage> {
  TextEditingController ahController = TextEditingController(text: '100');
  TextEditingController voltsController = TextEditingController(text: '12');
  bool isLithium = true;
  String errorText = '';

  void goToDevices() {
    double? ah = double.tryParse(ahController.text);
    double? volts = double.tryParse(voltsController.text);

    // check the inputs
    if (ah == null || ah <= 0) {
      setState(() {
        errorText = 'Please enter the battery capacity (Ah)';
      });
      return;
    }
    if (volts == null || volts <= 0) {
      setState(() {
        errorText = 'Please enter the battery voltage (V)';
      });
      return;
    }

    setState(() {
      errorText = '';
    });

    // open page 2 and send the battery information
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DevicesPage(ah: ah, volts: volts, isLithium: isLithium),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battery Backup'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Battery',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'How long will your battery last?',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter your battery or UPS information. '
              'You can find it on the label of the battery.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // battery capacity
            TextField(
              controller: ahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Capacity',
                suffixText: 'Ah',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // battery voltage
            TextField(
              controller: voltsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Voltage',
                suffixText: 'V',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // battery type
            const Text('Battery type', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              children: [
                ChoiceChip(
                  label: const Text('Lithium'),
                  selected: isLithium,
                  onSelected: (value) {
                    setState(() {
                      isLithium = true;
                    });
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Lead-acid'),
                  selected: !isLithium,
                  onSelected: (value) {
                    setState(() {
                      isLithium = false;
                    });
                  },
                ),
              ],
            ),

            // error message
            if (errorText != '')
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(errorText, style: const TextStyle(color: Colors.red)),
              ),
          ],
        ),
      ),

      // button at the bottom
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: goToDevices,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text('Add device', style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}
