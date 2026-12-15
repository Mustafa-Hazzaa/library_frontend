class Book {
  final int id;
  final String title;
  final String description;
  final String genre;
  final String author;
  final String? coverImageUrl;
  final bool available;
  final int publicationYear;
  final double averageRating;
  final double price = 10;

  const Book({
    required this.id,
    required this.title,
    required this.description,
    required this.available,
    required this.genre,
    required this.author,
    required this.publicationYear,
    required this.averageRating,
    this.coverImageUrl,
  });

}