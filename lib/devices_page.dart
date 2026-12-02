import 'package:flutter/material.dart';
import 'device.dart';
import 'add_device_sheet.dart';
import 'result_page.dart';

// Page 2: the user adds the devices connected to the battery
class DevicesPage extends StatefulWidget {
  final double ah;
  final double volts;
  final bool isLithium;

  const DevicesPage({
    super.key,
    required this.ah,
    required this.volts,
    required this.isLithium,
  });

  @override
  State<DevicesPage> createState() => _DevicesPageState();
}

class _DevicesPageState extends State<DevicesPage> {
  List<Device> devices = [];

  // total power of all devices
  double totalWatts() {
    double total = 0;
    for (Device d in devices) {
      total = total + d.totalWatts();
    }
    return total;
  }

  // open the pop-up to choose devices
  void openAddDevices() async {
    List<Device>? chosen = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => const AddDeviceSheet(),
    );

    if (chosen == null) return;

    setState(() {
      for (Device newDevice in chosen) {
        // if the device is already in the list, add 1 to its quantity
        bool found = false;
        for (Device d in devices) {
          if (d.name == newDevice.name) {
            d.quantity++;
            found = true;
          }
        }
        if (!found) {
          devices.add(newDevice);
        }
      }
    });
  }

  void goToResult() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          ah: widget.ah,
          volts: widget.volts,
          isLithium: widget.isLithium,
          devices: devices,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String type = widget.isLithium ? 'Lithium' : 'Lead-acid';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your devices'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Devices',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 16),

          // the battery chosen on page 1
          Card(
            child: ListTile(
              leading: const Icon(Icons.battery_full, color: Colors.green),
              title: Text('${widget.ah.toInt()}Ah  ·  ${widget.volts.toInt()}V  ·  $type'),
              trailing: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Change'),
              ),
            ),
          ),
          const SizedBox(height: 16),

          Text(
            'Connected devices  (Total: ${totalWatts().toInt()} W)',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          if (devices.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No devices yet.\nPress "Add device" to choose your devices.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),

          // one card for each device
          for (int i = 0; i < devices.length; i++)
            Card(
              child: ListTile(
                leading: Icon(devices[i].icon, color: Colors.green),
                title: Text(devices[i].name),
                subtitle: Text('${devices[i].watts.toInt()} W'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          if (devices[i].quantity > 1) {
                            devices[i].quantity--;
                          }
                        });
                      },
                    ),
                    Text('${devices[i].quantity}'),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          devices[i].quantity++;
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          devices.removeAt(i);
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: openAddDevices,
            icon: const Icon(Icons.add),
            label: const Text('Add device'),
          ),
        ],
      ),

      // button at the bottom
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          // the button is disabled when there are no devices
          onPressed: devices.isEmpty ? null : goToResult,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text('Calculate backup time',
              style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}
