import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

import '../model/attraction.dart';
import '../model/city.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String cityCollection = 'cities';
  final String attractionCollection = 'attractions';

  // Cities
  Future<List<City>> getCities() async {
    final snap = await _db.collection(cityCollection).get();
    return snap.docs.map((d) => City.fromMap(d.id, d.data())).toList();
  }

  Future<void> addCity(City c) async {
    final id = Uuid().v4();
    await _db.collection(cityCollection).doc(id).set(c.toMap());
  }

  // Attractions
  Future<List<Attraction>> getAttractionsForCity(String cityId) async {
    final snap = await _db.collection(attractionCollection).where('cityId', isEqualTo: cityId).get();
    return snap.docs.map((d) => Attraction.fromMap(d.id, d.data())).toList();
  }

  Future<void> addAttraction(Attraction a) async {
    final id = Uuid().v4();
    await _db.collection(attractionCollection).doc(id).set(a.toMap());
  }

  Future<void> updateAttraction(String id, Map<String, dynamic> data) async {
    await _db.collection(attractionCollection).doc(id).update(data);
  }

  Future<void> deleteAttraction(String id) async {
    await _db.collection(attractionCollection).doc(id).delete();
  }
}