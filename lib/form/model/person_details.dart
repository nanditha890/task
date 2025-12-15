

class PersonDetails {
  final int? id;        // nullable because DB will auto-generate
  final String name;
  final String phone;
  final String email;

  const PersonDetails({
    this.id,            // optional when inserting new records
    required this.name,
    required this.phone,
    required this.email,
  });

  // Convert from Map (e.g., SQLite row)
  factory PersonDetails.fromMap(Map<String, dynamic> map) {
    return PersonDetails(
      id: map['id'] as int?,
      name: map['name'] as String,
      phone: map['phone'] as String,
      email: map['email'] as String,
    );
  }

  // Convert to Map (for inserting/updating DB)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
    };
  }

  // Optional: copyWith for immutability
  PersonDetails copyWith({
    int? id,
    String? name,
    String? phone,
    String? email,
  }) {
    return PersonDetails(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
    );
  }

  @override
  String toString() {
    return 'PersonDetails(id: $id, name: $name, phone: $phone, email: $email)';
  }
}