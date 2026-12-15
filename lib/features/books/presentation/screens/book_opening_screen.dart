import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';

class BookOpeningScreen extends StatelessWidget{
    const BookOpeningScreen({super.key,required Book book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('This is the Book Opening Screen'),
      ),
    );
  }
}