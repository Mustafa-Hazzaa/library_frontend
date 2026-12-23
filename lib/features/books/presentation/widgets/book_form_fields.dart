import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';

class BookFormFields extends StatelessWidget {
  const BookFormFields({
    super.key,
    required this.titleController,
    required this.authorController,
    required this.genreController,
    required this.priceController,
    required this.publicationYearController,
    required this.coverUrlController,
    required this.descriptionController,
    required this.onCoverUrlChanged,
  });

  final TextEditingController titleController;
  final TextEditingController authorController;
  final TextEditingController genreController;
  final TextEditingController priceController;
  final TextEditingController publicationYearController;
  final TextEditingController coverUrlController;
  final TextEditingController descriptionController;
  final ValueChanged<String> onCoverUrlChanged;

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.72),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.14)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.14)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppcColors.cerulean, width: 1.5),
      ),
    );
  }

  Widget _label(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(context, 'Book Title'),
          TextFormField(
            controller: titleController,
            textInputAction: TextInputAction.next,
            decoration: _decoration('e.g. Clean Architecture'),
            validator: (value) =>
                (value == null || value.trim().isEmpty) ? 'Title is required' : null,
          ),
          const SizedBox(height: 16),

          _label(context, 'Author'),
          TextFormField(
            controller: authorController,
            textInputAction: TextInputAction.next,
            style: const TextStyle(color: AppcColors.cerulean),
            decoration: _decoration('e.g. Robert C. Martin'),
            validator: (value) =>
                (value == null || value.trim().isEmpty) ? 'Author is required' : null,
          ),
          const SizedBox(height: 16),

          _label(context, 'Category / Genre'),
          TextFormField(
            controller: genreController,
            textInputAction: TextInputAction.next,
            decoration: _decoration('e.g. Software Engineering'),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label(context, 'Price (\$)'),
                    TextFormField(
                      controller: priceController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      textInputAction: TextInputAction.next,
                      decoration: _decoration('29.99'),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),      
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label(context, 'Pub. Year'),
                    TextFormField(
                      controller: publicationYearController,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      decoration: _decoration('2017'),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) return null;
                        final year = int.tryParse(value.trim());
                        if (year == null || year < 1000 || year > DateTime.now().year + 1) {
                          return 'Invalid';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _label(context, 'Cover Image URL'),
          TextFormField(
            controller: coverUrlController,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.next,
            onChanged: onCoverUrlChanged,
            decoration: _decoration('https://covers.openlibrary.org/...'),
          ),
          const SizedBox(height: 16),

          _label(context, 'Overview / Description'),
          TextFormField(
            controller: descriptionController,
            maxLines: 5,
            minLines: 3,
            decoration: _decoration('Enter a summary of the book...'),
            validator: (value) => (value == null || value.trim().isEmpty)
                ? 'Overview is required'
                : null,
          ),
        ],
      ),
    );
  }
}
