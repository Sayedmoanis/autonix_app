import 'dart:convert';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BluetoothService {
  BluetoothDevice? _device;
  BluetoothCharacteristic? _characteristic;
  bool _isConnected = false;

  /// تفعيل البلوتوث وبدء الفحص
  Future<void> enableBluetooth() async {
    final state = await FlutterBluePlus.adapterState.first;

    if (state != BluetoothAdapterState.on) {
      print("❌ شغّل البلوتوث يدويًا");
      return;
    }

    print("✅ البلوتوث شغال - بدء الفحص...");
    FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));

    FlutterBluePlus.scanResults.listen((results) async {
      for (var r in results) {
        // تأكد من اسم الجهاز - ممكن تعدل حسب نوع بلوتوث عربيتك
        if (r.device.name.contains("HC") || r.device.name.isNotEmpty) {
          await connect(r.device);
          FlutterBluePlus.stopScan();
          break;
        }
      }
    });
  }

  /// الاتصال بالجهاز
  Future<void> connect(BluetoothDevice device) async {
    if (_isConnected) {
      print("🔄 الجهاز متوصل بالفعل");
      return;
    }

    try {
      _device = device;
      print("🔗 جاري الاتصال بـ ${device.name}...");
      await device.connect();
      _isConnected = true;

      var services = await device.discoverServices();
      for (var service in services) {
        for (var c in service.characteristics) {
          if (c.properties.write) {
            _characteristic = c;
            print("✅ تم العثور على خاصية قابلة للكتابة");
            return;
          }
        }
      }

      print("⚠️ لم يتم العثور على خاصية للكتابة");
    } catch (e) {
      print("❌ فشل الاتصال: $e");
    }
  }

  /// إرسال أوامر
  Future<void> sendCommand(String command) async {
    if (_characteristic != null && _isConnected) {
      final bytes = utf8.encode(command);
      await _characteristic!.write(bytes, withoutResponse: true);
      print("📤 Sent: $command");
    } else {
      print("⚠️ لم يتم الاتصال أو لا توجد خاصية للكتابة");
    }
  }

  /// قطع الاتصال
  Future<void> disconnect() async {
    if (_device != null && _isConnected) {
      await _device!.disconnect();
      print("🔌 تم فصل الاتصال");
    }
    _device = null;
    _characteristic = null;
    _isConnected = false;
  }
}
