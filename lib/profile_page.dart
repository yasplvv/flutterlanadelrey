import 'package:flutter/material.dart';
import 'package:lipaverse/order_page.dart';
import 'package:lipaverse/ticket_order.dart';
import 'main.dart';

class ProfilePage extends StatelessWidget {
  final String name;
  final String email;
  final String image;

  const ProfilePage({
    super.key,
    required this.name,
    required this.email,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Profile",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 25),

        Center(
          child: Column(
            children: [
              ClipOval(
                child: Image.network(
                "https://i.scdn.co/image/ab6761610000e5ebb99cacf8acd5378206767261",
                width: 300,
                height: 300,
                fit: BoxFit.cover,
               ),
          ),

              const SizedBox(height: 10),

              Text(
                name,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              Text(
                email,
                style: const TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

      // 📦 MENU PROFILE
      profileItem(context, Icons.shopping_bag, "My Orders", color: Colors.white, onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
          builder: (context) => const OrdersPage(),
          ),
        );
    } ),
    
    profileItem(context, Icons.confirmation_number, "My Tickets", color: Colors.white, onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const TicketsOrderPage(),
    ),
  );
}),
      profileItem(context, Icons.logout, "Logout", color: Colors.white, isLogout: true),
    ],
  );
}

Widget profileItem(
  BuildContext context,
  IconData icon,
  String title, {
  VoidCallback? onTap,
  bool isLogout = false,
  Color color = Colors.white, 
}) {
  return ListTile(
    leading: Icon(icon, size: 20, color: color),

    title: Text(
      title,
      style: TextStyle(
        color: color, 
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),

    trailing: Icon(
      Icons.arrow_forward_ios,
      size: 14,
      color: color, 
    ),

    onTap: () {
      if (isLogout) {
        showLogoutDialog(context);
      } else if (onTap != null) {
        onTap();
      }
    },
  );
}


void showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            child: const Text("Yes"),
          ),
        ],
      );
    },
  );
}
}
