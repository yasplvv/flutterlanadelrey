import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoBanner extends StatefulWidget {
  const VideoBanner({super.key});

  @override
  State<VideoBanner> createState() => _VideoBannerState();
}

class _VideoBannerState extends State<VideoBanner> {
  late VideoPlayerController controller;
  
  // 1. Tambahkan variabel untuk mendeteksi status mute
  bool isMuted = false; 

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset("assets/videos/ultravmv.mp4")
      ..initialize().then((_) {
        setState(() {});
        controller.play();
        controller.setLooping(true);
        controller.setVolume(1.0); // Suara menyala secara default
      });
  }

  // 2. Buat fungsi untuk mematikan/menyalakan suara
  void _toggleMute() {
    setState(() {
      isMuted = !isMuted;
      // Atur volume berdasarkan status isMuted
      controller.setVolume(isMuted ? 0.0 : 1.0); 
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!controller.value.isInitialized) {
      return const SizedBox(height: 400);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          // 🎥 LAYER VIDEO
          SizedBox(
            height: 400,
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: controller.value.size.width,
                height: controller.value.size.height,
                child: VideoPlayer(controller),
              ),
            ),
          ),

          // 🌫️ LAYER GRADIENT
          Container(
            height: 400,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // 📝 LAYER TEKS
          const Positioned(
            left: 20,
            bottom: 20,
            child: Text(
              "Lana Del Rey",
              style: TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 🔇 LAYER TOMBOL MUTE
          Positioned(
            right: 20,
            bottom: 20,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3), // Background membulat transparan
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(
                  isMuted ? Icons.volume_off : Icons.volume_up,
                  color: Colors.white,
                  size: 28, // Ukuran icon bisa kamu sesuaikan
                ),
                onPressed: _toggleMute,
              ),
            ),
          ),
        ],
      ),
    );
  }
}