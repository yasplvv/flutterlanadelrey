import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String selectedPayment = "Credit Card";

  final TextEditingController addressController = TextEditingController();

  void showSuccess(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Success"),
          content: const Text("Your order has been placed successfully!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context); // balik ke orders
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF5EDE6),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 📍 ADDRESS
            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                labelText: "Shipping Address",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // 💳 PAYMENT
            DropdownButtonFormField<String>(
              value: selectedPayment,
              items: const [
                DropdownMenuItem(
                  value: "Credit Card",
                  child: Text("Credit Card"),
                ),
                DropdownMenuItem(
                  value: "Bank Transfer",
                  child: Text("Bank Transfer"),
                ),
                DropdownMenuItem(
                  value: "E-Wallet",
                  child: Text("E-Wallet"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedPayment = value!;
                });
              },
              decoration: const InputDecoration(
                labelText: "Payment Method",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            // 🔥 PLACE ORDER BUTTON
            ElevatedButton(
              onPressed: () {
                showSuccess(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                "Place Order",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}