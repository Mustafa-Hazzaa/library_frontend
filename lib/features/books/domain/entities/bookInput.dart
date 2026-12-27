class BookTranslation {
  const BookTranslation({
    required this.language, 
    required this.title,
    this.description = '',
  });

  final String language;
  final String title;
  final String description;
}

class BookInput {
  const BookInput({
    this.authorId,
    this.authorName,
    this.genre = '',
    this.publishedYear,
    this.totalCopies,
    this.availableCopies,
    this.translations = const [],
    this.imagePath,
    this.imageUrl,
  });

  final int? authorId;


  final String? authorName;
  final String genre;
  final int? publishedYear;
  final int? totalCopies;
  final int? availableCopies;
  final List<BookTranslation> translations;


  final String? imagePath;


  final String? imageUrl;

  BookTranslation? translationFor(String language) {
    for (final t in translations) {
      if (t.language == language) return t;
    }
    return null;
  }
}