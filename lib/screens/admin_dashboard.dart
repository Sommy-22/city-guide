import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/city.dart';
import '../services/firestore_service.dart';

class AdminDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final svc = Provider.of<FirestoreService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Admin Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Text('Admin quick actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          ElevatedButton.icon(
            icon: Icon(Icons.add_business),
            label: Text('Add sample city'),
            onPressed: () async {
              await svc.addCity(City(id: '', name: '', description: '', imageUrl: ''));
            },
          ),
          SizedBox(height: 10),
          Text('Use the Firestore console to add/edit content for production.'),
        ]),
      ),
    );
  }
}
