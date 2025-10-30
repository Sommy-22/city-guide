import 'package:flutter/material.dart';
import '../model/attraction.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AttractionDetailPage extends StatelessWidget {
  final Attraction attraction;
  const AttractionDetailPage({required this.attraction});

  @override
  Widget build(BuildContext context) {
    final LatLng pos = LatLng(attraction.lat, attraction.lng);
    return Scaffold(
      appBar: AppBar(title: Text(attraction.name)),
      body: ListView(children: [
        CachedNetworkImage(imageUrl: attraction.imageUrl, height: 220, width: double.infinity, fit: BoxFit.cover),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(attraction.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(attraction.description),
            SizedBox(height: 12),
            Text('Contact: ${attraction.contact}'),
            SizedBox(height: 8),
            Text('Opening hours: ${attraction.openingHours}'),
            SizedBox(height: 16),
            SizedBox(
              height: 240,
              child: FlutterMap(
                options: MapOptions(initialCenter: pos, initialZoom: 13),
                children: [
                  TileLayer(urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', subdomains: ['a', 'b', 'c']),
                  MarkerLayer(markers: [
                    Marker(point: pos, width: 80, height: 80, /**builder: (ctx) => Icon(Icons.location_on, color: Colors.red, size: 40),**/ child: Container()),
                  ]),
                ],
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
