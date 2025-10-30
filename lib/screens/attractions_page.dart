import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/attraction.dart';
import '../model/city.dart';
import '../services/firestore_service.dart';
import '../widgets/attraction_card.dart';
import 'attraction_details_page.dart';


class AttractionsPage extends StatefulWidget {
  final City city;
  const AttractionsPage({required this.city});

  @override
  _AttractionsPageState createState() => _AttractionsPageState();
}

class _AttractionsPageState extends State<AttractionsPage> {
  List<Attraction> attractions = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadAttractions();
  }

  Future<void> _loadAttractions() async {
    setState(() { loading = true; });
    final svc = Provider.of<FirestoreService>(context, listen: false);
    final result = await svc.getAttractionsForCity(widget.city.id);
    setState(() { attractions = result; loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.city.name} - Attractions'),
      ),
      body: loading ? Center(child: CircularProgressIndicator()) : ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: attractions.length,
        itemBuilder: (context, i) {
          final item = attractions[i];
          return AttractionCard(
            attraction: item,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AttractionDetailPage(attraction: item))),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Quick add demo attraction (admin normally)
          final svc = Provider.of<FirestoreService>(context, listen: false);
          final a = Attraction(
            id: '',
            cityId: widget.city.id,
            name: 'Sample Attraction ${DateTime.now().millisecondsSinceEpoch}',
            description: 'Nice place to visit.',
            imageUrl: 'https://picsum.photos/500/300',
            lat: 6.5244, // example coords (Lagos)
            lng: 3.3792,
            rating: 4.1,
            contact: '+234-000-0000',
            openingHours: '9:00 - 18:00',
          );
          await svc.addAttraction(a);
          await _loadAttractions();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
