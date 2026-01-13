// import 'package:flutter/material.dart';

// class OriginScreen extends StatelessWidget {
//   final String originName;
//   const OriginScreen({super.key, required this.originName});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(originName)),
//       body: ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//           Container(
//             height: 180,
//             decoration: BoxDecoration(
//               color: Colors.black12,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: const Center(child: Text("Image Placeholder")),
//           ),
//           const SizedBox(height: 16),
//           Text(
//             "$originName Tattoos",
//             style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//           const Text(
//             "This origin represents cultural heritage and artistic traditions.",
//             style: TextStyle(color: Colors.black54),
//           ),
//           const SizedBox(height: 24),
//           _headerWithSort(),
//           const SizedBox(height: 16),
//           _productGrid(),
//         ],
//       ),
//     );
//   }

//   Widget _headerWithSort() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         const Text("Available Designs",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//         DropdownButton<String>(
//           value: "Low to High",
//           underline: const SizedBox(),
//           items: const [
//             DropdownMenuItem(
//                 value: "Low to High", child: Text("Price: Low → High")),
//             DropdownMenuItem(
//                 value: "High to Low", child: Text("Price: High → Low")),
//           ],
//           onChanged: (value) {},
//         ),
//       ],
//     );
//   }

//   Widget _productGrid() {
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: 3,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         childAspectRatio: 0.7,
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//       ),
//       itemBuilder: (_, __) => _productCard(),
//     );
//   }

//   Widget _productCard() {
//     return Container(
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.black26),
//       ),
//       child: Column(
//         children: [
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.black12,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text("Tattoo Name",
//               style: TextStyle(fontWeight: FontWeight.bold)),
//           const Text("A\$25"),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

import '../data/sample_products.dart';
import '../data/origin_config.dart';
import '../models/product.dart';
import '../utils/app_state.dart';
import 'product_details_screen.dart';

class OriginScreen extends StatefulWidget {
  final String originName;

  const OriginScreen({
    super.key,
    required this.originName,
  });

  @override
  State<OriginScreen> createState() => _OriginScreenState();
}

class _OriginScreenState extends State<OriginScreen> {
  late List<Product> originProducts;

  @override
  void initState() {
    super.initState();

    // 🔹 Filter products by origin
    originProducts = sampleProducts
        .where(
          (product) =>
              product.origin.toLowerCase() ==
              widget.originName.toLowerCase(),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final originConfig = originConfigs[widget.originName];

    return Scaffold(
      backgroundColor: Colors.white,
      

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.originName,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),

      // ================= BODY =================
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: originConfig != null
                  ? DecorationImage(
                      image: AssetImage(originConfig.bannerImage),
                      fit: BoxFit.cover,
                    )
                  : null,
              color: Colors.black12,
            ),
            
          ),


          const SizedBox(height: 20),

          // ================= ORIGIN DESCRIPTION =================
          Text(
            originConfig?.description ??
                "Explore tattoo designs inspired by cultural heritage.",
            style: const TextStyle(color: Colors.black54),
          ),

          const SizedBox(height: 24),

          _headerWithSort(),
          const SizedBox(height: 16),

          // ================= PRODUCTS GRID =================
          if (originProducts.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  "No designs available for this origin yet.",
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: originProducts.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final product = originProducts[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailsScreen(product: product),
                      ),
                    ).then((_) => setState(() {})); // refresh wishlist state
                  },
                  child: _productCard(product),
                );
              },
            ),
        ],
      ),
    );
  }

  // ================= PRODUCT CARD (SAME AS HOME) =================
  Widget _productCard(Product product) {
    //final wished = isWishlisted(product.id);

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
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  // PRODUCT IMAGE
                  Positioned.fill(
                    child: product.imagePath != null
                        ? Image.asset(
                            product.imagePath!,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            color: Colors.black12,
                            child: const Center(
                              child: Text(
                                "No image",
                                style: TextStyle(color: Colors.black54),
                              ),
                            ),
                          ),
                  ),

                  // WISHLIST ICON (TOP RIGHT)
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
                              isWishlisted(product.id)
                                  ? "Added to wishlist"
                                  : "Removed from wishlist",
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isWishlisted(product.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isWishlisted(product.id)
                              ? Colors.red
                              : Colors.black,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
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
        onChanged: (value) {
          // Prototype only — no sorting logic required
        },
      ),
    ],
  );
}

