import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../model/city.dart';

class CityCard extends StatelessWidget {
  final City city;
  final VoidCallback onTap;
  const CityCard({required this.city, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        child: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.horizontal(left: Radius.circular(12)),
            child: CachedNetworkImage(
              imageUrl: city.imageUrl,
              width: 120,
              height: 90,
              fit: BoxFit.cover,
              placeholder: (c, s) => Container(width:120, height:90, color: Colors.grey[300]),
              errorWidget: (c, s, e) => Container(width:120, height:90, color: Colors.grey[300], child: Icon(Icons.error)),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(city.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text(city.description, maxLines: 2, overflow: TextOverflow.ellipsis),
              ]),
            ),
          )
        ]),
      ),
    );
  }
}
