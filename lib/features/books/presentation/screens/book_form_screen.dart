import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:library_frontend/features/books/domain/entities/bookInput.dart';
import 'package:library_frontend/features/books/domain/entities/genre.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod/src/framework.dart';

import '../../../../core/widgets/l10n.dart';
import '../../data/repositories/books_repository_provider.dart';
import '../../domain/entities/author.dart';
import '../providers/book_form_providers.dart';
import '../providers/books_notifier.dart';
import '../providers/genres_provider.dart';
import '../widgets/select_sheet.dart';

enum BookFormResult { saved, deleted }

const _maxImageBytes = 5048 * 1024;

class BookFormScreen extends ConsumerWidget {
  const BookFormScreen({super.key, this.bookId});


  final int? bookId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = bookId;
    if (id == null) return const _BookFormBody();

    return ref
        .watch(bookForEditProvider(id))
        .when(
          loading: () => Scaffold(
            appBar: AppBar(),
            body: const Center(child: CircularProgressIndicator()),
          ),
          error: (_, _) => Scaffold(
            appBar: AppBar(),
            body: Center(
              child: FilledButton(
                onPressed: () => ref.invalidate(bookForEditProvider(id)),
                child: Text(context.l10n.retry),
              ),
            ),
          ),
          data: (data) => _BookFormBody(bookId: id, initial: data),
        );
  }
}

class _BookFormBody extends ConsumerStatefulWidget {
  const _BookFormBody({this.bookId, this.initial});

  final int? bookId;
  final BookInput? initial;

  @override
  ConsumerState<_BookFormBody> createState() => _BookFormBodyState();
}

class _BookFormBodyState extends ConsumerState<_BookFormBody> {
  final _formKey = GlobalKey<FormState>();
  final _titleArFocus = FocusNode();
  final _titleEnFocus = FocusNode();
  bool _pickingImage = false;

  late final TextEditingController _titleAr;
  late final TextEditingController _descAr;
  late final TextEditingController _titleEn;
  late final TextEditingController _descEn;
  late final TextEditingController _year;
  late final TextEditingController _total;
  

  String _language = 'ar';
  int? _authorId;
  String? _authorName;
  Genre? _genre;
  String? _initialAuthorName;
  String? _initialGenre;
  String? _imagePath;
  String? _imageUrl;
  bool _submitted = false;
  bool _saving = false;

  bool get _isEdit => widget.bookId != null;
  bool get _isArabic => _language == 'ar';

  TextDirection get _fieldDirection =>
    _isArabic ? TextDirection.rtl : TextDirection.ltr;

  TextAlign get _fieldAlignment =>
    _isArabic ? TextAlign.right : TextAlign.left;

  String _localized(String ar, String en) {
    return _isArabic ? ar : en;
}

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    final ar = initial?.translationFor('ar');
    final en = initial?.translationFor('en');

    _titleAr = TextEditingController(text: ar?.title ?? '');
    _descAr = TextEditingController(text: ar?.description ?? '');
    _titleEn = TextEditingController(text: en?.title ?? '');
    _descEn = TextEditingController(text: en?.description ?? '');
    _year = TextEditingController(
      text: initial?.publishedYear?.toString() ?? '',
    );
       _total = TextEditingController(
      text: initial?.totalCopies?.toString() ?? '',
    );
   
       _authorId = initial?.authorId;
    _initialAuthorName = initial?.authorName;
    _initialGenre = (initial?.genre ?? '').isEmpty ? null : initial!.genre;
    _imageUrl = initial?.imageUrl;

   
    ref.listenManual(authorsProvider, (_, next) {
      final authors = next.asData?.value;
      final name = _initialAuthorName;
      if (authors == null || name == null || _authorId != null) return;

      for (final a in authors) {
        if (a.name.trim().toLowerCase() == name.trim().toLowerCase()) {
          setState(() {
            _authorId = a.id;
            _authorName = a.name;
          });
          return;
        }
      }
    }, fireImmediately: true);

    ref.listenManual(genresProvider, (_, next) {
      final genres = next.asData?.value;
      final raw = _initialGenre;
      if (genres == null || raw == null || _genre != null) return;

      final value = raw.trim().toLowerCase();
      for (final g in genres) {
        if (g.name.toLowerCase() == value) {
          setState(() => _genre = g as Genre?);
          return;
        }
      }
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _titleAr.dispose();
    _descAr.dispose();
    _titleEn.dispose();
    _descEn.dispose();
    _year.dispose();
    _total.dispose();
    _titleArFocus.dispose();
    _titleEnFocus.dispose();
    super.dispose();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _changeLanguage(String language) {
  if (_language == language) return;

  setState(() {
    _language = language;
  });

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;

    if (language == 'ar') {
      _titleArFocus.requestFocus();
    } else {
      _titleEnFocus.requestFocus();
    }
  });
}

