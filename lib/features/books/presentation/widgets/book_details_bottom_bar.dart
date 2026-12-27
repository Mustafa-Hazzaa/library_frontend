import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/l10n.dart';

import '../../domain/entities/book.dart';
import '../../data/repositories/books_repository_provider.dart';

import '../../../cart/presentation/widgets/add_to_cart.dart';
import '../screens/book_form_screen.dart';

class BookDetailsBottomBar extends ConsumerStatefulWidget {
  const BookDetailsBottomBar({
    super.key,
    required this.book,
    required this.isAdmin,
  });

  final Book book;
  final bool isAdmin;

  @override
  ConsumerState<BookDetailsBottomBar> createState() =>
      _BookDetailsBottomBarState();
}

class _BookDetailsBottomBarState
    extends ConsumerState<BookDetailsBottomBar> {
  bool _isDeleting = false;

  Future<void> _handleEdit() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookFormScreen(
          bookId: widget.book.id,
        ),
      ),
    );

    if (result == null || !mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Updated: ${result['title']}')),
    );
  }

  Future<void> _handleDelete() async {
    if (_isDeleting) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Book'),
        content: Text(
          'Are you sure you want to delete "${widget.book.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC62828),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isDeleting = true);

    try {
      final repository = ref.read(booksRepositoryProvider);

      await repository.deleteBook(widget.book.id);

      if (!mounted) return;

      Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not delete the book.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isDeleting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        decoration: BoxDecoration(
          color: AppcColors.lightYellow,
          border: Border(
            top: BorderSide(
              color: Colors.black.withValues(alpha: 0.08),
            ),
          ),
        ),
        child: widget.isAdmin
            ? _buildAdminButtons()
            : _buildCartButton(),
      ),
    );
  }

  Widget _buildCartButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppcColors.cerulean,
          foregroundColor: Colors.white,
        ),
        onPressed: () => addToCart(context, ref, widget.book),
        child: Text(context.l10n.addToCart),
      ),
    );
  }

  Widget _buildAdminButtons() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 52,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppcColors.cerulean,
                foregroundColor: Colors.white,
              ),
              onPressed: _isDeleting ? null : _handleEdit,
              icon: const Icon(Icons.edit_outlined, size: 20),
              label: const Text('Edit Book'),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 52,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFC62828),
                foregroundColor: Colors.white,
              ),
              onPressed: _isDeleting ? null : _handleDelete,
              icon: _isDeleting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.delete_outline, size: 20),
              label: const Text('Delete Book'),
            ),
          ),
        ),
      ],
    );
  }
}