import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/book_model.dart';

class FirestoreService {
  final CollectionReference _booksCollection =
      FirebaseFirestore.instance.collection('books');

  // Get all books (real-time stream)
  Stream<List<BookModel>> getBooks() {
    return _booksCollection.orderBy('title').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BookModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Add a new book
  Future<void> addBook(BookModel book) async {
    await _booksCollection.add(book.toMap());
  }

  // Update an existing book
  Future<void> updateBook(BookModel book) async {
    await _booksCollection.doc(book.id).update(book.toMap());
  }

  // Delete a book
  Future<void> deleteBook(String id) async {
    await _booksCollection.doc(id).delete();
  }
}