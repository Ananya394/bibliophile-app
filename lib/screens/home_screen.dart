import 'package:flutter/material.dart';
import '../widgets/book_card.dart';
import '../models/book.dart';

class HomeScreen extends StatelessWidget {
 final List<Book> books = [
  Book(
    title: 'পদ্মাপুরাণ',
    author: 'Author A',
    coverUrl: 'https://via.placeholder.com/150',
    rating: 4.5,
    publisher: 'Bangla Publisher',
    pages: 320,
    publishedDate: '2022',
    summary: 'This is a summary of পদ্মাপুরাণ. It gives an overview of the story.',
    reviews: [
      'Very interesting book!',
      'I loved the writing style.',
      'Good for Bangla readers.',
    ],
    genres:[
      'thriller',
      'horror'
    ],
    isbn: '2000266'
  ),
  Book(
    title: 'বাংলার ইতিহাস',
    author: 'Author B',
    coverUrl: 'https://via.placeholder.com/150',
    rating: 4.0,
    publisher: 'Historical Publisher',
    pages: 250,
    publishedDate: '2021',
    summary: 'বাংলার ইতিহাস provides an insight into the history of Bengal.',
    reviews: [
      'Very informative!',
      'A must-read for history lovers.',
    ],
    genres:[
      'thriller',
      'horror'
    ],
    isbn: '2000266',
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bangla Book Hub')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return BookCard(book: books[index]);
        },
      ),
    );
  }
}
