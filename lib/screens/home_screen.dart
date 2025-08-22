import 'package:control_car_app/widgets/direction_buttons.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vibration/vibration.dart';

import '../controllers/command_controller.dart';
import '../widgets/settings_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CommandController commandController = CommandController();
  double _speedValue = 1;

  void _onSpeedChanged(double value) {
    setState(() => _speedValue = value);
    commandController.send('V${value.toInt()}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2C3E50),
        elevation: 6,
        shadowColor: Colors.black.withOpacity(0.5),
        title: Text(
          'Autonix App',
          style: GoogleFonts.lobster(
            color: Colors.white,
            fontSize: 25,
            letterSpacing: 1.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () => showDialog(
              context: context,
              builder: (_) => SettingsDialog(controller: commandController),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // 🔹 Background overlay (dark)
          Positioned.fill(
            child: Container(color: const Color(0xFF2C3E50)),
          ),

          // 🔹 Main content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // 🔹 Direction buttons
                DirectionButtons(controller: commandController),

                const SizedBox(height: 20),

                // 🔹 Update Button with vibration
                ElevatedButton(
                  onPressed: () async {
                    if (await Vibration.hasVibrator()) {
                      Vibration.vibrate(duration: 40);
                    }
                    commandController.send('UPDATE');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Update',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Speed Label
                Text(
                  'Speed: ${_speedValue.toInt()}',
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),

                // 🔹 Slider with styling
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: Colors.white,
                    inactiveTrackColor: Colors.white30,
                    thumbColor: Colors.white,
                    overlayColor: Colors.white24,
                    valueIndicatorColor: Colors.white,
                    valueIndicatorTextStyle: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: Slider(
                    value: _speedValue,
                    onChanged: _onSpeedChanged,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    label: _speedValue.toInt().toString(),
                  ),
                ),

                // 🔹 Car image and logo
                Center(
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/Untitled-222 (1).png',
                        width: 200,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 100),
                        child: Image.asset(
                          'assets/images/Untitled-12.png',
                          width: 200,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
