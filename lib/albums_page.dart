import 'package:flutter/material.dart';

class AlbumsPage extends StatefulWidget {
  final List<Map<String, String>> albumsWithPrice;
  

  const AlbumsPage({super.key, required this.albumsWithPrice});

  @override
  State<AlbumsPage> createState() => _AlbumsPageState();
}

class _AlbumsPageState extends State<AlbumsPage> {
  String searchQuery = "";

  List<Map<String, String>> get filteredAlbums {
    return widget.albumsWithPrice
        .where((album) => album["title"]!
            .toLowerCase()
            .contains(searchQuery.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Buy Lana Del Rey CDs",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          
        ),
        const SizedBox(height: 10),

TextField(
  onChanged: (value) {
    setState(() {
      searchQuery = value;
    });
  },
  decoration: InputDecoration(
    hintText: "Search album...",
    prefixIcon: Icon(Icons.search),
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  ),
),


        const SizedBox(height: 20),

        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 5,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
          children: filteredAlbums.map((album) {
            return AlbumShopCard(
              title: album["title"]!,
              image: album["image"]!,
              price: album["price"] ?? "N/A",
            );
          }).toList(),
        ),
      ],
    );
  }
}
void showAddedToCart(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Added to cart"),
    ),
  );
}
class AlbumShopCard extends StatefulWidget {
  final String title;
  final String image;
  final String price;

  const AlbumShopCard({
    super.key,
    required this.title,
    required this.image,
    required this.price,
  });

  @override
  State<AlbumShopCard> createState() => _AlbumShopCardState();
}

class _AlbumShopCardState extends State<AlbumShopCard> {
  bool isHover = false;
  bool isClicked = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: GestureDetector(
        onTap: () {
          setState(() {
            isClicked = true; // munculin tombol
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: isHover
              ? (Matrix4.identity()..scale(1.03))
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12)),
                  child: Image.network(
                    widget.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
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
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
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
                    padding: const EdgeInsets.symmetric(horizontal: 10),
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