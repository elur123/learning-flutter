import 'package:flutter/material.dart';
import 'dart:math';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final random = Random();
    final pexelsImages = [
      // Sample Pexels image URLs (royalty-free photos)
      'https://images.pexels.com/photos/1402787/pexels-photo-1402787.jpeg',
      'https://images.pexels.com/photos/34950/pexels-photo.jpg',
      'https://images.pexels.com/photos/248797/pexels-photo-248797.jpeg',
      'https://images.pexels.com/photos/349758/pexels-photo-349758.jpeg',
      'https://images.pexels.com/photos/1108099/pexels-photo-1108099.jpeg',
      'https://images.pexels.com/photos/414171/pexels-photo-414171.jpeg',
      'https://images.pexels.com/photos/417173/pexels-photo-417173.jpeg',
      'https://images.pexels.com/photos/459225/pexels-photo-459225.jpeg',
      'https://images.pexels.com/photos/210012/pexels-photo-210012.jpeg',
      'https://images.pexels.com/photos/36717/amazing-animal-beautiful-beautifull.jpg',
      'https://images.pexels.com/photos/247431/pexels-photo-247431.jpeg',
      'https://images.pexels.com/photos/349377/pexels-photo-349377.jpeg',
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Gallery'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                // Pick a random Pexels image for each tile
                final url = pexelsImages[random.nextInt(pexelsImages.length)];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    '$url?auto=compress&cs=tinysrgb&h=300&w=300',
                    fit: BoxFit.cover,
                    errorBuilder: (context, _, __) => Container(
                      color: Colors.grey[300],
                      alignment: Alignment.center,
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
