// Modèles de données
class Doctor {
  final String name;
  final String specialty;

  Doctor({required this.name, required this.specialty});
}

class Medication {
  final String name;
  final String instructions;

  Medication({required this.name, required this.instructions});
}

class Pharmacy {
  final String name;
  final String address;

  Pharmacy({required this.name, required this.address});
}

// Données statiques
List<Doctor> doctors = [
  Doctor(name: 'Dr. Smith', specialty: 'Cardiologist'),
  Doctor(name: 'Dr. Johnson', specialty: 'Pediatrician'),
];

List<Medication> medications = [
  Medication(name: 'Aspirin', instructions: 'Take with water after meals.'),
  Medication(name: 'Amoxicillin', instructions: 'Take one capsule every 8 hours.'),
];

List<Pharmacy> pharmacies = [
  Pharmacy(name: 'City Pharmacy', address: '123 Main Street'),
  Pharmacy(name: 'Quick Meds', address: '456 Oak Avenue'),
];
