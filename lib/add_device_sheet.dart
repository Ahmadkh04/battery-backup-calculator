import 'package:flutter/material.dart';
import 'device.dart';

// Pop-up where the user chooses one or more devices
class AddDeviceSheet extends StatefulWidget {
  const AddDeviceSheet({super.key});

  @override
  State<AddDeviceSheet> createState() => _AddDeviceSheetState();
}

class _AddDeviceSheetState extends State<AddDeviceSheet> {
  List<Device> allDevices = commonDevices();
  List<Device> selected = [];

  TextEditingController nameController = TextEditingController();
  TextEditingController wattsController = TextEditingController();
  String errorText = '';

  void addDevices() {
    List<Device> result = [];
    result.addAll(selected);

    // the user's own device (optional)
    String name = nameController.text;
    double? watts = double.tryParse(wattsController.text);
    if (name != '') {
      if (watts == null || watts <= 0) {
        setState(() {
          errorText = 'Enter the power of the device in watts';
        });
        return;
      }
      result.add(Device(name, watts, Icons.power));
    }

    if (result.isEmpty) {
      setState(() {
        errorText = 'Choose at least one device';
      });
      return;
    }

    // close the pop-up and send the devices back to page 2
    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        // move up when the keyboard is open
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add devices',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text('Choose one or more devices',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),

            // a chip for each common device
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (Device d in allDevices)
                  FilterChip(
                    label: Text('${d.name} (${d.watts.toInt()}W)'),
                    selected: selected.contains(d),
                    onSelected: (value) {
                      setState(() {
                        if (value) {
                          selected.add(d);
                        } else {
                          selected.remove(d);
                        }
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 20),

            const Text('Other device',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Device name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: wattsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Power',
                      suffixText: 'W',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            if (errorText != '')
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(errorText, style: const TextStyle(color: Colors.red)),
              ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: addDevices,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Add', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
