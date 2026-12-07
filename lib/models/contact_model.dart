class ContactModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? imagePath;

  ContactModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.imagePath,
  });
}
