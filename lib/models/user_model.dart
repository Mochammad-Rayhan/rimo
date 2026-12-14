import 'dart:convert';

class UserModel {
  final String name;
  final String email;
  final String phone;
  final String password;
  final List<String> selectedInterests;
  final String? selectedGoal;
  final DateTime registeredAt;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    this.selectedInterests = const [],
    this.selectedGoal,
    DateTime? registeredAt,
  }) : registeredAt = registeredAt ?? DateTime.now();

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? password,
    List<String>? selectedInterests,
    String? selectedGoal,
    DateTime? registeredAt,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      selectedInterests: selectedInterests ?? this.selectedInterests,
      selectedGoal: selectedGoal ?? this.selectedGoal,
      registeredAt: registeredAt ?? this.registeredAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'selectedInterests': selectedInterests,
      'selectedGoal': selectedGoal,
      'registeredAt': registeredAt.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      password: map['password'] ?? '',
      selectedInterests: List<String>.from(map['selectedInterests'] ?? []),
      selectedGoal: map['selectedGoal'],
      registeredAt: map['registeredAt'] != null
          ? DateTime.tryParse(map['registeredAt']) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'UserModel(name: $name, email: $email, phone: $phone, selectedInterests: $selectedInterests, selectedGoal: $selectedGoal)';
  }
}
