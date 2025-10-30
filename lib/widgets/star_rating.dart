import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final double rating;
  final int starCount;
  const StarRating({required this.rating, this.starCount = 5});

  Widget _buildStar(int index) {
    IconData icon;
    if (rating >= index + 1) {
      icon = Icons.star;
    } else if (rating > index && rating < index + 1) {
      icon = Icons.star_half;
    } else {
      icon = Icons.star_border;
    }
    return Icon(icon, size: 14, color: Colors.amber);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(starCount, (i) => _buildStar(i)),
    );
  }
}
