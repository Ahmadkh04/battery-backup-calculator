import 'package:flutter/material.dart';
import 'device.dart';

// Calculates the backup time in hours.
// Formula: (Ah x V x DoD x 0.9) / total watts
double calculateHours(
    double ah, double volts, bool isLithium, List<Device> devices) {
  double totalWatts = 0;
  for (Device d in devices) {
    totalWatts = totalWatts + d.totalWatts();
  }
  if (totalWatts == 0) return 0;

  // DoD: how much of the battery we can use
  double dod;
  if (isLithium) {
    dod = 0.8;
  } else {
    dod = 0.5;
  }

  double efficiency = 0.9; // the inverter loses 10%
  double energy = ah * volts * dod * efficiency; // usable watt-hours
  return energy / totalWatts;
}

// Page 3: shows the result
class ResultPage extends StatelessWidget {
  final double ah;
  final double volts;
  final bool isLithium;
  final List<Device> devices;

  const ResultPage({
    super.key,
    required this.ah,
    required this.volts,
    required this.isLithium,
    required this.devices,
  });

  @override
  Widget build(BuildContext context) {
    double hours = calculateHours(ah, volts, isLithium, devices);

    // change hours to "X h Y min"
    int totalMinutes = (hours * 60).round();
    int h = totalMinutes ~/ 60;
    int m = totalMinutes % 60;

    double totalWatts = 0;
    for (Device d in devices) {
      totalWatts = totalWatts + d.totalWatts();
    }

    // choose the colour and the message
    Color color;
    String message;
    if (hours >= 6) {
      color = Colors.green;
      message = 'You are safe for a long power cut';
    } else if (hours >= 2) {
      color = Colors.orange;
      message = 'OK for a short power cut';
    } else {
      color = Colors.red;
      message = 'Too much load! Remove some devices';
    }

    // the bar is full at 12 hours
    double bar = hours / 12;
    if (bar > 1) bar = 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Result'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Result',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 16),

          // result card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Backup time',
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                Text(
                  '$h h $m min',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: bar,
                  minHeight: 10,
                  color: Colors.white,
                  backgroundColor: Colors.white30,
                ),
                const SizedBox(height: 12),
                Text(message, style: const TextStyle(color: Colors.white)),
                Text('Total load: ${totalWatts.toInt()} W',
                    style: const TextStyle(color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Text('Where the power goes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),

          // percentage of each device
          for (Device d in devices)
            Card(
              child: ListTile(
                leading: Icon(d.icon, color: Colors.green),
                title: Text('${d.name} x${d.quantity}'),
                subtitle: LinearProgressIndicator(
                  value: d.totalWatts() / totalWatts,
                  color: Colors.green,
                ),
                trailing: Text(
                    '${(d.totalWatts() / totalWatts * 100).round()}%'),
              ),
            ),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  // back to page 2
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 50)),
                child: const Text('Edit devices'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // back to page 1
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 50),
                ),
                child: const Text('Start over'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
