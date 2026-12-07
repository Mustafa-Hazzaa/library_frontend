import 'package:material_ui/material_ui.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset('assets/images/placeholder.jpg', fit: BoxFit.cover),
      ),
    );
  }
}
