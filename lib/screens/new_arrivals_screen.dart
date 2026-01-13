import 'package:flutter/material.dart';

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
