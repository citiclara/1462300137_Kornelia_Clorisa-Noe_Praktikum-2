import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget roomCard(
      String imagePath,
      String roomName,
      String price,
      ) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.asset(
              imagePath,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              roomName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              price,
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TravelGo"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/images/banner.jpg',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
                children: [
                  roomCard(
                    'assets/images/suite_room.jpg',
                    'Suite Room',
                    '\$100 / Night',
                  ),

                  roomCard(
                    'assets/images/villa_room.jpg',
                    'Villa Room',
                    '\$120 / Night',
                  ),

                  roomCard(
                    'assets/images/villa2_room.jpg',
                    'Villa 2 Room',
                    '\$150 / Night',
                  ),

                  roomCard(
                    'assets/images/villa3_room.jpg',
                    'Villa 3 Room',
                    '\$180 / Night',
                  ),

                  roomCard(
                    'assets/images/villa4_room.jpg',
                    'Villa 4 Room',
                    '\$200 / Night',
                  ),

                  roomCard(
                    'assets/images/villa5_room.jpg',
                    'Villa 5 Room',
                    '\$220 / Night',
                  ),

                  roomCard(
                    'assets/images/villa6_room.jpg',
                    'Villa 6 Room',
                    '\$250 / Night',
                  ),

                  roomCard(
                    'assets/images/villa7_room.jpg',
                    'Villa 7 Room',
                    '\$280 / Night',
                  ),

                  roomCard(
                    'assets/images/villa8_room.jpg',
                    'Villa 8 Room',
                    '\$300 / Night',
                  ),

                  roomCard(
                    'assets/images/villa9_room.jpg',
                    'Villa 9 Room',
                    '\$350 / Night',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
