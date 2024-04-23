import 'dart:convert';
import 'package:http/http.dart' as http;

class MedicineDatabase {
  final String openFdaEndpoint = 'https://api.fda.gov/drug/label.json';

  Future<String> findMedicine(String medicineName) async {
    final response = await http.get(
      Uri.parse('$openFdaEndpoint?search=openfda.brand_name:$medicineName'),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final results = jsonData['results'];

      if (results != null && results.isNotEmpty) {
        // Obtenez la première entrée et retournez-la sous forme de chaîne
        final firstResult = results[0];
        return firstResult.toString(); // Adapté pour vos besoins
      } else {
        return 'No information found for $medicineName';
      }
    } else {
      throw Exception('Failed to fetch data from OpenFDA');
    }
  }
}
