import 'dart:ui';
import 'package:flutter/material.dart';
import 'albums_page.dart';
import 'merch_page.dart';
import 'tickets_page.dart';
import 'profile_page.dart';
import 'video_banner.dart';
import 'package:audioplayers/audioplayers.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<String> shortImage = [
    'https://www.billboard.com/wp-content/uploads/media/lana-del-rey-bb30-2017-feat-billboard-iwrz-no-1-1548.jpg',
    "https://viagem.cnnbrasil.com.br/wp-content/uploads/sites/5/2023/06/lana-del-rey.jpg?w=803",
    "https://cdn.eyesmag.com/content/uploads/posts/2024/11/27/5-edcc6f25-a9be-45f8-9a53-83d02322dd9f.jpg",
    "https://www.billboard.com/wp-content/uploads/media/lana-del-rey-honeymoon-single-2015-billboard-650.jpg?w=650",
  ];

  final List<Map<String, String>> merchItems = [
    {
      "title": "Hoodie Vintage",
      "image": "https://ae01.alicdn.com/kf/S41b7e82dfad147048780c490d6929595n.jpg",
      "price": "Rp450.000"
    },
    {
      "title": "T-Shirt Aesthetic",
      "image": "https://blackstop.in/cdn/shop/files/31_cce7f4d6-e715-42bc-966b-d9006f73c1ed.jpg?v=1746766767&width=1920",
      "price": "Rp200.000"
    },
    {
      "title": "Tote Bag",
      "image": "https://www.theurbanwalks.com/cdn/shop/files/C7F98279-CCC2-4267-AE5A-59C12D330C4C.jpg?v=1696401607",
      "price": "Rp120.000"
    },
    {
      "title": "Poster",
      "image": "https://outlettrends.b-cdn.net/wp-content/uploads/2023/12/135028-f2fc8d.webp",
      "price": "Rp80.000"
    },
    {
      "title": "Lana Del Rey Flag",
      "image": "https://cdn.displate.com/artwork/857x1200/2025-08-29/ee2c90cf-772a-40c5-8997-cb5f035ba960.jpg",
      "price": "Rp50.000"
    },
    {
      "title": "Lana Del Rey Mug",
      "image": "https://res.cloudinary.com/dzdgpwtox/image/upload/w_750/u_final_designs:seller_design_485666:f_20230620144025.png,w_270,h_300,o_90,c_pad/u_radialize/fl_layer_apply,e_displace,y_-4/fl_layer_apply,x_20,y_-10/mugs/mockup1.jpg",
      "price": "Rp50.000"
    },
    {
      "title": "Lana Del Rey Phone Case",
      "image": "https://ae01.alicdn.com/kf/S63d1f6b3158c4759b2815919082ecfbaP.jpg",
      "price": "Rp120.000"
    },
  ];

  final List<Map<String, String>> tickets = [
    {
      "title": "Lana Del Rey Live",
      "date": "12 Aug 2026",
      "location": "Jakarta",
      "price": "Rp1.200.000"
    },
    {
      "title": "Summer Tour",
      "date": "20 Aug 2026",
      "location": "Bali",
      "price": "Rp1.500.000"
    },
    {
      "title": "Ocean Blvd Show",
      "date": "5 Sep 2026",
      "location": "Singapore",
      "price": "Rp2.000.000"
    },
  ];

  final List<Map<String, String>> albumsWithPrice = [
    {
      "title": "Born To Die",
      "image": "https://polydor.co.uk/cdn/shop/files/B2D_-_CD_e45e224d-4fea-4428-9971-84b15f5c56d6.png?v=1743067797",
      "price": "Rp150.000"
    },
    {
      "title": "Ultraviolence",
      "image": "https://recordstore.co.uk/cdn/shop/products/Ultraviolence_20-_20CD.png?v=1693854250",
      "price": "Rp170.000"
    },
    {
      "title": "Honeymoon",
      "image": "https://polydor.co.uk/cdn/shop/files/Honeymoon_-_CD.png?v=1743030809",
      "price": "Rp160.000"
    },
    {
      "title": "Lust For Life",
      "image": "https://bizarromarket.com/cdn/shop/files/LanaDelRey-LustForLife-CD-01_1200x.jpg?v=1710263337",
      "price": "Rp180.000"
    },
    {
      "title": "Norman F**king Rockwell!",
      "image": "https://polydor.co.uk/cdn/shop/files/LDR.png?v=1743028493",
      "price": "Rp190.000"
    },
    {
      "title": "Chemtrails Over The Country Club",
      "image": "https://shop.udiscovermusic.com/cdn/shop/files/Merch_1000x1000-01_CD3.png?v=1749082632",
      "price": "Rp200.000"
    },
    {
      "title": "Blue Banisters",
      "image": "https://interscope.com/cdn/shop/products/LDRBBCDStandardProductShot.png?v=1635720140",
      "price": "Rp210.000"
    },
    {
      "title": "Ocean Blvd",
      "image": "https://recordstore.co.uk/cdn/shop/files/DYK_-_CD_01_1.png?v=1743031569",
      "price": "Rp220.000"
    },
  ];

  // --- VARIABEL AUDIO PLAYER ---
  final AudioPlayer _audioPlayer = AudioPlayer();
  int? _currentlyPlayingIndex;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  // --- DATA LAGU (Tambahkan link gambar album) ---
  final List<Map<String, String>> topSongs = [
    {
      "title": "Summertime Sadness",
      "image": "https://i.scdn.co/image/ab67616d0000b273a1c37f3fd969287c03482c3b",
      "path": "assets/videos/summertime.mp3"
    },
    {
      "title": "Chemtrails Over The Country Club",
      "image": "https://i.scdn.co/image/ab67616d0000b273ca929c6e766cb8591a286e0d",
      "path": "assets/videos/chemtrails.mp3"
    },
    {
      "title": "West Coast",
      "image": "https://i.scdn.co/image/ab67616d0000b273979dbbce412ed4780664cc57",
      "path": "assets/videos/westcoast.mp3"
    },
    {
      "title": "Cinnamon Girl",
      "image": "https://i.scdn.co/image/ab67616d0000b273879e9318cb9f4e05ee552ac9",
      "path": "assets/videos/cinnamon.mp3"
    },
  ];

  final String userName = "Lana Fan";
  final String userEmail = "lanafans@email.com";
  final String userImage =
      "https://i.scdn.co/image/ab6761610000e5ebb99cacf8acd5378206767261";

  // --- INISIALISASI LISTENER AUDIO ---
  @override
  void initState() {
    super.initState();
    // Mendengarkan total durasi lagu
    _audioPlayer.onDurationChanged.listen((newDuration) {
      setState(() {
        _duration = newDuration;
      });
    });
    // Mendengarkan posisi detik lagu saat ini (berjalan)
    _audioPlayer.onPositionChanged.listen((newPosition) {
      setState(() {
        _position = newPosition;
      });
    });
    // Mendengarkan jika lagu selesai diputar
    _audioPlayer.onPlayerComplete.listen((event) {
      setState(() {
        _isPlaying = false;
        _position = Duration.zero;
        _currentlyPlayingIndex = null;
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  // --- FUNGSI FORMAT WAKTU (00:00) ---
  String formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  // --- FUNGSI PLAY / PAUSE ---
void _togglePlayPause(int index, String path) async {
    try {
      if (_currentlyPlayingIndex == index) {
        // --- JIKA LAGU YANG SAMA DITEKAN ---
        if (_isPlaying) {
          await _audioPlayer.pause(); // Hentikan lagu
          setState(() {
            _isPlaying = false;
            
            // ✨ INI KUNCI BIAR TAMPILAN BALIK SEPERTI SEMULA ✨
            // Baris ini akan menghapus highlight dan menutup slider durasi
            _currentlyPlayingIndex = null; 
          });
        } else {
          await _audioPlayer.resume();
          setState(() {
            _isPlaying = true;
          });
        }
      } else {
        // --- JIKA LAGU BARU DITEKAN ---
        await _audioPlayer.stop(); // Stop lagu sebelumnya (jika ada)
        setState(() {
          _position = Duration.zero;
          _currentlyPlayingIndex = index; // Buka card & slider lagu baru
          _isPlaying = true;
        });
        
        // Catatan: Gunakan AssetSource(path) atau UrlSource('assets/$path')
        // Sesuaikan dengan mana yang berhasil bunyi di komputermu sebelumnya.
        await _audioPlayer.play(UrlSource('assets/$path')); 
      }
    } catch (e) {
      debugPrint("Error memutar lagu: $e");
    }
  }

  Widget sidebarItem(IconData icon, String title, int index) {
    final isActive = selectedIndex == index;

    return ListTile(
      leading: Icon(
        icon,
        size: 18,
        color: isActive
            ? const Color.fromARGB(255, 129, 129, 129)
            : const Color.fromARGB(255, 255, 255, 255),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: isActive
              ? const Color.fromARGB(255, 129, 129, 129)
              : const Color.fromARGB(255, 255, 255, 255),
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      tileColor: isActive ? Colors.white.withOpacity(0.5) : null,
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
    );
  }

  Widget shortSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Photoshoot Highlights",
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 340,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: shortImage.length,
            itemBuilder: (context, index) {
              return Container(
                width: 200,
                margin: const EdgeInsets.only(right: 10),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.network(
                    shortImage[index],
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // --- MEMINDAHKAN topSongsSection KE DALAM _HomePageState ---
  Widget topSongsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Top Songs",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: topSongs.length,
          itemBuilder: (context, index) {
            final song = topSongs[index];
            final isSelected = _currentlyPlayingIndex == index;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                // Warna lebih terang jika sedang dipilih/dimainkan
                color: isSelected
                    ? Colors.white.withOpacity(0.2)
                    : Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: isSelected
                      ? Colors.white.withOpacity(0.4)
                      : Colors.transparent,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      // 🖼️ GAMBAR ALBUM
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          song["image"]!,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 15),

                      // 📝 JUDUL & ARTIS
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              song["title"]!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Lana Del Rey",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ▶️ TOMBOL PLAY/PAUSE
                      IconButton(
                        icon: Icon(
                          isSelected && _isPlaying
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_filled,
                          color: Colors.white,
                          size: 40,
                        ),
                        onPressed: () =>
                            _togglePlayPause(index, song["path"]!),
                      ),
                    ],
                  ),

                  // 🎚️ SLIDER DURASI (Hanya muncul jika lagu ini ditekan/dimainkan)
                  if (isSelected) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          formatTime(_position),
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12),
                        ),
                        Expanded(
                          child: SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 4.0,
                              thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 6.0),
                              overlayShape: const RoundSliderOverlayShape(
                                  overlayRadius: 14.0),
                              activeTrackColor: Colors.white,
                              inactiveTrackColor:
                                  Colors.white.withOpacity(0.3),
                              thumbColor: Colors.white,
                            ),
                            child: Slider(
                              min: 0,
                              max: _duration.inSeconds.toDouble() > 0
                                  ? _duration.inSeconds.toDouble()
                                  : 1.0,
                              value: _position.inSeconds
                                  .toDouble()
                                  .clamp(
                                      0.0,
                                      _duration.inSeconds.toDouble() > 0
                                          ? _duration.inSeconds.toDouble()
                                          : 1.0),
                              onChanged: (value) async {
                                final position =
                                    Duration(seconds: value.toInt());
                                await _audioPlayer.seek(position); // Skip/Seek
                              },
                            ),
                          ),
                        ),
                        Text(
                          formatTime(_duration),
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ]
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget homeContent(List<Map<String, String>> albums) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🎬 BANNER (Stack & Container transparan dihapus agar tombol mute bisa dipencet!)
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: const VideoBanner(),
        ),
        const SizedBox(height: 20),

        topSongsSection(), // <-- Memperbaiki typo: topSongSection() menjadi topSongsSection()

        const SizedBox(height: 20),

        // 📸 PHOTOSHOOT HIGHLIGHTS
        shortSection(),

        const SizedBox(height: 25),

        // 💿 ALBUMS
        const Text(
          "Albums",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 15),

        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 5,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.75,
          children: albums.map((album) {
            return AlbumCard(
              title: album["title"]!,
              image: album["image"]!,
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> albums = [
      {
        "title": "Born To Die",
        "image": "https://i.scdn.co/image/ab67616d0000b273a1c37f3fd969287c03482c3b"
      },
      {
        "title": "Ultraviolence",
        "image": "https://i.scdn.co/image/ab67616d0000b273979dbbce412ed4780664cc57"
      },
      {
        "title": "Honeymoon",
        "image": "https://i.scdn.co/image/ab67616d0000b273a3b3f48ca81acacb3ad4ec8a"
      },
      {
        "title": "Lust For Life",
        "image": "https://upload.wikimedia.org/wikipedia/en/1/1a/Lana_Del_Rey_-_Lust_for_Life.png"
      },
      {
        "title": "Norman F**king Rockwell!",
        "image": "https://i.scdn.co/image/ab67616d0000b273879e9318cb9f4e05ee552ac9"
      },
      {
        "title": "Chemtrails Over The Country Club",
        "image": "https://i.scdn.co/image/ab67616d0000b273ca929c6e766cb8591a286e0d"
      },
      {
        "title": "Blue Banisters",
        "image": "https://i.scdn.co/image/ab67616d0000b2736946deb6f548e464b385ee0e"
      },
      {
        "title": "Ocean Blvd",
        "image": "https://target.scene7.com/is/image/Target/GUEST_be629adc-671e-4daa-9a27-2021dbe63dfc"
      },
      {
        "title": "Doin' Time",
        "image": "https://i.scdn.co/image/ab67616d0000b27368f28fa9f2559f186053a5fb"
      },
      {
        "title": "Lust For Life (feat. The Weeknd)",
        "image": "https://upload.wikimedia.org/wikipedia/en/2/20/Lust_for_Life_-_Lana_Del_Rey_%26_The_Weeknd.png"
      },
    ];

    return Scaffold(
      body: Stack(
        children: [
          // 🌄 BACKGROUND IMAGE
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/videos/lanamono.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🌫️ BLUR LAYER (FIX)
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black.withOpacity(0.2),
              ),
            ),
          ),

          // 🌿 MAIN CONTENT
          Row(
            children: [
              // SIDEBAR
              Container(
                width: 200,
                padding: const EdgeInsets.symmetric(vertical: 30),
                color: const Color(0xFF2F2F2F),
                child: Column(
                  children: [
                    const Text(
                      "💿LanaDelRey.co",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 30),
                    sidebarItem(Icons.home, "Home", 0),
                    sidebarItem(Icons.album, "Albums", 1),
                    sidebarItem(Icons.shopping_bag, "Merch", 2),
                    sidebarItem(Icons.confirmation_number, "Tickets", 3),
                    sidebarItem(Icons.person, "Profile", 4),
                  ],
                ),
              ),

              // CONTENT
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: selectedIndex == 0
                      ? homeContent(albums)
                      : selectedIndex == 1
                          ? AlbumsPage(albumsWithPrice: albumsWithPrice)
                          : selectedIndex == 2
                              ? MerchPage(merchItems: merchItems)
                              : selectedIndex == 3
                                  ? TicketsPage(tickets: tickets)
                                  : selectedIndex == 4
                                      ? ProfilePage(
                                          name: userName,
                                          email: userEmail,
                                          image: userImage,
                                        )
                                      : const Center(
                                          child: Text("Coming Soon")),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
} // AKHIR DARI _HomePageState

// 💿 CARD (Tetap di luar _HomePageState)
class AlbumCard extends StatefulWidget {
  final String title;
  final String image;

  const AlbumCard({
    super.key,
    required this.title,
    required this.image,
  });

  @override
  State<AlbumCard> createState() => _AlbumCardState();
}

class _AlbumCardState extends State<AlbumCard> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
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
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}