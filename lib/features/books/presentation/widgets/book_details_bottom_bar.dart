import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/features/books/presentation/providers/book_details_provider.dart';
import 'package:library_frontend/features/books/presentation/providers/books_notifier.dart';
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
    final result = await Navigator.of(context, rootNavigator: true)
        .push<BookFormResult>(
      MaterialPageRoute(
        builder: (_) => BookFormScreen(bookId: widget.book.id),
      ),
    );

    if (result == null || !mounted) return;

    if (result == BookFormResult.deleted) {
      Navigator.of(context).pop(); 
      return;
    }

    ref.invalidate(bookDetailsProvider(widget.book.id));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.bookFormSaved)),
    );
  }
   Future<void> _handleDelete() async {
    if (_isDeleting) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = dialogContext.l10n;

        return AlertDialog(
          title: Text(l10n.bookDeleteTitle),
          content: Text(l10n.bookDeleteConfirmNamed(widget.book.title)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.bookFormCancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFC62828),
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.bookFormDelete),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isDeleting = true);

    try {
      await ref.read(booksRepositoryProvider).deleteBook(widget.book.id);

      
      await ref.read(booksProvider.notifier).refresh();

      if (!mounted) return;

      Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.bookDeleteFailed)),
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
              label: Text(context.l10n.bookFormEditTitle),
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
                  label: Text(context.l10n.bookDeleteTitle),
            ),
          ),
        ),
      ],
    );
  }
}