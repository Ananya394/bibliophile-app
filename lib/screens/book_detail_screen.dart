import 'package:flutter/material.dart';
import '../models/book.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;

  BookDetailScreen({required this.book});

  @override
  _BookDetailScreenState createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  double userRating = 0.0;
  final TextEditingController reviewController = TextEditingController();

  Widget buildRatingStars(double rating) {
    int fullStars = rating.floor();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        if (index < fullStars) {
          return Icon(Icons.star, color: Colors.orange);
        } else {
          return Icon(Icons.star_border, color: Colors.orange);
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Image
            Center(
              child: Container(
                width: 150,
                height: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(book.coverUrl),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(0, 4))
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),

            // Title & Author
            Text(book.title,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(book.author,
                style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
            SizedBox(height: 8),
            buildRatingStars(book.rating),
            SizedBox(height: 12),

            // Genre Tags
            Wrap(
              spacing: 8.0,
              children: book.genres
                  .map((genre) => Chip(label: Text(genre)))
                  .toList(),
            ),
            SizedBox(height: 16),

            // Book Information
            ExpansionTile(
              title: Text("Book Information",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              children: [
                ListTile(title: Text("Publisher: ${book.publisher}")),
                ListTile(title: Text("Published: ${book.publishedDate}")),
                ListTile(title: Text("Pages: ${book.pages}")),
                ListTile(title: Text("ISBN: ${book.isbn}")),
              ],
            ),
            SizedBox(height: 16),

            // Summary
            Text("Summary",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(book.summary),
            SizedBox(height: 16),

            // User Rating
            Text("Rate this Book",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Row(
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    index < userRating ? Icons.star : Icons.star_border,
                    color: Colors.orange,
                  ),
                  onPressed: () {
                    setState(() {
                      userRating = index + 1.0;
                    });
                  },
                );
              }),
            ),
            SizedBox(height: 16),

            // Review Input
            Text("Write a Review",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            TextField(
              controller: reviewController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Share your thoughts about this book",
              ),
              maxLines: 3,
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if (reviewController.text.isNotEmpty) {
                  setState(() {
                    book.reviews.add(reviewController.text);
                    reviewController.clear();
                  });
                }
              },
              child: Text("Submit Review"),
            ),
            SizedBox(height: 16),

            // Reviews List
            Text("Reviews",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Column(
              children: book.reviews
                  .map((review) => Card(
                        margin: EdgeInsets.symmetric(vertical: 4),
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(review),
                        ),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