  String? _authorLabel(List<Author>? authors) {
    if (_authorName != null) return _authorName;
    final id = _authorId;
    if (id == null || authors == null) return null;
    for (final a in authors) {
      if (a.id == id) return a.name;
    }
    return null;
  }

    String _errorMessage(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map) {
        final errors = data['errors'];
        if (errors is Map && errors.isNotEmpty) {
          final first = errors.values.first;
          if (first is List && first.isNotEmpty) return '${first.first}';
        }
        final message = data['message'];
        if (message is String && message.isNotEmpty) return message;
      }
    }
    return context.l10n.bookFormSaveFailed;
  }

  Future<void> _pickImage() async {
  if (_pickingImage) return;

  _pickingImage = true;

  try {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 85,
    );

    if (picked == null || !mounted) return;

    final size = await File(picked.path).length();

    if (!mounted) return;

    if (size > _maxImageBytes) {
      _snack(context.l10n.bookFormImageTooLarge);
      return;
    }

    setState(() => _imagePath = picked.path);
  } catch (error) {
    debugPrint('Image picker failed: $error');

    if (mounted) {
      _snack('Could not open gallery. Please try again.');
    }
  } finally {
    _pickingImage = false;
  }
}

  Future<Author?> _createAuthor(String name) async {
    try {
      final author = await ref.read(booksRepositoryProvider).createAuthor(name);
      ref.invalidate(authorsProvider);
      return author;
    } catch (_) {
      if (mounted) _snack(context.l10n.bookFormSaveFailed);
      return null;
    }
  }

  Future<void> _pickAuthor() async {
    final List<Author> authors;
    try {
      authors = await ref.read(authorsProvider.future);
        } catch (error) {
      debugPrint('load authors failed: $error');
      if (mounted) _snack(_errorMessage(error));
      return;
    }
    if (!mounted) return;

    final picked = await showSelectSheet<Author>(
      context: context,
      title: context.l10n.bookFormSelectAuthor,
      items: authors,
      labelOf: (a) => a.name,
      isSelected: (a) => a.id == _authorId,
      createLabel: context.l10n.bookFormAddAuthor,
      onCreate: _createAuthor,
    );
    if (picked == null) return;

    setState(() {
      _authorId = picked.id;
      _authorName = picked.name;
    });
  }

  Future<void> _pickGenre() async {
  final List<Genre> genres;

  try {
    genres = await ref.read(genresProvider.future);
  } catch (error, stackTrace) {
    debugPrint('Load genres failed: $error');
    debugPrintStack(stackTrace: stackTrace);

    if (mounted) {
      _snack(_errorMessage(error));
    }
    return;
  }

  if (!mounted) return;

  final picked = await showSelectSheet<Genre>(
    context: context,
    title: context.l10n.bookFormSelectGenre,
    items: genres,
    labelOf: (genre) => genre.name,
    isSelected: (genre) => genre.key == _genre?.key,
  );

  if (picked == null) return;

  setState(() => _genre = picked);
}

  Future<void> _save() async {
    if (_saving) return;

    final arMissing = _titleAr.text.trim().isEmpty;
    final enMissing = _titleEn.text.trim().isEmpty;

    setState(() {
      _submitted = true;
      if (arMissing) {
        _language = 'ar';
      } else if (enMissing) {
        _language = 'en';
      }
    });

    final totalCopies = int.parse(_total.text.trim());
    final formOk = _formKey.currentState?.validate() ?? false;
    if (!formOk || _authorId == null || _genre == null) return;

    final input = BookInput(
      authorId: _authorId,
           genre: _genre!.key,
      publishedYear: int.tryParse(_year.text.trim()),
      totalCopies: totalCopies,
      availableCopies: _isEdit
    ? (widget.initial?.availableCopies ?? totalCopies)
    : totalCopies,
      imagePath: _imagePath,
      translations: [
        BookTranslation(
          language: 'ar',
          title: _titleAr.text.trim(),
          description: _descAr.text.trim(),
        ),
        BookTranslation(
          language: 'en',
          title: _titleEn.text.trim(),
          description: _descEn.text.trim(),
        ),
      ],
    );

    setState(() => _saving = true);
    try {
      final repository = ref.read(booksRepositoryProvider);
      if (_isEdit) {
        await repository.updateBook(widget.bookId!, input);
      } else {
        await repository.createBook(input);
      }
      await ref.read(booksProvider.notifier).refresh();

      if (!mounted) return;
      Navigator.of(context).pop(BookFormResult.saved);
    } catch (error) {
      if (!mounted) return;
      _snack(_errorMessage(error));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        content: Text(dialogContext.l10n.bookFormDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.l10n.bookFormCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(dialogContext.l10n.bookFormDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _saving = true);
    try {
      await ref.read(booksRepositoryProvider).deleteBook(widget.bookId!);
      await ref.read(booksProvider.notifier).refresh();

      if (!mounted) return;
      Navigator.of(context).pop(BookFormResult.deleted);
    } catch (error) {
      if (!mounted) return;
      _snack(_errorMessage(error));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  InputDecoration _decoration(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );

  String? _requiredValidator(String? v) {
    if (v == null || v.trim().isEmpty) return context.l10n.bookFormRequired;
    return null;
  }

  String? _yearValidator(String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return null;
    final year = int.tryParse(text);
    if (year == null || year > DateTime.now().year) {
      return context.l10n.bookFormInvalidYear;
    }
    return null;
  }

  String? _totalValidator(String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return context.l10n.bookFormRequired;
    if (int.tryParse(text) == null) return context.l10n.bookFormInvalidNumber;
    return null;
  }

  String? _availableValidator(String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return context.l10n.bookFormRequired;
    final value = int.tryParse(text);
    if (value == null) return context.l10n.bookFormInvalidNumber;
    final total = int.tryParse(_total.text.trim());
    if (total != null && value > total) return context.l10n.bookFormAvailableMax;
    return null;
  }

  Widget? _statusIcon(TextEditingController title, ColorScheme scheme) {
    if (title.text.trim().isNotEmpty) {
      return Icon(Icons.check_circle, size: 16, color: scheme.secondary);
    }
    if (_submitted) {
      return Icon(Icons.error, size: 16, color: scheme.error);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final authors = ref.watch(authorsProvider).asData?.value;
    final authorLabel = _authorLabel(authors);

    final sectionStyle = theme.textTheme.labelLarge?.copyWith(
      color: scheme.primary,
      fontWeight: FontWeight.w600,
    );
    return Directionality(
      textDirection: _fieldDirection,
      child: Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? l10n.bookFormEditTitle : l10n.bookFormAddTitle),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            _CoverPicker(
              imagePath: _imagePath,
              imageUrl: _imageUrl,
              label: _localized('غلاف الكتاب', 'Book cover'),
              hint: _localized('اختر صورة الغلاف', 'Select book cover image'),
              onTap: _pickImage,
            ),
            const SizedBox(height: 20),

            Text(_localized('تفاصيل الكتاب', 'Book details'), style: sectionStyle),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<String>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: 'ar',
                    label: const Text('العربية'),
                    icon: _statusIcon(_titleAr, scheme),
                  ),
                  ButtonSegment(
                    value: 'en',
                    label: const Text('English'),
                    icon: _statusIcon(_titleEn, scheme),
                  ),
                ],
                selected: {_language},
                onSelectionChanged: (s) => _changeLanguage(s.first),
              ),
            ),
            const SizedBox(height: 12),

          
            Offstage(
              offstage: _language != 'ar',
              child: _TranslationFields(
                title: _titleAr,
                description: _descAr,
                direction: TextDirection.rtl,
                focusNode: _titleArFocus,
                keyboardLanguage: 'ar',
                titleLabel: _localized('عنوان الكتاب', 'Book title'),
                descriptionLabel: _localized('وصف الكتاب', 'Book description'),
                validator: _requiredValidator,
                onChanged: () => setState(() {}),
              ),
            ),
            Offstage(
              offstage: _language != 'en',
              child: _TranslationFields(
                  title: _titleEn,
                  description: _descEn,
                  direction: TextDirection.ltr,
                  focusNode: _titleEnFocus,
                  keyboardLanguage: 'en',
                  titleLabel: _localized('عنوان الكتاب', 'Book title'),
                  descriptionLabel: _localized('وصف الكتاب', 'Book description'),
                  validator: _requiredValidator,
                  onChanged: () => setState(() {}),
                ),
            ),

            const SizedBox(height: 8),
            Text(_localized('معلومات الكتاب', 'Book information'), style: sectionStyle),
            const SizedBox(height: 12),

            _PickerField(
              label: _localized('المؤلف', 'Author'),
              value: authorLabel,
              onTap: _pickAuthor,
              errorText: _submitted && _authorId == null
                  ? _localized('هذا الحقل مطلوب', 'This field is required')
                  : null,
            ),
            const SizedBox(height: 14),
            _PickerField(
              label: _localized('النوع', 'Genre'),
              value: _genre?.name,
              onTap: _pickGenre,
              errorText: _submitted && _genre == null
                  ? _localized('هذا الحقل مطلوب', 'This field is required')
                  : null,
            ),
            const SizedBox(height: 14),

            TextFormField(
              controller: _year,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
              hintText: _localized(
                'سنة النشر ',
                'Publication year',
              ),
            ),
            textDirection: _fieldDirection,
            textAlign: _fieldAlignment,
              validator: _yearValidator,
            ),
            const SizedBox(height: 14),

           TextFormField(
            controller: _total,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: _decoration(
              _localized('العدد الكلي للنسخ', 'Total copies'),
            ),
            textDirection: _fieldDirection,
            textAlign: _fieldAlignment,
            validator: _totalValidator,
          ),
          ],
        ),
      ),
            bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: _saving ? null : _save,
              style: FilledButton.styleFrom(
                backgroundColor: scheme.tertiary,
                foregroundColor: scheme.onTertiary,
                shape: const StadiumBorder(),
              ),
              child: _saving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      _isEdit
                          ? l10n.bookFormSaveChanges
                          : l10n.bookFormAddButton,
                    ),
            ),
          ),
        ),
      ),

    )
);
  }
}

