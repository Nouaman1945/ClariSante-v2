class Doctor {
  final String name;
  final String fullName;
  final String specialty;
  final String address;
  final String city;

  Doctor({
    required this.name,
    required this.fullName,
    required this.specialty,
    required this.address,
    required this.city,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      name: json['nom'] ?? 'Unknown Name',
      fullName: json['prenom'] ?? 'Unknown Full Name',
      specialty: json['specialite'] ?? 'Unknown Specialty',
      address: json['adresse_professionnelle'] ?? 'Unknown Address',
      city: json['ville'] ?? 'Unknown City',
    );
  }
}
