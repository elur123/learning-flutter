import 'package:flutter/material.dart';

final dataList = [
  {'title': 'Map', 'icon': Icons.map},
  {'title': 'Album', 'icon': Icons.photo_album},
  {'title': 'Phone', 'icon': Icons.phone},
  {'title': 'Camera', 'icon': Icons.camera},
  {'title': 'Gallery', 'icon': Icons.browse_gallery},
  {'title': 'Settings', 'icon': Icons.settings},
];

class ListDisplayScreen extends StatelessWidget {
  const ListDisplayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Display Screen'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(10),
          width: double.infinity,
          // Let content define height; avoid forcing full screen inside a scroll view
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ListView Builder',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ListView.builder(
                itemCount: dataList.length,
                physics:
                    const NeverScrollableScrollPhysics(), // disable inner scroll
                shrinkWrap: true, // let list size to its content
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(dataList[index]['icon'] as IconData),
                    title: Text(dataList[index]['title'] as String),
                  );
                },
              ),
              SizedBox(height: 10),
              Text(
                'ListView Separated',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ListView.separated(
                itemCount: dataList.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(dataList[index]['icon'] as IconData),
                    title: Text(dataList[index]['title'] as String),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(
                    color: Colors.grey,
                    thickness: 0.5,
                    indent: 20,
                    endIndent: 20,
                  );
                },
              ),
              SizedBox(height: 10),
              Text(
                'ListTile Widget',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ListView(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                children: [
                  ListTile(leading: Icon(Icons.map), title: Text('Map')),
                  ListTile(
                    leading: Icon(Icons.photo_album),
                    title: Text('Album'),
                  ),
                  ListTile(leading: Icon(Icons.phone), title: Text('Phone')),
                  ListTile(leading: Icon(Icons.camera), title: Text('Camera')),
                  ListTile(
                    leading: Icon(Icons.browse_gallery),
                    title: Text('Gallery'),
                  ),
                  ListTile(
                    leading: Icon(Icons.settings),
                    title: Text('Settings'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
