// import 'package:flutter/material.dart';

// class AROnboardingOverlay extends StatefulWidget {
//   final VoidCallback onFinish;

//   const AROnboardingOverlay({
//     super.key,
//     required this.onFinish,
//   });

//   @override
//   State<AROnboardingOverlay> createState() => _AROnboardingOverlayState();
// }

// class _AROnboardingOverlayState extends State<AROnboardingOverlay> {
//   int currentStep = 0;

//   final List<_OnboardingStep> steps = [
//     _OnboardingStep(
//       title: "Move your camera",
//       description:
//           "Point your camera at your skin and make sure it is well lit.",
//       alignment: Alignment.topCenter,
//       icon: Icons.camera_alt,
//     ),
//     _OnboardingStep(
//       title: "Drag the design",
//       description:
//           "Drag the tattoo to position it exactly where you want it.",
//       alignment: Alignment.center,
//       icon: Icons.open_with,
//     ),
//     _OnboardingStep(
//       title: "Capture your look",
//       description:
//           "Tap the camera button to save your preview to your device.",
//       alignment: Alignment.bottomCenter,
//       icon: Icons.camera,
//     ),
//   ];

//   void _next() {
//     if (currentStep < steps.length - 1) {
//       setState(() => currentStep++);
//     } else {
//       widget.onFinish();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//   final step = steps[currentStep];
//   final totalSteps = steps.length;

//   return AnimatedOpacity(
//     opacity: 1,
//     duration: const Duration(milliseconds: 300),
//     child: Container(
//       color: Colors.black.withOpacity(0.8), // overlays EVERYTHING
//       child: SafeArea(
//         child: Stack(
//           children: [
//             // SKIP BUTTON
//             Positioned(
//               top: 12,
//               right: 12,
//               child: TextButton(
//                 onPressed: widget.onFinish,
//                 child: const Text(
//                   "Skip",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),

//             // CENTER TOOLTIP (ALL STEPS)
//             Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // STEP INDICATOR
//                     Text(
//                       "Step ${currentStep + 1} of $totalSteps",
//                       style: const TextStyle(
//                         color: Colors.white70,
//                         fontSize: 13,
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     Icon(
//                       step.icon,
//                       size: 48,
//                       color: Colors.white,
//                     ),

//                     const SizedBox(height: 16),

//                     Text(
//                       step.title,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),

//                     const SizedBox(height: 8),

//                     Text(
//                       step.description,
//                       style: const TextStyle(
//                         color: Colors.white70,
//                         fontSize: 14,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),

//                     const SizedBox(height: 24),

//                     ElevatedButton(
//                       onPressed: _next,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.white,
//                         foregroundColor: Colors.black,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                       ),
//                       child: Text(
//                         currentStep == totalSteps - 1
//                             ? "Got it"
//                             : "Next",
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }

// }

// class _OnboardingStep {
//   final String title;
//   final String description;
//   final Alignment alignment;
//   final IconData icon;

//   _OnboardingStep({
//     required this.title,
//     required this.description,
//     required this.alignment,
//     required this.icon,
//   });
// }

import 'package:flutter/material.dart';

class AROnboardingOverlay extends StatefulWidget {
  final VoidCallback onFinish;

  const AROnboardingOverlay({
    super.key,
    required this.onFinish,
  });

  @override
  State<AROnboardingOverlay> createState() => _AROnboardingOverlayState();
}

class _AROnboardingOverlayState extends State<AROnboardingOverlay> {
  int currentStep = 0;

  final List<_OnboardingStep> steps = [
    _OnboardingStep(
      title: "Move your camera",
      description:
          "Point your camera at your skin and make sure it is well lit.",
      icon: Icons.camera_alt,
    ),
    _OnboardingStep(
      title: "Drag the design",
      description:
          "Drag the tattoo to position it exactly where you want it.",
      icon: Icons.open_with,
    ),
    _OnboardingStep(
      title: "Capture your look",
      description:
          "Tap the camera button to save your preview.",
      icon: Icons.camera,
    ),
  ];

  void _next() {
    if (currentStep < steps.length - 1) {
      setState(() => currentStep++);
    } else {
      widget.onFinish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = steps[currentStep];
    return Container(
      color: Colors.black.withOpacity(0.75),
      child: SafeArea(
        child: Stack(
          children: [
            // ---------- SKIP ----------
            Positioned(
              top: 12,
              right: 12,
              child: TextButton(
                onPressed: widget.onFinish,
                child: const Text(
                  "Skip",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            // ---------- CENTERED STEPS ----------
            // Center(
            //   child: IndexedStack(
            //     index: currentStep,
            //     children: List.generate(
            //       steps.length,
            //       (index) {
            //         final step = steps[index];

            //         return Padding(
            //           padding: const EdgeInsets.all(24),
            //           child: Column(
            //             mainAxisSize: MainAxisSize.min,
            //             children: [
            //               Icon(
            //                 step.icon,
            //                 size: 48,
            //                 color: Colors.white,
            //               ),
            //               const SizedBox(height: 16),

            //               Text(
            //                 "Step ${currentStep + 1} of ${steps.length}",
            //                 style: const TextStyle(
            //                   color: Colors.white70,
            //                   fontSize: 12,
            //                 ),
            //               ),
            //               const SizedBox(height: 8),

            //               Text(
            //                 step.title,
            //                 style: const TextStyle(
            //                   color: Colors.white,
            //                   fontSize: 20,
            //                   fontWeight: FontWeight.bold,
            //                 ),
            //                 textAlign: TextAlign.center,
            //               ),
            //               const SizedBox(height: 8),

            //               Text(
            //                 step.description,
            //                 style: const TextStyle(
            //                   color: Colors.white70,
            //                   fontSize: 14,
            //                 ),
            //                 textAlign: TextAlign.center,
            //               ),
            //               const SizedBox(height: 20),

            //               ElevatedButton(
            //                 onPressed: _next,
            //                 style: ElevatedButton.styleFrom(
            //                   backgroundColor: Colors.white,
            //                   foregroundColor: Colors.black,
            //                   shape: RoundedRectangleBorder(
            //                     borderRadius: BorderRadius.circular(20),
            //                   ),
            //                 ),
            //                 child: Text(
            //                   currentStep == steps.length - 1
            //                       ? "Got it"
            //                       : "Next",
            //                 ),
            //               ),
            //             ],
            //           ),
            //         );
            //       },
            //     ),
            //   ),
            // ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Step ${currentStep + 1} of ${steps.length}",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Icon(
                      step.icon,
                      size: 48,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 16),

                    Text(
                      step.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),

                    Text(
                      step.description,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: _next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        currentStep == steps.length - 1 ? "Got it" : "Next",
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

class _OnboardingStep {
  final String title;
  final String description;
  final IconData icon;

  _OnboardingStep({
    required this.title,
    required this.description,
    required this.icon,
  });
}
