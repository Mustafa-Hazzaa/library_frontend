import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/book.dart';
import '../widgets/book_cover_header.dart';
import '../widgets/book_form_bottom_bar.dart';
import '../widgets/book_form_fields.dart';

class BookFormScreen extends ConsumerStatefulWidget {
  const BookFormScreen({
    super.key,
    this.book,
  });

  final Book? book;

  bool get isEditMode => book != null;

  @override
  ConsumerState<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends ConsumerState<BookFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _authorController;
  late final TextEditingController _genreController;
  late final TextEditingController _priceController;
  late final TextEditingController _publicationYearController;
  late final TextEditingController _coverUrlController;
  late final TextEditingController _descriptionController;

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final book = widget.book;

    _titleController = TextEditingController(text: book?.title ?? '');
    _authorController = TextEditingController(text: book?.author ?? '');
    _genreController = TextEditingController(text: book?.genre ?? '');
    _priceController = TextEditingController(
      text: book != null ? book.price.toString() : '10',
    );
    _publicationYearController = TextEditingController(
      text: book != null ? book.publicationYear.toString() : '',
    );
    _coverUrlController = TextEditingController(text: book?.coverImageUrl ?? '');
    _descriptionController = TextEditingController(text: book?.description ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _genreController.dispose();
    _priceController.dispose();
    _publicationYearController.dispose();
    _coverUrlController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onPickCover() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('You can paste a cover URL below or hook image_picker here.'),
      ),
    );
  }

  Future<void> _onSubmit() async {
    if (_isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    try {
      final payload = <String, dynamic>{
        'id': widget.book?.id,
        'title': _titleController.text.trim(),
        'author': _authorController.text.trim(),
        'genre': _genreController.text.trim(),
        'publicationYear':
            int.tryParse(_publicationYearController.text.trim()) ?? 0,
        'averageRating': widget.book?.averageRating ?? 0.0,
        'coverImageUrl': _coverUrlController.text.trim().isEmpty
            ? null
            : _coverUrlController.text.trim(),
        'description': _descriptionController.text.trim(),
      };

      if (!mounted) return;
      Navigator.of(context).pop(payload);
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditMode = widget.isEditMode;

    return Scaffold(
      backgroundColor: AppcColors.lightYellow,
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookCoverHeader(
                coverUrl: _coverUrlController.text.trim(),
                title: isEditMode ? 'Edit Book Details' : 'Add New Book',
                isEditMode: isEditMode,
                onPickCover: _onPickCover,
              ),
              const SizedBox(height: 16),
              BookFormFields(
                titleController: _titleController,
                authorController: _authorController,
                genreController: _genreController,
                priceController: _priceController,
                publicationYearController: _publicationYearController,
                coverUrlController: _coverUrlController,
                descriptionController: _descriptionController,
                onCoverUrlChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BookFormBottomBar(
        isEditMode: isEditMode,
        isSubmitting: _isSubmitting,
        onCancel: () => Navigator.maybePop(context),
        onSubmit: _onSubmit,
      ),
    );
  }
}
