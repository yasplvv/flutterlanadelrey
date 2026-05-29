import 'package:flutter/material.dart';

// 📦 PAGE
class MerchPage extends StatelessWidget {
  final List<Map<String, String>> merchItems;

  const MerchPage({super.key, required this.merchItems});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Merch",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 20),

        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 5,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.75,
          children: merchItems.map((item) {
            return MerchCard(
              title: item["title"]!,
              image: item["image"]!,
              price: item["price"]!,
            );
          }).toList(),
        ),
      ],
    );
  }
}

// 🛍 CARD
class MerchCard extends StatefulWidget {
  final String title;
  final String image;
  final String price;

  const MerchCard({
    super.key,
    required this.title,
    required this.image,
    required this.price,
  });

  @override
  State<MerchCard> createState() => _MerchCardState();
}

class _MerchCardState extends State<MerchCard> {
  bool isHover = false;
  bool isClicked = false; // 🔥 buat munculin tombol

  void showAddedToCart(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Added to cart"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: GestureDetector(
        onTap: () {
          setState(() {
            isClicked = true; // 🔥 klik card → tombol muncul
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: isHover
              ? (Matrix4.identity()..scale(1.05))
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    widget.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13),
                ),
              ),

              const SizedBox(height: 4),

              // 💰 PRICE
              Text(
                widget.price,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              // 🛒 BUTTON
              if (isClicked)
                ElevatedButton(
                  onPressed: () {
                    showAddedToCart(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: const Text(
                    "Add to Cart",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}