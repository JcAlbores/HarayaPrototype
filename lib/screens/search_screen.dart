// import 'package:flutter/material.dart';

// import '../models/product.dart';
// import '../data/sample_products.dart';
// import 'product_details_screen.dart';

// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});

//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }

// class _SearchScreenState extends State<SearchScreen> {
//   final TextEditingController _searchController = TextEditingController();

//   late List<Product> filteredProducts;

//   @override
//   void initState() {
//     super.initState();
//     filteredProducts = sampleProducts; // show all products initially
//   }

//   void _onSearchChanged(String query) {
//     final q = query.toLowerCase().trim();

//     setState(() {
//       if (q.isEmpty) {
//         filteredProducts = sampleProducts;
//       } else {
//         filteredProducts = sampleProducts.where((product) {
//           return product.name.toLowerCase().contains(q) ||
//               product.origin.toLowerCase().contains(q) ||
//               product.description.toLowerCase().contains(q);
//         }).toList();
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       // ================= APP BAR WITH SEARCH =================
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: TextField(
//           controller: _searchController,
//           autofocus: true,
//           onChanged: _onSearchChanged,
//           decoration: const InputDecoration(
//             hintText: "Search tattoos, styles, origins…",
//             border: InputBorder.none,
//           ),
//         ),
//       ),

//       // ================= SEARCH RESULTS =================
//       body: filteredProducts.isEmpty
//           ? const Center(
//               child: Text(
//                 "No results found",
//                 style: TextStyle(color: Colors.black54),
//               ),
//             )
//           : ListView.builder(
//               itemCount: filteredProducts.length,
//               itemBuilder: (context, index) {
//                 final product = filteredProducts[index];

//                 return ListTile(
//                   leading: const Icon(Icons.search),
//                   title: Text(product.name),
//                   subtitle: Text(product.origin),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) =>
//                             ProductDetailsScreen(product: product),
//                       ),
//                     );
//                   },
//                 );
//               },
//             ),
//     );
//   }
// }


import 'package:flutter/material.dart';

import '../models/product.dart';
import '../data/sample_products.dart';
import 'product_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  late List<Product> filteredProducts;

  @override
  void initState() {
    super.initState();
    filteredProducts = sampleProducts; // show all products initially
  }

  void _onSearchChanged(String query) {
    final q = query.toLowerCase().trim();

    setState(() {
      if (q.isEmpty) {
        filteredProducts = sampleProducts;
      } else {
        final keywords = q.split(RegExp(r'\s+')); // split by spaces

        filteredProducts = sampleProducts.where((product) {
          final name = product.name.toLowerCase();
          final origin = product.origin.toLowerCase();
          final description = product.description.toLowerCase();

          return keywords.any((word) =>
              name.contains(word) ||
              origin.contains(word) ||
              description.contains(word));
        }).toList();
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    // 👇 LIMIT TO 5 RESULTS
    final displayedProducts = filteredProducts.take(5).toList();

    return Scaffold(
      backgroundColor: Colors.white,

      // ================= APP BAR WITH SEARCH =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          onChanged: _onSearchChanged,
          decoration: const InputDecoration(
            hintText: "Search tattoos, styles, origins…",
            border: InputBorder.none,
          ),
        ),
      ),

      // ================= SEARCH RESULTS =================
      body: displayedProducts.isEmpty
          ? const Center(
              child: Text(
                "No results found",
                style: TextStyle(color: Colors.black54),
              ),
            )
          : ListView.builder(
              itemCount: displayedProducts.length,
              itemBuilder: (context, index) {
                final product = displayedProducts[index];

                return ListTile(
                  leading: const Icon(Icons.search),
                  title: Text(product.name),
                  subtitle: Text(product.origin),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailsScreen(product: product),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
