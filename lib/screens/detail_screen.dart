import 'package:flutter/material.dart';
import '../models/book.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียดหนังสือ')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('จำนวนหน้า: ${book.pages} หน้า'),
            const SizedBox(height: 8),
            Text('สถานะ: ${book.finished ? "อ่านจบแล้ว" : "ยังไม่อ่านจบ"}'),
            const SizedBox(height: 24),
            if (!book.finished)
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('อ่านจบแล้ว'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
