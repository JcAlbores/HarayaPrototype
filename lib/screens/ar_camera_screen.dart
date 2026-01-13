import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
// import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';
import '../utils/app_state.dart';
import 'cart_screen.dart';
import 'ar_onboarding_overlay.dart';

const String kHasSeenAROnboarding = "has_seen_ar_onboarding";
bool hasSeenAROnboarding = false;


class ARCameraScreen extends StatefulWidget {
  final Product product;

  const ARCameraScreen({super.key, required this.product});
  

  @override
  State<ARCameraScreen> createState() => _ARCameraScreenState();
}

class _ARCameraScreenState extends State<ARCameraScreen> {
  CameraController? _cameraController;
  bool _isCameraReady = false;
  bool showOnboarding = false;
  bool showTattooOverlay = false;
  bool showScanning = false;
  



  Offset tattooPosition = const Offset(120, 300);
  //bool showHint = true;

  // --- Global state getters ---
  bool get isInCart =>
      cartItems.any((item) => item.id == widget.product.id);

  bool get isWishlisted =>
      wishlistIds.contains(widget.product.id);

  @override
  void initState() {
    super.initState();
    _initCamera();
    // _checkAROnboarding();
    if (!hasSeenAROnboarding) {
      showOnboarding = true;
    } else {
      // Skip onboarding → go straight to scanning + tattoo
      _startARFlow(skipOnboarding: true);
    }
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    _cameraController = CameraController(
      cameras.first,
      ResolutionPreset.medium,
      enableAudio: false,
    );
    await _cameraController!.initialize();
    if (mounted) setState(() => _isCameraReady = true);
  }

  // Future<void> _checkAROnboarding() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final hasSeen = prefs.getBool(kHasSeenAROnboarding) ?? false;

  //   if (!hasSeen) {
  //     setState(() {
  //       showOnboarding = true;
  //     });
  //   }
  // }

  // Future<void> _completeOnboarding() async {
  //   //final prefs = await SharedPreferences.getInstance();
  //   //await prefs.setBool(kHasSeenAROnboarding, true);

  //   setState(() {
  //     showOnboarding = false;
  //   });

  //   // Delay tattoo overlay appearance
  //   _showTattooWithDelay();
  // }

