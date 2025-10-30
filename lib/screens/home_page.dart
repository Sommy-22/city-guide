import 'package:city_guide/screens/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/city.dart';
import '../services/firestore_service.dart';
import '../widgets/city_card.dart';
import 'admin_dashboard.dart';
import 'city_page.dart';


class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<City> cities = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadCities();
  }

  Future<void> _loadCities() async {
    setState(() { loading = true; });
    final svc = Provider.of<FirestoreService>(context, listen: false);
    try {
      final c = await svc.getCities();
      setState(() { cities = c; });
    } catch (e) {
      // handle
    } finally {
      setState(() { loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cities'),
        actions: [
          IconButton(
            icon: Icon(Icons.admin_panel_settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AdminDashboard())),
          ),
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage())),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadCities,
        child: loading
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
          padding: EdgeInsets.all(12),
          itemCount: cities.length,
          itemBuilder: (context, i) => CityCard(city: cities[i], onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => CityPage(city: cities[i])));
          }),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // For beginners: adding example city quickly (admin would normally do this)
          final svc = Provider.of<FirestoreService>(context, listen: false);
          svc.addCity(City(
            id: '', // id will be set by service
            name: 'Sample City ${DateTime.now().millisecondsSinceEpoch}',
            description: 'This is a sample city added for demo.',
            imageUrl: 'https://picsum.photos/600/300',
          ));
          _loadCities();
        },
        child: Icon(Icons.add),
        tooltip: 'Add sample city',
      ),
    );
  }
}
