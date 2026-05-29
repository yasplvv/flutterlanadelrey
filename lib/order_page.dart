import 'package:flutter/material.dart';
import 'checkout_page.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  final List<Map<String, String>> orders = const [
    {
      "title": "Ultraviolence Album",
      "price": "Rp. 150.000",
      "image": "https://i.scdn.co/image/ab67616d0000b273979dbbce412ed4780664cc57"
    },
    {
      "title": "Vintage Hoodie",
      "price": "Rp. 350.000",
      "image": "https://ae01.alicdn.com/kf/S41b7e82dfad147048780c490d6929595n.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF5EDE6),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final item = orders[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.network(item["image"]!, width: 50),
                    title: Text(item["title"]!),
                    subtitle: Text(item["price"]!),
                  ),
                );
              },
            ),
          ),

          // 🔥 CHECKOUT BUTTON
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CheckoutPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                "Checkout",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}