class Book {
  final String title;
  final String author;
  final String coverUrl;
  final double rating;
  final String publisher;
  final int pages;
  final String publishedDate;
  final String summary;
  final List<String> reviews;
   final List<String> genres; // NEW
  final String isbn;

  Book({
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.rating,
    required this.publisher,
    required this.pages,
    required this.publishedDate,
    required this.summary,
    required this.reviews,
    required this.genres, // NEW
    required this.isbn,
  });
}
