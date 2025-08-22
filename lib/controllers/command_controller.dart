import '../services/bluetooth_service.dart';

class CommandController {
  final bluetooth = BluetoothService();

  void send(String command) {
    bluetooth.sendCommand(command);
  }

  void toggleBluetooth(bool on) {
    if (on) {
      bluetooth.enableBluetooth();
    } else {
      bluetooth.disconnect();
    }
  }
}
