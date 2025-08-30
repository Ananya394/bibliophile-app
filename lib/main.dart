import 'package:flutter/material.dart';
import 'screens/book_detail_screen.dart';
import 'models/book.dart';

void main() {
  runApp(MaterialApp(home: BookDetailScreen(
    book: Book(
      title: "পদ্মাপুরাণ",
      author: "Author A",
      coverUrl: "https://via.placeholder.com/150",
      rating: 4.5,
      publisher: "Bangla Publisher",
      pages: 320,
      publishedDate: "2022",
      summary: "This is the summary of the book. It gives an overview of the story.",
      reviews: [
        "Very interesting book!",
        "I loved the writing style.",
        "Good for Bangla readers."
      ],
      genres:[
      'thriller',
      'horror'
    ],
    isbn: '2000266'
    ),
  )));
}
