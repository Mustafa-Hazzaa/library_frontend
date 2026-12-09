
class Book {
  final int id;
  final String title;
  final String description;
  final int availableCopies;
  final int totalCopies;
  final String genre;
  final String author;
  final double price;

  const Book({
    required this.id,
    required this.title,
    required this.description,
    required this.availableCopies,
    required this.totalCopies,
    required this.genre,
    required this.author,
    this.price = 0,
  });

  bool get isAvailable => availableCopies > 0;
}
