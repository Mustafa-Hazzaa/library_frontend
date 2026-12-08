
import 'package:flutter/material.dart';

class BooksFilterSheet extends StatefulWidget {
  final List<String> genres;
  final String? selectedGenre;
  final bool? availableOnly;

  const BooksFilterSheet({
    super.key,
    required this.genres,
    this.selectedGenre,
    this.availableOnly,
  });

  @override
  State<BooksFilterSheet> createState() => _BooksFilterSheetState();
}

class _BooksFilterSheetState extends State<BooksFilterSheet> {
  late String? selectedGenre;
  late bool? availableOnly;

  @override
  void initState() {
    super.initState();
    selectedGenre = widget.selectedGenre;
    availableOnly = widget.availableOnly;
  }

  void applyFilters() {
    Navigator.pop(context, {
      'genre': selectedGenre,
      'availableOnly': availableOnly,
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter books',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 20),

            Text(
              'Availability',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            RadioGroup<bool?>(
              groupValue: availableOnly,
              onChanged: (value) {
                setState(() => availableOnly = value);
              },
              child: const Column(
                children: [
                  RadioListTile<bool?>(
                    value: null,
                    title: Text('All books'),
                  ),
                  RadioListTile<bool?>(
                    value: true,
                    title: Text('Available only'),
                  ),
                  RadioListTile<bool?>(
                    value: false,
                    title: Text('Unavailable only'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Genre',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            DropdownButtonFormField<String?>(
              initialValue: selectedGenre,
              decoration: const InputDecoration(
                hintText: 'All genres',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('All genres'),
                ),
                ...widget.genres.map(
                  (genre) => DropdownMenuItem<String?>(
                    value: genre,
                    child: Text(genre),
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() => selectedGenre = value);
              },
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        selectedGenre = null;
                        availableOnly = null;
                      });
                    },
                    child: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: applyFilters,
                    child: const Text('Apply filters'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
