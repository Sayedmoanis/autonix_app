import 'package:flutter/material.dart';

import '../controllers/command_controller.dart';

class SettingsDialog extends StatefulWidget {
  final CommandController controller;

  const SettingsDialog({super.key, required this.controller});

  @override
  State<SettingsDialog> createState() => _SettingsDialogState();
}

class _SettingsDialogState extends State<SettingsDialog> {
  bool bluetoothOn = false;
  bool wifiOn = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Settings'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SwitchListTile(
            title: const Text("Bluetooth ON/OFF"),
            value: bluetoothOn,
            onChanged: (val) {
              setState(() => bluetoothOn = val);
              widget.controller.toggleBluetooth(val);
            },
          ),
          SwitchListTile(
            title: const Text("WiFi ON/OFF"),
            value: wifiOn,
            onChanged: (val) {
              setState(() => wifiOn = val);
              if (val) {
                widget.controller
                    .send('N'); // Send حرف معين عند تفعيل الواي فاي
              }
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Close"),
        )
      ],
    );
  }
}
