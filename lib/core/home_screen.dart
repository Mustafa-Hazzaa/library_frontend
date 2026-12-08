import 'package:material_ui/material_ui.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Image.asset("assets/images/placeholder.jpg", fit: BoxFit.cover),
    );
  }
}
