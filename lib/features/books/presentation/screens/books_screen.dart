import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/books/presentation/screens/book_form_screen.dart';
import 'package:library_frontend/features/books/presentation/widgets/books_filter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../domain/entities/books_filters.dart';
import '../providers/books_notifier.dart';
import '../widgets/active_genre_filter.dart';
import '../widgets/books_content.dart';
import '../widgets/books_search_bar.dart';

class BooksScreen extends ConsumerStatefulWidget {
  const BooksScreen({super.key});

  @override
  ConsumerState<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends ConsumerState<BooksScreen>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey _barKey = GlobalKey();
  final OverlayPortalController _overlayController = OverlayPortalController();

  late final AnimationController _filterAnim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
    reverseDuration: const Duration(milliseconds: 220),
  );

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (ref.read(booksProvider).books.isEmpty) {
        ref.read(booksProvider.notifier).loadBooks();
      }
    });

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.extentAfter < 300) {
      ref.read(booksProvider.notifier).loadMore();
    }
  }

  void _toggleFilter() {
    final isOpen =
        _filterAnim.status == AnimationStatus.forward ||
        _filterAnim.status == AnimationStatus.completed;
    isOpen ? _closeFilter() : _openFilter();
  }

  void _openFilter() {
    FocusManager.instance.primaryFocus?.unfocus();
    _overlayController.show();
    _filterAnim.forward();
  }

  Future<void> _closeFilter() async {
    await _filterAnim.reverse();
    if (mounted && _filterAnim.isDismissed) _overlayController.hide();
  }

  Future<void> _openAddBook() async {
    final result = await Navigator.of(context, rootNavigator: true)
        .push<BookFormResult>(
          MaterialPageRoute(builder: (_) => const BookFormScreen()),
        );

    if (result == BookFormResult.saved && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.bookFormSaved)));
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    _filterAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(booksProvider);
    final notifier = ref.read(booksProvider.notifier);
    final filters = state.filters;
    final isAdmin = ref.watch(authProvider).isAdmin;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      floatingActionButton: isAdmin
          ? Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: FloatingActionButton(
                onPressed: _openAddBook,
                backgroundColor: scheme.tertiary,
                foregroundColor: scheme.onTertiary,
                child: const Icon(Icons.add_rounded),
              ),
            )
          : null,
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OverlayPortal(
              controller: _overlayController,
              overlayChildBuilder: (overlayContext) {
                final barBox =
                    _barKey.currentContext?.findRenderObject() as RenderBox?;
                final overlayBox =
                    Overlay.of(overlayContext).context.findRenderObject()
                        as RenderBox;
                if (barBox == null) return const SizedBox.shrink();

                final topLeft = barBox.localToGlobal(
                  Offset.zero,
                  ancestor: overlayBox,
                );
                return _FilterOverlay(
                  animation: _filterAnim,
                  barRect: topLeft & barBox.size,
                  filters: ref.read(booksProvider).filters,
                  onApply: (f) {
                    notifier.applyFilters(f);
                    _closeFilter();
                  },
                  onClose: _closeFilter,
                );
              },
              child: KeyedSubtree(
                key: _barKey,
                child: BooksSearchBar(
                  controller: _searchController,
                  onSearchChanged: notifier.searchBooks,
                  onFilterTap: _toggleFilter,
                ),
              ),
            ),

            const SizedBox(height: 8),
            ActiveFilters(filters: filters, onChanged: notifier.applyFilters),

            Expanded(
              child: RefreshIndicator(
                onRefresh: notifier.refresh,
                child: BooksContent(
                  state: state,
                  scrollController: _scrollController,
                  onRetry: notifier.loadBooks,
                  onRetryLoadMore: notifier.loadMore,
                  onBookTap: (book) =>
                      context.push('/book/${book.id}', extra: book),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterOverlay extends StatelessWidget {
  const _FilterOverlay({
    required this.animation,
    required this.barRect,
    required this.filters,
    required this.onApply,
    required this.onClose,
  });

  final Animation<double> animation;
  final Rect barRect;
  final BooksFilters filters;
  final ValueChanged<BooksFilters> onApply;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final eased = animation.drive(CurveTween(curve: Curves.easeOutCubic));

    return Stack(
      children: [
        // Invisible barrier: tap outside to close
        Positioned(
          left: 0,
          right: 0,
          top: barRect.bottom,
          bottom: 0,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onClose,
          ),
        ),

        // Panel, same side margins as the search bar
        Positioned(
          left: 16,
          right: 16,
          top: barRect.bottom + 8,
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) => Opacity(
              opacity: eased.value.clamp(0.0, 1.0),
              child: Material(
                color: Colors.white,
                elevation: 12,
                shadowColor: Colors.black38,
                borderRadius: BorderRadius.circular(24),
                clipBehavior: Clip.antiAlias,
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: eased.value.clamp(0.0, 1.0),
                  child: child,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
              child: BooksFilter(
                animation: animation,
                initial: filters,
                onApply: onApply,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
