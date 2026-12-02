// Model class: converts raw JSON maps from PHP into a structured Dart object
// so the UI can safely access property.title, property.price, etc.
class PropertyModel {
  // 'dynamic' prevents type-mismatch crashes if MySQL/PHP sends numbers as strings (e.g. "6500").
  dynamic id;
  dynamic title;
  dynamic category;
  dynamic location;
  dynamic price;
  dynamic bedrooms;
  dynamic description;
  dynamic image;
  dynamic status;
  dynamic availability;

  // Constructor requiring all fields when creating a PropertyModel instance.
  PropertyModel({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.price,
    required this.bedrooms,
    required this.description,
    required this.image,
    required this.status,
    required this.availability,
  });

  // Factory constructor: reads a single JSON object (Map<String, dynamic>)
  // and maps each database column key to the matching Dart property.
  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      location: json['location'],
      price: json['price'],
      bedrooms: json['bedrooms'],
      description: json['description'],
      image: json['image'],
      status: json['status'],
      availability: json['availability'],
    );
  }
}
