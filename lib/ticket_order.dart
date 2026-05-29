import 'package:flutter/material.dart';

class TicketsOrderPage extends StatelessWidget {
  const TicketsOrderPage({super.key});

  final List<Map<String, String>> tickets = const [
    {
      "title": "Ultraviolence Cinema Show",
      "date": "March 30, 2026",
      "time": "19:00",
      "seat": "A12",
      "location": "XXI Cinema",
      "image": "https://www.billboard.com/wp-content/uploads/2023/02/feature-lana-del-rey-women-in-music-billboard-2023-bb2-lia-clay-miller-5-1548.jpg"
    },
    {
      "title": "Born To Die Special Screening",
      "date": "April 2, 2026",
      "time": "21:00",
      "seat": "B07",
      "location": "CGV Cinema",
      "image": "https://www.billboard.com/wp-content/uploads/2023/02/feature-lana-del-rey-women-in-music-billboard-2023-bb2-lia-clay-miller-8-1260.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDE6),
      appBar: AppBar(
        title: const Text("My Tickets"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: tickets.length,
        itemBuilder: (context, index) {
          final ticket = tickets[index];

          return Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 6,
                    color: Colors.black.withOpacity(0.1),
                  )
                ],
              ),
              child: Column(
                children: [
                  // 🎬 IMAGE
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(
                      ticket["image"]!,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ticket["title"]!,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 8),

                        Text("Date: ${ticket["date"]}"),
                        Text("Time: ${ticket["time"]}"),
                        Text("Seat: ${ticket["seat"]}"),
                        Text("Location: ${ticket["location"]}"),

                        const SizedBox(height: 12),

                        // 🎟️ FAKE QR STYLE
                        Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: const Text("QR CODE"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}