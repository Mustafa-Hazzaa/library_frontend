import 'package:book_page_flip/book_page_flip.dart';
import 'package:material_ui/material_ui.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});


  @override
  Widget build(BuildContext context) {
      return Scaffold(
        body: Center(
          child: BookFlip.builder(
            pageCount: 6,
            pageSize: const Size(360, 500),
            pageBuilder: (context, index) => ColoredBox(
              color: Colors.primaries[index % Colors.primaries.length],
              child: Center(
                child: Text(
                  'Page ${index + 1}',
                  style: const TextStyle(fontSize: 48, color: Colors.white),
                ),
              ),
            ),
          ),
        ),
      );
  }
}