  // void _showTattooWithDelay() {
  //   Future.delayed(const Duration(seconds: 1), () {
  //     if (mounted) {
  //       setState(() {
  //         showTattooOverlay = true; // your existing flag
  //       });
  //     }
  //   });
  // }




  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  // ---- Exit confirmation ----
  Future<bool> _confirmExit() async {
    return await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Exit Try it Live?"),
            content: const Text("Your current preview will be lost."),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text("Exit"),
              ),
            ],
          ),
        ) ??
        false;
  }

  // ---- Cart toggle (GLOBAL, PDP-consistent) ----
  void _toggleCart() {
    final wasInCart = isInCart;

    setState(() {
      if (wasInCart) {
        cartItems.removeWhere(
          (item) => item.id == widget.product.id,
        );
      } else {
        cartItems.add(widget.product);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasInCart
              ? "Item removed from cart"
              : "Item added to cart",
        ),
        action: SnackBarAction(
          label: "View Cart",
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            );
          },
        ),
      ),
    );
  }

  // ---- Wishlist toggle (GLOBAL) ----
  void _toggleWishlist() {
    final wasWishlisted = isWishlisted;

    setState(() {
      toggleWishlist(widget.product.id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasWishlisted
              ? "Removed from wishlist"
              : "Added to wishlist",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _confirmExit,
      child: Scaffold(
        backgroundColor: Colors.black,

        // ---- Top bar (visibility fixed) ----
        appBar: AppBar(
          backgroundColor: Colors.white.withOpacity(0.95),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () async {
              if (await _confirmExit()) Navigator.pop(context);
            },
          ),
          title: const Text(
            "Try it Live",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),

        body: !_isCameraReady
            ? const Center(child: CircularProgressIndicator())
            : Stack(
              
                children: [
                  // CAMERA + AR CONTENT
                  Positioned.fill(
                    child: CameraPreview(_cameraController!),
                  ),
                  // if (showOnboarding)
                  //   AROnboardingOverlay(
                  //     onFinish: _completeOnboarding,
                  //   ),
                  // if (showOnboarding)
                  //   AROnboardingOverlay(
                  //     onFinish: () {
                  //       setState(() {
                  //         showOnboarding = false;
                  //       });
                  //     },
                  //   ),
                  // if (showOnboarding)
                  //   AROnboardingOverlay(
                  //     onFinish: () {
                  //       setState(() {
                  //         showOnboarding = false;
                  //       });
                  //     },
                  //   ),



                  // ================= SCATTERED SCANNING DOTS =================
                  if (showScanning)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Stack(
                          children: List.generate(
                            18, // number of dots (tweakable)
                            (index) {
                              final random = index * 37; // deterministic pseudo-random
                              final top = (random % 100) * 0.01;
                              final left = ((random * 13) % 100) * 0.01;

                              return Positioned(
                                top: MediaQuery.of(context).size.height * top,
                                left: MediaQuery.of(context).size.width * left,
                                child: _ScanningDot(
                                  delay: index * 120,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),


                  // ================= AR SCANNING INDICATOR =================
                  if (showScanning)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Animated dots
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  5,
                                  (index) => Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    child: _ScanningDot(delay: index * 150),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                "Analysing surface…",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),


                  // ================= TATTOO OVERLAY (ONLY AFTER ONBOARDING) =================
                  if (!showOnboarding && showTattooOverlay)
                    Positioned(
                      left: tattooPosition.dx,
                      top: tattooPosition.dy,
                      child: GestureDetector(
                        onPanUpdate: (details) {
                          setState(() {
                            tattooPosition += details.delta;
                          });
                        },
                        child: AnimatedOpacity(
                          opacity: showTattooOverlay ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 500),
                          child: widget.product.arOverlayImage != null
                              ? Image.asset(
                                  widget.product.arOverlayImage!,
                                  width: 120,
                                )
                              : const SizedBox(),
                        ),
                      ),
                    ),


                  // ---- Bottom product panel ----
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Product info
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.product.origin,
                                    style: const TextStyle(
                                        color: Colors.black54),
                                  ),
                                  Text(
                                    widget.product.name,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                "A\$ ${widget.product.price.toStringAsFixed(0)}",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              // ---- Add to Cart ----
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _toggleCart,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    padding:
                                        const EdgeInsets.symmetric(
                                            vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(12),
                                    ),
                                  ),
                                  icon: Icon(
                                    isInCart
                                        ? Icons.check
                                        : Icons.shopping_cart,
                                    color: Colors.white,
                                  ),
                                  label: Text(
                                    isInCart
                                        ? "Added to Cart"
                                        : "Add to Cart",
                                    style: const TextStyle(
                                        color: Colors.white),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 8),

                              // ---- Wishlist ----
                              IconButton(
                                icon: Icon(
                                  isWishlisted
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isWishlisted
                                      ? Colors.red
                                      : Colors.black,
                                ),
                                onPressed: _toggleWishlist,
                              ),

                              // ---- Capture photo (prototype only) ----
                              IconButton(
                                icon:
                                    const Icon(Icons.camera_alt),
                                onPressed: () {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "Image saved to gallery"),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 50),
                        ],
                      ),
                    ),
                  ),

                  // ================= AR ONBOARDING =================
                  if (showOnboarding)
                    AROnboardingOverlay(
                      onFinish: () {
                        setState(() {
                          // showOnboarding = false;
                          // showScanning = true;
                          _startARFlow();
                        });

                        // Simulate AR scanning (dots)
                        Future.delayed(const Duration(seconds: 2), () {
                          if (mounted) {
                            setState(() {
                              showScanning = false;
                              showTattooOverlay = true; // tattoo appears AFTER scan
                            });
                          }
                        });
                      },

                    ),


                ],
              ),
      ),
    );
  }

  void _startARFlow({bool skipOnboarding = false}) {
    if (skipOnboarding) {
      showScanning = true;
    }

    if (!skipOnboarding) {
      hasSeenAROnboarding = true; // 🔒 lock onboarding forever
      showOnboarding = false;
      showScanning = true;
    }

    // Simulate AR scan
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      setState(() {
        showScanning = false;
      });

      // Tattoo fades in after scan
      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;

        setState(() {
          showTattooOverlay = true;
        });
      });
    });
  }



}

class _ScanningDot extends StatefulWidget {
  final int delay;

  const _ScanningDot({required this.delay});

  @override
  State<_ScanningDot> createState() => _ScanningDotState();
}

class _ScanningDotState extends State<_ScanningDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _animation = Tween<double>(begin: 0.3, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        width: 10,
        height: 10,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

