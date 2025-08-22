// models/tutor.dart
class Tutor {
  final int? id; // Made nullable for new tutors (database auto-increments)
  final String name;
  final String gender;
  final String location;
  final String subject; // Ensure this matches your table schema
  final double fee;     // Ensure this matches your table schema (REAL in DB)
  final String timing;

  Tutor({
    this.id, // Now optional
    required this.name,
    required this.gender,
    required this.location,
    required this.subject,
    required this.fee,
    required this.timing,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'gender': gender,
      'location': location,
      'subject': subject,
      'fee': fee,
      'timing': timing,
    };
  }

  factory Tutor.fromMap(Map<String, dynamic> map) {
    return Tutor(
      id: map['id'] as int,
      name: map['name'] as String,
      gender: map[
          'gender'] as String, // Ensure 'gender' column name is consistent
      location:
          map['location'] as String, // Ensure 'location' column name is consistent
      subject:
          map['subject'] as String, // Ensure 'subject' column name is consistent
      fee: map['fee'] as double, // Ensure 'fee' column name is consistent and type is double
      timing:
          map['timing'] as String, // Ensure 'timing' column name is consistent
    );
  }
}