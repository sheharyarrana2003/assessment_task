import 'dart:async';

import 'package:get/get.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:pedometer/pedometer.dart';

class SensorController extends GetxController {
  var gyroX = 0.0.obs;
  var gyroY = 0.0.obs;
  var gyroZ = 0.0.obs;

  var stepCount = 0.obs;
  var pedometerError = false.obs;

  StreamSubscription? _gyroSub;
  StreamSubscription<StepCount>? _stepSub;

  @override
  void onInit() {
    startGyroscope();
    startPedometer();
    super.onInit();
  }

  @override
  void onClose() {
    _gyroSub?.cancel();
    _stepSub?.cancel();
    super.onClose();
  }

  void startGyroscope() {
    _gyroSub = gyroscopeEvents.listen(
          (event) {
        gyroX.value = event.x;
        gyroY.value = event.y;
        gyroZ.value = event.z;
      },
      onError: (error) {
      },
    );
  }

  void startPedometer() {
    _stepSub = Pedometer.stepCountStream.listen(
          (StepCount stepData) {
        stepCount.value = stepData.steps;
        pedometerError.value = false;
      },
      onError: (error) {
        pedometerError.value = true;
        stepCount.value = 0;
      },
    );
  }
}