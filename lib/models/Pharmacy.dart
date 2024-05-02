class Pharmacy {
  final String name; // Nom de la pharmacie
  final String address; // Adresse de la pharmacie
  final double? distance; // Distance (optionnelle)

  // Constructeur de la classe
  Pharmacy({
    required this.name,
    required this.address,
    this.distance, // La distance peut être optionnelle
  });

  // Convertir l'objet Pharmacy en une carte (pour JSON ou autre)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'distance': distance,
    };
  }

  // Construire une pharmacie à partir d'un objet JSON
  factory Pharmacy.fromJson(Map<String, dynamic> json) {
    return Pharmacy(
      name: json['name'],
      address: json['address'],
      distance: json['distance'], // Peut être optionnel
    );
  }
}
