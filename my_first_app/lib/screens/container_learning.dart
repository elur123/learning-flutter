import 'package:flutter/material.dart';

class ContainerLearningScreen extends StatelessWidget {
  const ContainerLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Container Learning'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Basic Container
            _buildSection(
              title: '1. Basic Container',
              description: 'A simple container with no special properties',
              child: Container(
                width: 100,
                height: 100,
                color: Colors.blue,
                child: const Center(
                  child: Text('Basic', style: TextStyle(color: Colors.white)),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Container with Padding
            _buildSection(
              title: '2. Container with Padding',
              description: 'Container with internal spacing using padding',
              child: Container(
                width: 150,
                height: 80,
                color: Colors.green,
                padding: const EdgeInsets.all(24),
                child: const Text(
                  'Padded Text',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Container with Margin
            _buildSection(
              title: '3. Container with Margin',
              description: 'Container with external spacing using margin',
              child: Container(
                width: 120,
                height: 80,
                color: Colors.orange,
                margin: const EdgeInsets.all(20),
                child: const Center(
                  child: Text(
                    'Margined',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Container with Border
            _buildSection(
              title: '4. Container with Border',
              description: 'Container with border decoration',
              child: Container(
                width: 120,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  border: Border.all(color: Colors.black, width: 3),
                ),
                child: const Center(
                  child: Text(
                    'Bordered',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Container with BorderRadius
            _buildSection(
              title: '5. Container with BorderRadius',
              description: 'Container with rounded corners',
              child: Container(
                width: 120,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Center(
                  child: Text('Rounded', style: TextStyle(color: Colors.white)),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Container with BoxShadow
            _buildSection(
              title: '6. Container with BoxShadow',
              description: 'Container with shadow effect',
              child: Container(
                width: 120,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text('Shadow', style: TextStyle(color: Colors.white)),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Container with Gradient
            _buildSection(
              title: '7. Container with Gradient',
              description: 'Container with gradient background',
              child: Container(
                width: 120,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.pink, Colors.purple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Center(
                  child: Text(
                    'Gradient',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Container with Constraints
            _buildSection(
              title: '8. Container with Constraints',
              description:
                  'Container with size constraints (min/max width/height)',
              child: Container(
                constraints: const BoxConstraints(
                  minWidth: 100,
                  maxWidth: 200,
                  minHeight: 50,
                  maxHeight: 100,
                ),
                color: Colors.indigo,
                child: const Center(
                  child: Text(
                    'Constrained',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Container with Transform
            _buildSection(
              title: '9. Container with Transform',
              description: 'Container with rotation and scaling',
              child: Transform.rotate(
                angle: 0.2, // 0.2 radians rotation
                child: Container(
                  width: 100,
                  height: 60,
                  color: Colors.amber,
                  child: const Center(
                    child: Text(
                      'Rotated',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Complex Container Example
            _buildSection(
              title: '10. Complex Container Example',
              description: 'Container combining multiple properties',
              child: Container(
                width: 150,
                height: 100,
                margin: const EdgeInsets.symmetric(vertical: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.cyan, Colors.blue],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      spreadRadius: 3,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: Colors.white, size: 24),
                    SizedBox(height: 4),
                    Text(
                      'Complex',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Container Properties Summary
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Container Properties Summary:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text('• width & height: Set container dimensions'),
                  Text(
                    '• color: Background color (use with decoration for more control)',
                  ),
                  Text('• padding: Internal spacing'),
                  Text('• margin: External spacing'),
                  Text(
                    '• decoration: BoxDecoration for borders, gradients, shadows',
                  ),
                  Text('• constraints: Min/max size constraints'),
                  Text(
                    '• transform: Apply transformations (rotate, scale, translate)',
                  ),
                  Text('• alignment: How child is positioned within container'),
                  Text('• child: The widget inside the container'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String description,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          description,
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}
