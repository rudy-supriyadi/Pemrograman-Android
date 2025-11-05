import 'package:flutter/material.dart';
import 'view_page.dart';

class DetailPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String location;
  final double rating;
  final String price;

  const DetailPage({
    super.key,
    required this.imagePath,
    required this.title,
    required this.location,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Gambar utama
          Image.asset(
            imagePath,
            width: double.infinity,
            height: 350,
            fit: BoxFit.cover,
          ),

          // Tombol Back & Favorite
          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCircleButton(
                  icon: Icons.arrow_back_ios_new,
                  onPressed: () => Navigator.pop(context),
                ),
                _buildCircleButton(
                  icon: Icons.favorite_border,
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // Konten bawah
          DraggableScrollableSheet(
            initialChildSize: 0.55,
            minChildSize: 0.55,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Judul & Rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber),
                              const SizedBox(width: 5),
                              Text(rating.toString()),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),

                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.blueAccent,
                          ),
                          const SizedBox(width: 5),
                          Text(location),
                          const SizedBox(width: 10),
                          const Icon(Icons.attach_money, color: Colors.green),
                          Text(price),
                        ],
                      ),

                      const SizedBox(height: 20),
                      const Text(
                        "About Destination",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "You will get a complete travel package on the beaches. "
                        "Packages in the form of airline tickets, recommended hotel rooms, "
                        "transportation, and more. Have you ever been to the Greek islands?",
                        style: TextStyle(color: Colors.grey, height: 1.5),
                      ),

                      const SizedBox(height: 30),
                      const Text(
                        "Facilities",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildFacility(Icons.hotel, "Hotel"),
                          _buildFacility(Icons.restaurant, "Restaurant"),
                          _buildFacility(Icons.directions_bus, "Transport"),
                          _buildFacility(Icons.map, "Tour"),
                        ],
                      ),

                      const SizedBox(height: 40),

                      // Tombol Book Now
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ViewPage(),
                              ),
                            );
                          },
                          child: const Text(
                            "Book Now",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFacility(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.blueAccent.withOpacity(0.1),
          radius: 25,
          child: Icon(icon, color: Colors.blueAccent, size: 26),
        ),
        const SizedBox(height: 8),
        Text(label),
      ],
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      child: CircleAvatar(
        radius: 22,
        backgroundColor: Colors.white.withOpacity(0.8),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }
}
