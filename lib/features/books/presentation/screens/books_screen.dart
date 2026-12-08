
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book.dart';
import '../widgets/book_grid.dart';
import '../widgets/book_search_bar.dart';
import '../widgets/books_filter_sheet.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  final List<Book> _allBooks = [
    const Book(
      id: 1,
      title: 'Clean Code',
      description: 'A handbook of agile software craftsmanship.',
      availableCopies: 3,
      totalCopies: 5,
      genre: 'Programming',
      author: 'Robert C. Martin',
    ),
    const Book(
      id: 2,
      title: 'The Hobbit',
      description: 'A fantasy adventure.',
      availableCopies: 0,
      totalCopies: 4,
      genre: 'Fantasy',
      author: 'J.R.R. Tolkien',
    ),
    const Book(
      id: 3,
      title: 'Atomic Habits',
      description: 'An easy way to build good habits.',
      availableCopies: 2,
      totalCopies: 3,
      genre: 'Self-help',
      author: 'James Clear',
    ),
    const Book(
      id: 4,
      title: 'The Great Gatsby',
      description: 'A classic American novel.',
      availableCopies: 1,
      totalCopies: 2,
      genre: 'Fiction',
      author: 'F. Scott Fitzgerald',
    ),
    const Book(
      id: 5,
      title: 'Flutter in Action',
      description: 'Learn Flutter application development.',
      availableCopies: 4,
      totalCopies: 4,
      genre: 'Programming',
      author: 'Eric Windmill',
    ),
    const Book(
      id: 6,
      title: '1984',
      description: 'A dystopian social science fiction novel.',
      availableCopies: 0,
      totalCopies: 3,
      genre: 'Fiction',
      author: 'George Orwell',
    ),
  ];

  String _searchQuery = '';
  String? _selectedGenre;
  bool? _availableOnly;

  // Temporary pagination simulation.
  int _visibleCount = 4;
  bool _isLoadingMore = false;
  bool _hasMore = true;

  List<Book> get _filteredBooks {
    return _allBooks.where((book) {
      final query = _searchQuery.toLowerCase();

      final matchesSearch = book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query);

      final matchesGenre =
          _selectedGenre == null || book.genre == _selectedGenre;

      final matchesAvailability = _availableOnly == null ||
          (_availableOnly! ? book.isAvailable : !book.isAvailable);

      return matchesSearch && matchesGenre && matchesAvailability;
    }).toList();
  }

  List<Book> get _visibleBooks {
    return _filteredBooks.take(_visibleCount).toList();
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients ||
        _isLoadingMore ||
        !_hasMore) {
      return;
    }

    if (_scrollController.position.extentAfter < 300) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    if (_isLoadingMore || !_hasMore) return;

    setState(() => _isLoadingMore = true);

    // Simulate a network request.
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    setState(() {
      _visibleCount += 4;
      _isLoadingMore = false;
      _hasMore = _visibleCount < _filteredBooks.length;
    });
  }

  void _resetPagination() {
    setState(() {
      _visibleCount = 4;
      _hasMore = true;
      _isLoadingMore = false;
    });

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  Future<void> _openFilters() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => BooksFilterSheet(
        genres: _allBooks.map((book) => book.genre).toSet().toList(),
        selectedGenre: _selectedGenre,
        availableOnly: _availableOnly,
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      _selectedGenre = result['genre'] as String?;
      _availableOnly = result['availableOnly'] as bool?;
    });

    _resetPagination();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final books = _visibleBooks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: BooksSearchBar(
              controller: _searchController,
              onChanged: (value) {
                _searchQuery = value;
                _resetPagination();
              },
              onFilterTap: _openFilters,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredBooks.length} books',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                if (_selectedGenre != null || _availableOnly != null)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _selectedGenre = null;
                        _availableOnly = null;
                      });
                      _resetPagination();
                    },
                    child: const Text('Clear filters'),
                  ),
              ],
            ),
          ),

          Expanded(
            child: BooksGrid(
              books: books,
              controller: _scrollController,
              isLoadingMore: _isLoadingMore,
              onRetry: _loadMore,
              onBookTap: (book) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Selected: ${book.title}'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