class _TranslationFields extends StatelessWidget {
  const _TranslationFields({
    required this.title,
    required this.description,
    required this.direction,
    required this.titleLabel,
    required this.descriptionLabel,
    required this.validator,
    required this.onChanged,
    required this.focusNode,
    required this.keyboardLanguage,
  });

  final TextEditingController title;
  final TextEditingController description;
  final TextDirection direction;
  final String titleLabel;
  final String descriptionLabel;
  final String? Function(String?) validator;
  final VoidCallback onChanged;
  final FocusNode focusNode;
  final String keyboardLanguage;

  @override
  Widget build(BuildContext context) {
    InputDecoration decoration(String label) => InputDecoration(
      labelText: label,
      alignLabelWithHint: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );

    return Column(
      children: [
        TextFormField(
         controller: title,
         focusNode: focusNode,
         textDirection: direction,
         textAlign: direction == TextDirection.rtl
          ? TextAlign.right
          : TextAlign.left,
         keyboardType: TextInputType.text,
         decoration: decoration(titleLabel),
         validator: validator,
         onChanged: (_) => onChanged(),
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: description,
          textDirection: direction,
          minLines: 3,
          maxLines: 6,
          decoration: decoration(descriptionLabel),
        ),
      ],
    );
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.value,
    required this.onTap,
    this.errorText,
  });

  final String label;
  final String? value;
  final VoidCallback onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: InputDecorator(
        isEmpty: value == null,
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(value ?? ''),
      ),
    );
  }
}

class _CoverPicker extends StatelessWidget {
  const _CoverPicker({
    required this.imagePath,
    required this.imageUrl,
    required this.label,
    required this.hint,
    required this.onTap,
  });

  final String? imagePath;
  final String? imageUrl;
  final String label;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    Widget content;
    if (imagePath != null) {
      content = Image.file(File(imagePath!), fit: BoxFit.cover);
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      content = CachedNetworkImage(
        imageUrl: imageUrl!,
        fit: BoxFit.cover,
        errorWidget: (_, _, _) => Icon(
          Icons.add_photo_alternate_outlined,
          color: scheme.primary,
        ),
      );
    } else {
      content = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_photo_alternate_outlined, color: scheme.primary),
          const SizedBox(height: 4),
          Text(label, style: theme.textTheme.labelSmall),
        ],
      );
    }

    final hasImage = imagePath != null || (imageUrl?.isNotEmpty ?? false);

    return Row(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 84,
            height: 120,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(8),
              border: hasImage
                  ? null
                  : Border.all(color: scheme.primary.withValues(alpha: 0.6)),
            ),
            child: content,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            hint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}