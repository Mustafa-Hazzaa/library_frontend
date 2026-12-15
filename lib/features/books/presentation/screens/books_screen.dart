import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:library_frontend/features/books/presentation/widgets/books_filter.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book.dart';
import '../../domain/entities/books_filters.dart';
import '../providers/books_notifier.dart';
import '../providers/genres_provider.dart';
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
  static const Book _demoBook = Book(
    id: 999,
    title: 'The Alchemist',
    author: 'Paulo Coelho',
    description: 'A shepherd boy travels in search of treasure and discovers the importance of following his dreacccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreaccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccreacccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccms.',
    genre: 'Fiction',
    available: true,
    publicationYear: 1988,
    averageRating: 4.8,
    coverImageUrl: "https://m.media-amazon.com/images/I/617lxveUjYL._AC_UF1000,1000_QL80_.jpg",
  );

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    Future.microtask(() {
      if (!mounted) return;
      ref.read(booksProvider.notifier).loadBooks();
    });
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

    return Scaffold(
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
              child: BooksContent(
                state: state.copyWith(
                  books: [_demoBook],
                  isLoading: false,
                  errorMessage: null,
                ),
                scrollController: _scrollController,
                onRetry: notifier.loadBooks,
                onRetryLoadMore: notifier.loadMore,
                onBookTap: (book) {
                  context.push('/book/${book.id}', extra: book);
                },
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
