import 'package:flutter/material.dart';

final dataList = [
  {'title': 'Map', 'icon': Icons.map},
  {'title': 'Album', 'icon': Icons.photo_album},
  {'title': 'Phone', 'icon': Icons.phone},
  {'title': 'Camera', 'icon': Icons.camera},
  {'title': 'Gallery', 'icon': Icons.browse_gallery},
  {'title': 'Settings', 'icon': Icons.settings},
];

class GridDisplayScreen extends StatelessWidget {
  const GridDisplayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Grid Display Screen'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'GridView Builder',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: dataList.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          dataList[index]['icon'] as IconData,
                          size: 50,
                          color: Colors.white,
                        ),
                        Text(
                          dataList[index]['title'] as String,
                          style: TextStyle(
                            fontSize: 25,
                            color: Colors.white,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              Text(
                'GridView Custom',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              GridView.custom(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                semanticChildCount: dataList.length,
                childrenDelegate: SliverChildBuilderDelegate((context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          dataList[index]['icon'] as IconData,
                          size: 50,
                          color: Colors.white,
                        ),
                        Text(
                          dataList[index]['title'] as String,
                          style: TextStyle(
                            fontSize: 25,
                            color: Colors.white,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                  );
                }, childCount: dataList.length),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
