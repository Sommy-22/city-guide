import 'package:flutter/material.dart';
import '../model/city.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'attractions_page.dart';

class CityPage extends StatelessWidget {
  final City city;
  const CityPage({required this.city});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(city.name),
      ),
      body: ListView(
        children: [
          CachedNetworkImage(
            imageUrl: city.imageUrl,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (c, s) => Container(height: 220, color: Colors.grey[300]),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(city.description, style: TextStyle(fontSize: 16)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => AttractionsPage(city: city)));
              },
              icon: Icon(Icons.list),
              label: Text('View Attractions'),
            ),
          ),
        ],
      ),
    );
  }
}
