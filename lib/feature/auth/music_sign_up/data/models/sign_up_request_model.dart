class SignUpRequestModel {
  SignUpRequestModel({
    required this.name,
    required this.email,
    required this.password,
    this.uid,
    this.phone,
    this.imageUrl,
  });
  final String? uid;
  final String name;
  final String email;
  final String password;
  final String? phone;
  final String? imageUrl;

  // Convert to JSON for Firestore
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'imageUrl': imageUrl,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }
}
