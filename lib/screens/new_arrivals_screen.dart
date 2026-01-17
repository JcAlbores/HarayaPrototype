import 'package:flutter/material.dart';

import '../data/sample_products.dart';
import '../models/product.dart';
import '../utils/app_state.dart';
import 'product_details_screen.dart';

/*
class NewArrivalsScreen extends StatelessWidget {
  const NewArrivalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Arrivals")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "New Arrivals",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Fresh designs curated for you.",
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 24),
          _headerWithSort(),
          const SizedBox(height: 16),
          _productGrid(),
        ],
      ),
    );
  }

  Widget _headerWithSort() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("Available Designs",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        DropdownButton<String>(
          value: "Low to High",
          underline: const SizedBox(),
          items: const [
            DropdownMenuItem(
                value: "Low to High", child: Text("Price: Low → High")),
            DropdownMenuItem(
                value: "High to Low", child: Text("Price: High → Low")),
          ],
          onChanged: (value) {},
        ),
      ],
    );
  }

  Widget _productGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (_, __) => _productCard(),
    );
  }

  Widget _productCard() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text("Tattoo Name",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const Text("A\$25"),
        ],
      ),
    );
  }
}
*/

class NewArrivalsScreen extends StatefulWidget {
  const NewArrivalsScreen({super.key});

  @override
  State<NewArrivalsScreen> createState() => _NewArrivalsScreenState();
}

class _NewArrivalsScreenState extends State<NewArrivalsScreen> {
  late final List<Product> newArrivals;

  @override
  void initState() {
    super.initState();

    // ✅ Only products marked as new arrivals
    newArrivals = sampleProducts
        .where((product) => product.isNewArrival == true)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("New Arrivals"),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "New Arrivals",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            "Fresh designs curated for you.",
            style: TextStyle(color: Colors.black54),
          ),

          const SizedBox(height: 24),
          _headerWithSort(),
          const SizedBox(height: 16),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: newArrivals.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final product = newArrivals[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailsScreen(product: product),
                    ),
                  ).then((_) => setState(() {})); // refresh wishlist icon
                },
                child: _productCard(product),
              );
            },
          ),
        ],
      ),
    );
  }

  // ================= HEADER WITH SORT (UI ONLY) =================
  Widget _headerWithSort() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Available Designs",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        DropdownButton<String>(
          value: "Low to High",
          underline: const SizedBox(),
          items: const [
            DropdownMenuItem(
              value: "Low to High",
              child: Text("Price: Low → High"),
            ),
            DropdownMenuItem(
              value: "High to Low",
              child: Text("Price: High → Low"),
            ),
          ],
          onChanged: (_) {}, // no logic (prototype)
        ),
      ],
    );
  }

  // ================= PRODUCT CARD (MATCHES HOME) =================
  Widget _productCard(Product product) {
    final isWished = isWishlisted(product.id);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE + WISHLIST ICON
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: product.imagePath != null
                      ? Image.asset(
                          product.imagePath!,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          color: Colors.black12,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.image_not_supported,
                            color: Colors.black45,
                          ),
                        ),
                ),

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
                            isWished
                                ? "Removed from wishlist"
                                : "Added to wishlist",
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isWished
                            ? Icons.favorite
                            : Icons.favorite_border,
                        size: 18,
                        color: isWished ? Colors.red : Colors.black,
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
}
