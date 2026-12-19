import 'package:material_ui/material_ui.dart';

class DaysStepper extends StatelessWidget {
  const DaysStepper({
    super.key,
    required this.days,
    required this.onChanged,
    this.minDays = 1,
    this.maxDays = 30,
  });
 
  final int days;
  final ValueChanged<int> onChanged;
  final int minDays;
  final int maxDays;
 
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: days > minDays ? () => onChanged(days - 1) : null,
          icon: const Icon(Icons.remove_circle_outline),
        ),

        SizedBox(
          width: 64,
          child: Text(
            '$days days',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        
        IconButton(
          onPressed: days < maxDays ? () => onChanged(days + 1) : null,
          icon: const Icon(Icons.add_circle_outline),
        ),
      ],
    );
  }
}
 