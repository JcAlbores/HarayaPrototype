
import 'package:flutter/material.dart';

import '../data/sample_products.dart';
import '../models/product.dart';
import '../utils/app_state.dart';
import '../utils/logout_helper.dart';

import 'notifications_screen.dart';
import 'origin_screen.dart';
import 'new_arrivals_screen.dart';
import 'search_screen.dart';
import 'product_details_screen.dart';
import 'order_history_screen.dart';
import 'wishlist_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: _buildAppBar(context),
      body: _buildBody(context),
      bottomNavigationBar: _buildBottomNav(),
    );
  }
  // only new arrival products to display
  List<Product> get newArrivalProducts {
    return sampleProducts
        .where((product) => product.isNewArrival)
        .toList();
  }


// ================= APP BAR =================
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),

      // LOGO INSTEAD OF TEXT
      title: Image.asset(
        'assets/images/haraya_logo.png',
        height: 60, // adjust if needed
        fit: BoxFit.contain,
      ),

      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const NotificationsScreen(),
              ),
            );
          },
        ),
      ],
    );
  }


  // ================= DRAWER =================
  Drawer _buildDrawer() {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---- Back / Close ----
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),

            // ---- Brand ----
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Haraya",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ---- Profile ----
            _drawerItem(
              Icons.person_outline,
              "Profile",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
              },
            ),

            // ---- Order History ----
            _drawerItem(
              Icons.shopping_bag_outlined,
              "My Orders",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OrderHistoryScreen(),
                  ),
                );
              },
            ),

            // ---- Wishlist ----
            _drawerItem(
              Icons.favorite_border,
              "Wishlist",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WishlistScreen(),
                  ),
                );
              },
            ),

            // ---- Settings (placeholder) ----
            _drawerItem(
              Icons.settings_outlined,
              "Settings",
            ),

            const Spacer(),
            const Divider(),

            // ---- Logout ----
            _drawerItem(
              Icons.logout,
              "Logout",
              onTap: () {
                Navigator.pop(context); // close drawer
                showLogoutConfirmation(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // ================= DRAWER ITEM =================
  Widget _drawerItem(
    IconData icon,
    String label, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: onTap,
    );
  }



  // ================= BODY =================
  Widget _buildBody(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          "Hi, ${widget.username}! 👋",
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text(
          "Welcome to Haraya",
          style: TextStyle(color: Colors.black54),
        ),
        const SizedBox(height: 20),

        // SEARCH BAR (tap to open SearchScreen)
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchScreen()),
            );
          },
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black26),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.black54),
                SizedBox(width: 8),
                Text(
                  "Search tattoos, styles, creators…",
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 30),

        _sectionHeader("Tattoo Origins"),
        const SizedBox(height: 12),

        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _originChip(context, "Cordillera"),
              _originChip(context, "Visayas"),
              _originChip(context, "Lumad"),
            ],
          ),
        ),

        const SizedBox(height: 30),

        _sectionHeader(
          "New Arrivals",
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NewArrivalsScreen()),
            );
          },
        ),
        const SizedBox(height: 16),


        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: newArrivalProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final product = newArrivalProducts[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailsScreen(product: product),
                  ),
                ).then((_) => setState(() {}));
              },
              child: _productCard(product),
            );
          },
        ),

      ],
    );
  }

  Widget _originChip(BuildContext context, String name) {
    return GestureDetector(
      onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => OriginScreen(originName: name)),
      ).then((_) {
        setState(() {}); // ✅ forces Home to refresh wishlist icons
      });

      },
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFF2F3F5), // light grey pill
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          name,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ),
    );
  }


  Widget _sectionHeader(String title, {VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (onTap != null)
          GestureDetector(
            onTap: onTap,
            child: const Text(
              "View all",
              style: TextStyle(
                color: Colors.black54,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
      ],
    );
  }

  Widget _productCard(Product product) {
    final wished = isWishlisted(product.id);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          
          Expanded(
            child: Stack(
              children: [
                // PRODUCT IMAGE
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.black12,
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: product.imagePath != null
                      ? Image.asset(
                          product.imagePath!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        )
                      : const Center(
                          child: Text(
                            "No Image",
                            style: TextStyle(color: Colors.black54),
                          ),
                        ),
                ),

                // WISHLIST ICON
                Positioned(
                  top: 6,
                  right: 6,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        toggleWishlist(product.id);
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            wished
                                ? "Removed from wishlist"
                                : "Added to wishlist",
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        wished ? Icons.favorite : Icons.favorite_border,
                        color: wished ? Colors.red : Colors.black,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 8),
          Text(
            product.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            product.origin,
            style: const TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            "A\$${product.price.toStringAsFixed(2)}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // ================= BOTTOM NAV =================
  BottomNavigationBar _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      selectedItemColor: const Color(0xFFA25D34),
      unselectedItemColor: Colors.black54,
      type: BottomNavigationBarType.fixed,
      
      onTap: (index) {
        if (index == _currentIndex) return;

        switch (index) {
          case 0:
            setState(() => _currentIndex = 0);
            break;

          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const WishlistScreen()),
            ).then((_) => setState(() {}));

            break;

          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchScreen()),
            ).then((_) {
              setState(() => _currentIndex = 0);
            });
            break;

          case 3:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ).then((_) {
              setState(() => _currentIndex = 0);
            });
            break;

          case 4:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ).then((_) {
              setState(() => _currentIndex = 0);
            });
            break;
        }
      },

      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: "Wishlist",
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: "Search",
        ),

        // CART WITH BADGE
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
          icon: Icon(Icons.person),
          label: "Me",
        ),
      ],
    );
  }


}
