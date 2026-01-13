import 'package:flutter/material.dart';

class ProcessingOrderModal extends StatefulWidget {
  const ProcessingOrderModal({super.key});

  @override
  State<ProcessingOrderModal> createState() => _ProcessingOrderModalState();
}

class _ProcessingOrderModalState extends State<ProcessingOrderModal> {
  int _stepIndex = 0;

  final List<String> _steps = [
    "Processing payment…",
    "Confirming order…",
    "Finalizing purchase…",
  ];

  @override
  void initState() {
    super.initState();
    _startSteps();
  }

  void _startSteps() async {
    for (int i = 0; i < _steps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
      setState(() => _stepIndex = i);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(24),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),

            const CircularProgressIndicator(
              color: Colors.black,
            ),

            const SizedBox(height: 24),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                _steps[_stepIndex],
                key: ValueKey(_stepIndex),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
