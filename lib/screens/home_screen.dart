import 'package:flutter/material.dart';
import 'add_screen.dart';
import '../models/book.dart'; // หรือเช็กชื่อไฟล์จริงใน lib/models/
import '../config.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // P6: list ของหนังสืออยู่ที่เดียว (HomeScreen เป็นเจ้าของ)
  final List<Book> _books = [];

  int get _finishedCount => _books.where((b) => b.finished).length;

  // P4: เปิด AddScreen และรอผลลัพธ์ (กด Back จะได้ null)
  Future<void> _openAddScreen() async {
    final Book? newBook = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted) return;
    if (newBook != null) {
      setState(() {
        _books.add(newBook);
      });
    }
  }

  // P5: เปิด DetailScreen และรอผลลัพธ์ (กด "อ่านจบแล้ว" จะได้ true)
  Future<void> _openDetailScreen(Book book) async {
    final bool? markedDone = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted) return;
    if (markedDone == true && !book.finished) {
      setState(() {
        book.finished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // P1: AppBar แสดงรหัสนักศึกษา
        title: const Text('บันทึกการอ่าน · $studentId'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              // P3: ตัวนับ "อ่านจบ m/n เล่ม" แสดงตลอดเวลา
              'อ่านจบ $_finishedCount/${_books.length} เล่ม',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(
                    // P1: ข้อความเมื่อ list ว่าง
                    child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'),
                  )
                : ListView.builder(
                    itemCount: _books.length,
                    itemBuilder: (context, index) {
                      final b = _books[index];
                      return InkWell(
                        onTap: () => _openDetailScreen(b),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          // P3: ใช้ Row (ห้ามใช้ ListTile)
                          child: Row(
                            children: [
                              CircleAvatar(child: Text('${b.pages}')),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  b.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    decoration: b.finished
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                b.finished
                                    ? Icons.check_circle
                                    : Icons.menu_book,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}
