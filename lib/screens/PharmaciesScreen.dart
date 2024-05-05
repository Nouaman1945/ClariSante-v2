import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../models/Pharmacy.dart';

const String googleMapsApiKey = 'AIzaSyC22LXRnCSml3Ws6sKrg5GGGqow8T2Z1-U'; // Remplacez par votre clé Google Maps

class PharmaciesScreen extends StatefulWidget {
  @override
  _PharmaciesScreenState createState() => _PharmaciesScreenState();
}

class _PharmaciesScreenState extends State<PharmaciesScreen> {
  final Set<Marker> markers = {}; // Marqueurs pour Google Maps
  CameraPosition? cameraPosition; // Position initiale de la caméra
  List<Pharmacy> pharmacies = []; // Liste des pharmacies récupérées
  bool isLoading = true; // Indicateur de chargement

  @override
  void initState() {
    super.initState();
    getNearbyPharmacies(); // Obtenir les pharmacies proches au démarrage
  }

  Future<void> getNearbyPharmacies() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high); // Obtenir la position actuelle

      setState(() {
        cameraPosition = CameraPosition(
          target: LatLng(position.latitude, position.longitude),
          zoom: 15,
        );
      });

      final apiUrl = 'https://maps.googleapis.com/maps/api/place/nearbysearch/json?'
          'location=${position.latitude},${position.longitude}'
          '&radius=1500' // Rayon de recherche
          '&type=pharmacy'
          '&key=$googleMapsApiKey'; // Remplacez par votre clé

      final response = await http.get(Uri.parse(apiUrl)); // Requête HTTP pour obtenir les pharmacies
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'OK') {
          List<dynamic> results = data['results'];
          setState(() {
            isLoading = false; // Fin du chargement
            pharmacies.clear(); // Effacer les anciennes données
            markers.clear(); // Effacer les anciens marqueurs
            for (var result in results) {
              pharmacies.add(Pharmacy(
                name: result['name'],
                address: result['vicinity'],
              ));
              markers.add(createMarker(
                result['geometry']['location']['lat'],
                result['geometry']['location']['lng'],
                result['name'],
                result['vicinity'],
              ));
            }
          });
        } else {
          showErrorSnackBar('Erreur lors de la récupération des pharmacies: ${data["status"]}');
        }
      } else {
        showErrorSnackBar('Erreur lors de la récupération des pharmacies: ${response.statusCode}');
      }
    } catch (e) {
      showErrorSnackBar('Erreur lors de la récupération des pharmacies: $e');
    }
  }

  void showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Marker createMarker(double lat, double lng, String name, String address) {
    return Marker(
      markerId: MarkerId(name),
      position: LatLng(lat, lng),
      infoWindow: InfoWindow(title: name, snippet: address),
    );
  }

  Future<void> launchMaps(String address) async {
    final url = 'https://www.google.com/maps?q=' + Uri.encodeComponent(address); // Encodage de l'adresse
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url)); // Utilisation de launchUrl
    } else {
      showErrorSnackBar('Impossible de lancer Google Maps');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Pharmacies Near Me", style: TextStyle(color: Colors.white)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.cyan],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          if (cameraPosition != null)
            GoogleMap(
              initialCameraPosition: cameraPosition!,
              markers: markers,
            ),
          if (isLoading)
            Center(
              child: CircularProgressIndicator(),
            ),
          Container(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Pharmacies proches de vous',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: pharmacies.length,
                    itemBuilder: (context, index) {
                      var pharmacy = pharmacies[index];
                      return ListTile(
                        title: Text(
                          pharmacy.name,
                          style: TextStyle(color: Colors.black),
                        ),
                        subtitle: Text(pharmacy.address),
                        trailing: ElevatedButton(
                          onPressed: () => launchMaps(pharmacy.address),
                          child: Text('Ouvrir dans Maps'),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
