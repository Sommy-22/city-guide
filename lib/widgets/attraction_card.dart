import 'package:city_guide/widgets/star_rating.dart';
import 'package:flutter/material.dart';
import '../model/attraction.dart';
import 'package:cached_network_image/cached_network_image.dart';


class AttractionCard extends StatelessWidget {
  final Attraction attraction;
  final VoidCallback onTap;

  const AttractionCard({required this.attraction, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        child: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.horizontal(left: Radius.circular(12)),
            child: CachedNetworkImage(
              imageUrl: attraction.imageUrl,
              width: 120, height: 90, fit: BoxFit.cover,
              placeholder: (c, s) => Container(width:120, height:90, color: Colors.grey[200]),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(attraction.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text(attraction.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                SizedBox(height: 6),
                Row(children: [
                  StarRating(rating: attraction.rating),
                  SizedBox(width: 6),
                  Text(attraction.rating.toStringAsFixed(1)),
                ]),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}
