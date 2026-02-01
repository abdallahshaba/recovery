import 'package:flutter/material.dart';
import 'dart:async';

class BreathingExerciseScreen extends StatefulWidget {
  const BreathingExerciseScreen({super.key});

  @override
  State<BreathingExerciseScreen> createState() => _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen> {
  int _countdown = 4;
  String _phase = 'استعد...';
  bool _isRunning = false;
  Timer? _timer;

  void _startExercise() {
    setState(() => _isRunning = true);
    _runCycle();
  }

  void _runCycle() {
    _runPhase('استنشق', 4, () {
      _runPhase('احبس', 7, () {
        _runPhase('أخرج', 8, () {
          if (_isRunning) _runCycle();
        });
      });
    });
  }

  void _runPhase(String phase, int seconds, VoidCallback onComplete) {
    setState(() {
      _phase = phase;
      _countdown = seconds;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 1) {
        setState(() => _countdown--);
      } else {
        timer.cancel();
        onComplete();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تمارين التنفس')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_phase, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            Text('$_countdown', style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold)),
            const SizedBox(height: 50),
            if (!_isRunning)
              ElevatedButton(
                onPressed: _startExercise,
                child: const Text('ابدأ التمرين'),
              )
            else
              ElevatedButton(
                onPressed: () {
                  setState(() => _isRunning = false);
                  _timer?.cancel();
                },
                child: const Text('إيقاف'),
              ),
          ],
        ),
      ),
    );
  }
}