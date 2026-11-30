class UserProfileModel {
  final String id;
  final String fullName;
  final String phone;
  final String email;
  final DateTime? createdAt;

  UserProfileModel({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    this.createdAt,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id']?.toString() ?? '',
      fullName: json['fullName'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
    );
  }
}