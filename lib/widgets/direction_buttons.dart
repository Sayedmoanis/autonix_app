import 'dart:async';

import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

import '../controllers/command_controller.dart';

class DirectionButtons extends StatelessWidget {
  final CommandController controller;

  const DirectionButtons({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    double size = 260;

    return Center(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              const Color.fromARGB(255, 254, 254, 255),
              const Color.fromARGB(255, 247, 234, 234)
            ],
            center: Alignment.center,
            radius: 0.85,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            _buildButton(Icons.arrow_upward, Offset(0, -1), 'W'),
            _buildButton(Icons.arrow_downward, Offset(0, 1), 'S'),
            _buildButton(Icons.arrow_forward, Offset(1, 0), 'D'),
            _buildButton(Icons.arrow_back, Offset(-1, 0), 'A'),
            _buildButton(Icons.north_east, Offset(0.7, -0.7), 'E'),
            _buildButton(Icons.north_west, Offset(-0.7, -0.7), 'Q'),
            _buildButton(Icons.south_east, Offset(0.7, 0.7), 'C'),
            _buildButton(Icons.south_west, Offset(-0.7, 0.7), 'Z'),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(IconData icon, Offset offset, String command) {
    return _AnimatedDirectionButton(
      icon: icon,
      offset: offset,
      command: command,
      controller: controller,
    );
  }
}

class _AnimatedDirectionButton extends StatefulWidget {
  final IconData icon;
  final Offset offset;
  final String command;
  final CommandController controller;

  const _AnimatedDirectionButton({
    required this.icon,
    required this.offset,
    required this.command,
    required this.controller,
  });

  @override
  State<_AnimatedDirectionButton> createState() =>
      _AnimatedDirectionButtonState();
}

class _AnimatedDirectionButtonState extends State<_AnimatedDirectionButton> {
  bool _isPressed = false;
  Timer? _vibrationTimer;

  static const double center = 130;
  static const double radius = 95;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: center + radius * widget.offset.dx - 25,
      top: center + radius * widget.offset.dy - 25,
      child: Material(
        color: const Color.fromARGB(245, 15, 15, 15),
        shape: const CircleBorder(),
        child: InkWell(
          onTapDown: (_) async {
            widget.controller.send(widget.command);
            if (await Vibration.hasVibrator()) {
              _vibrationTimer?.cancel();
              _vibrationTimer =
                  Timer.periodic(const Duration(milliseconds: 100), (_) {
                Vibration.vibrate(duration: 40);
              });
            }
            setState(() => _isPressed = true);
          },
          onTapUp: (_) {
            _vibrationTimer?.cancel();
            setState(() => _isPressed = false);
          },
          onTapCancel: () {
            _vibrationTimer?.cancel();
            setState(() => _isPressed = false);
          },
          customBorder: const CircleBorder(),
          splashColor: const Color.fromARGB(59, 222, 222, 222),
          child: AnimatedScale(
            scale: _isPressed ? 0.9 : 1.0,
            duration: const Duration(milliseconds: 100),
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isPressed
                    ? const Color.fromARGB(255, 178, 182, 186)
                    : const Color.fromARGB(255, 197, 202, 210),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: Icon(widget.icon, color: Colors.white, size: 26),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _vibrationTimer?.cancel();
    super.dispose();
  }
}
