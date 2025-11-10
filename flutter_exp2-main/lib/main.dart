import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zoo Animals',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Zoo Animals',
            style: TextStyle(
              fontSize: 20,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 139, 114, 255),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(8.0),
          children: const [
            AnimalCard(
              animalName: 'Lion',
              imageUrl: 'assets/images/lion.jpg',
              description: 'The king of the jungle, a majestic carnivore.',
              lifespan: '10 - 14 years',
            ),
            SizedBox(height: 10),
            AnimalCard(
              animalName: 'Elephant',
              imageUrl: 'assets/images/elephant.jpg',
              description: 'The largest land animal, known for its long trunk and tusks.',
              lifespan: '60 - 70 years',
            ),
            SizedBox(height: 10),
            AnimalCard(
              animalName: 'Tiger',
              imageUrl: 'assets/images/tiger.jpg',
              description: 'A powerful big cat with distinctive orange and black stripes.',
              lifespan: '10 - 15 years',
            ),
            SizedBox(height: 10),
            AnimalCard(
              animalName: 'Giraffe',
              imageUrl: 'assets/images/giraffe.jpg',
              description: 'The tallest mammal on Earth, with an incredibly long neck.',
              lifespan: '25 years',
            ),
            // You can add more AnimalCard widgets here
          ],
        ),
      ),
    );
  }
}

class AnimalCard extends StatelessWidget {
  final String animalName;
  final String imageUrl;
  final String description;
  final String lifespan;

  const AnimalCard({
    super.key,
    required this.animalName,
    required this.imageUrl,
    required this.description,
    required this.lifespan,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Colors.grey.shade300,
          width: 1.0,
        ),
      ),
      elevation: 2,
      color: Colors.white,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Animal Image
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[100],
              ),
              width: 100,
              height: 100,
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),

            // Animal Name, Description, and Lifespan
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    animalName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Lifespan: $lifespan',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple.shade700,
                    ),
                  ),
                ],
              ),
            ),

            // "Learn More" Button
            ElevatedButton(
              onPressed: () {
                // You can add a new page or a dialog to show more information
                print('Learn more about $animalName');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Viewing info for $animalName!')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 105, 0, 150),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              ),
              child: const Text(
                'Learn More',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}