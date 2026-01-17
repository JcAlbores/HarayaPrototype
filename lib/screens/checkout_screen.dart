import 'package:flutter/material.dart';
import '../utils/app_state.dart';
import 'order_confirmation_screen.dart';
import 'processing_order_modal.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  double get subtotal {
    double sum = 0;
    for (final p in cartItems) {
      sum += p.price; // quantity is prototype-level (same as cart)
    }
    return sum;
  }


      
  void _placeOrder(BuildContext context) {
    final String newOrderId = generateOrderId();

    // ✅ Store order immediately
    orderHistory.insert(0, newOrderId); // latest first

    // ✅ Clear cart
    cartItems.clear();

    // ✅ Navigate with SAME order ID
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OrderConfirmationScreen(orderId: newOrderId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
        title: const Text(
          "Checkout",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      // ================= BODY =================
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // -------- DELIVERY ADDRESS --------
          _sectionHeader("Delivery Address"),
          _infoCard(
            title: "John Doe",
            subtitle: "123 Pitt Street, Sydney NSW 2000",
          ),

          const SizedBox(height: 24),

          // -------- PAYMENT METHOD --------
          _sectionHeader("Payment Method"),
          _infoCard(
            title: "Visa •••• 4242",
            subtitle: "Expires 08/27",
          ),

          const SizedBox(height: 24),

          // -------- ORDER SUMMARY --------
          _sectionHeader("Order Summary"),
          _summaryRow("Items", cartItems.length.toString()),
          _summaryRow("Subtotal", "A\$ ${subtotal.toStringAsFixed(2)}"),
          _summaryRow("Shipping", "Free"),
          const Divider(height: 24),
          _summaryRow(
            "Total",
            "A\$ ${subtotal.toStringAsFixed(2)}",
            isBold: true,
          ),
        ],
      ),

      // ================= PLACE ORDER =================
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black12)),
          color: Colors.white,
        ),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(


          onPressed: () async {
          // SHOW processing modal
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const ProcessingOrderModal(),
          );

          // Simulate backend processing
          await Future.delayed(const Duration(seconds: 4));

          // CLOSE modal
          Navigator.pop(context);

          // ✅ PLACE ORDER (this now handles everything)
          _placeOrder(context);
        },


            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Place Order",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }

  // ================= HELPERS =================

  Widget _sectionHeader(String title) {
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
        const Text(
          "Change",
          style: TextStyle(
            color: Colors.black38,
            decoration: TextDecoration.underline,
          ),
        ),
      ],
    );
  }

  Widget _infoCard({required String title, required String subtitle}) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              )),
          Text(value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              )),
        ],
      ),
    );
  }
}
