import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/sensor_controller.dart';

class SensorPage extends StatelessWidget {
  SensorPage({Key? key}) : super(key: key);

  final SensorController controller = Get.put(SensorController(), permanent: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Sensors'),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSensorCard(
              title: 'Gyroscope (rad/s)',
              children: [
                Obx(() => _buildDataRow('X-Axis', controller.gyroX.value.toStringAsFixed(3))),
                Obx(() => _buildDataRow('Y-Axis', controller.gyroY.value.toStringAsFixed(3))),
                Obx(() => _buildDataRow('Z-Axis', controller.gyroZ.value.toStringAsFixed(3))),
              ],
            ),
            const SizedBox(height: 24),

            _buildSensorCard(
              title: 'Step Counter',
              children: [
                Obx(() {
                  if (controller.pedometerError.value) {
                    return const Text(
                      '⚠️ Permission denied or not supported',
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    );
                  }
                  return Text(
                    controller.stepCount.value.toString(),
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                    textAlign: TextAlign.center,
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSensorCard({required String title, required List<Widget> children}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}