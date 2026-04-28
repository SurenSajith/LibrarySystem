class BookModel {
  final String? id;
  final String title;
  final String description;

  BookModel({
    this.id,
    required this.title,
    required this.description,
  });

  // Convert from Firestore to BookModel
  factory BookModel.fromMap(Map<String, dynamic> map, String id) {
    return BookModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
    );
  }

  // Convert BookModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
    };
  }
}