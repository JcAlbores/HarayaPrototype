import 'package:flutter/material.dart';
import 'dart:ui';

import '../models/product.dart';
import '../utils/app_state.dart';
import 'cart_screen.dart';
import 'ar_intro_screen.dart';
import 'home_screen.dart';
import 'wishlist_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';


class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool isDescriptionExpanded = false;
  bool isSpecsExpanded = false;


  // ---- GLOBAL STATE CHECKS (always accurate) ----
  bool get isInCart =>
      cartItems.any((p) => p.id == widget.product.id);

  bool get isWishlistedNow =>
      isWishlisted(widget.product.id);

  // ---- Wishlist toggle ----
  void _toggleWishlistSnack() {
    final wasWishlisted = isWishlistedNow;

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
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ---- Cart toggle ----
void _toggleCart() {
  final wasInCart = isInCart;

  setState(() {
    if (wasInCart) {
      cartItems.removeWhere((p) => p.id == widget.product.id);
    } else {
      cartItems.add(widget.product);
    }
  });

  final messenger = ScaffoldMessenger.of(context);

  // Clear any existing snackbars
  messenger.clearSnackBars();

final snackBar = SnackBar(
  content: Text(
    wasInCart ? "Item removed from cart" : "Item added to cart",
    style: const TextStyle(color: Colors.white),
  ),
  duration: const Duration(seconds: 1),

  // ✅ flat, edge-to-edge look
  behavior: SnackBarBehavior.fixed,
  backgroundColor: Colors.black87,
  elevation: 0,

  action: SnackBarAction(
    label: "VIEW CART",
    textColor: Colors.white,
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CartScreen()),
      );
    },
  ),
);

  messenger.showSnackBar(snackBar);

  // 🔑 FORCE AUTO-DISMISS AFTER 1 SECOND
  Future.delayed(const Duration(seconds: 3), () {
    if (!mounted) return;
    messenger.hideCurrentSnackBar();
  });
}


  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Colors.white,

      // ================= TOP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Icon(Icons.share, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),

      // ================= BODY =================
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // IMAGE + TRY IT LIVE
          Stack(
            children: [
              // ---- BLURRED BACKGROUND IMAGE ----
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    product.imagePath!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // ---- BLUR FILTER ----
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      color: Colors.black.withOpacity(0.15),
                    ),
                  ),
                ),
              ),

              // ---- MAIN PRODUCT IMAGE ----
              Container(
                height: 260,
                alignment: Alignment.center,
                child: Image.asset(
                  product.imagePath!,
                  fit: BoxFit.contain,
                ),
              ),

                            Positioned(
                bottom: 12,
                right: 12,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ARIntroScreen(product: product),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(
                    Icons.camera_alt,
                    size: 18,
                    color: Colors.white,
                  ),
                  label: const Text(
                    "Try it Live",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),


          const SizedBox(height: 24),

          // ORIGIN / PRICE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(product.origin,
                style: const TextStyle(color: Colors.black54)),
              Text("Price",
                  style:
                      const TextStyle(fontSize: 14, color: Colors.black54)),
            ],
          ),
          const SizedBox(height: 4),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                product.name,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                "A\$ ${product.price.toStringAsFixed(2)}",
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          // const SizedBox(height: 6),
          // Text(product.origin,
          //     style: const TextStyle(color: Colors.black54)),

          const SizedBox(height: 16),

          // DESCRIPTION
          const Text(
            "Description",
            style:
                TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),

          Text(
            isDescriptionExpanded
                ? product.description
                : (product.description.length > 70
                    ? "${product.description.substring(0, 70)}..."
                    : product.description),
            style: const TextStyle(color: Colors.black87),
          ),

          GestureDetector(
            onTap: () =>
                setState(() => isDescriptionExpanded =
                    !isDescriptionExpanded),
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                isDescriptionExpanded
                    ? "Read Less"
                    : "Read More",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ADD TO CART + WISHLIST
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _toggleCart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isInCart ? Colors.grey[800] : Colors.black,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(
                    isInCart
                        ? Icons.check_circle
                        : Icons.shopping_cart,
                    color: Colors.white,
                  ),
                  label: Text(
                    isInCart ? "Added to Cart" : "Add to Cart",
                    style:
                        const TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black),
                ),
                child: IconButton(
                  icon: Icon(
                    isWishlistedNow
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: isWishlistedNow
                        ? Colors.red
                        : Colors.black,
                  ),
                  onPressed: _toggleWishlistSnack,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          // ================= PRODUCT SPECIFICATIONS =================
          const Text(
            "Product Specifications",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---- Always visible specs ----
              const _SpecRow(
                label: "Material",
                value: "Water-transfer tattoo paper",
              ),
              const _SpecRow(
                label: "Ink",
                value: "Skin-safe, non-toxic ink",
              ),
              const _SpecRow(
                label: "Size",
                value: "8 × 5 cm (3.1 × 2 in)",
              ),

              // ---- Expanded-only specs ----
              if (isSpecsExpanded) ...[
                const SizedBox(height: 4),
                const _SpecRow(
                  label: "Longevity",
                  value: "Lasts 3–5 days",
                ),
                const _SpecRow(
                  label: "Application",
                  value: "Apply with water, dries in 30 seconds",
                ),
                const _SpecRow(
                  label: "After Care",
                  value: "Avoid rubbing, pat dry after shower",
                ),
              ],

              // ---- Read more / less ----
              GestureDetector(
                onTap: () {
                  setState(() {
                    isSpecsExpanded = !isSpecsExpanded;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    isSpecsExpanded ? "Read Less" : "Read More",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          // REVIEWS (retained)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Reviews",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600)),
              Text(
                "View All",
                style: TextStyle(
                  color: Colors.black54,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text("Sheila Jones",
                        style:
                            TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text("07/01/2026",
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.black54)),
                    SizedBox(height: 6),
                    Text(
                        "I love the design and I have never felt so close to my roots! It is great to have this and show my tattoo artist as inspiration to my next real tattoo."),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Column(
                children: [
                  Text("4.0",
                      style:
                          TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 2),
                  Icon(Icons.star,
                      color: Colors.amber, size: 16),
                ],
              ),
            ],
          ),
        ],
      ),

      // ================= BOTTOM NAV =================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFFA25D34),
        unselectedItemColor: Colors.black54,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const HomeScreen(username: "User"),
                ),
              );
              break;
            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const WishlistScreen(),
                ),
              );
              break;
            case 2:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const SearchScreen(),
                ),
              );
              break;
            case 3:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const CartScreen(),
                ),
              );
              break;
            case 4:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfileScreen(),
                ),
              );
              break;
          }
        },
        items: [
          const BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          const BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: "Wishlist"),
          const BottomNavigationBarItem(
              icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.shopping_cart),
                if (cartItems.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        cartItems.length.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            label: "Cart",
          ),
          const BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Me"),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;

  const _SpecRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

