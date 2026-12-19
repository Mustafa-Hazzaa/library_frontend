import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/books_filters.dart';

class BooksFilter extends StatefulWidget {
  const BooksFilter({
    super.key,
    required this.animation,
    required this.initial,
    required this.onApply,
  });

  final Animation<double> animation;
  final BooksFilters initial;
  final ValueChanged<BooksFilters> onApply;

  static const _genres = [
    'Fiction',
    'Fantasy',
    'Science Fiction',
    'Mystery',
    'Thriller',
    'Romance',
    'Horror',
    'Biography',
    'History',
    'Science',
    "Technology",
    "Programming",
    "Self-help",
    "Psychology",
    "Philosophy",
    "Business",
    "Economics",
    "Education",
    "Travel",
    "Art",
    "poetry",
    "childerns books",
  ];

  @override
  State<BooksFilter> createState() => _BooksFilterState();
}

class _BooksFilterState extends State<BooksFilter> {
  late BooksFilters _draft = widget.initial;

  Widget _stagger(int index, Widget child) {
    final start = (0.15 + index * 0.05).clamp(0.0, 0.6);
    final a = widget.animation.drive(
      CurveTween(
        curve: Interval(start, start + 0.4, curve: Curves.easeOutCubic),
      ),
    );
    return FadeTransition(
      opacity: a,
      child: SlideTransition(
        position: a.drive(Tween(begin: const Offset(0, 0.3), end: Offset.zero)),
        child: child,
      ),
    );
  }

  void _toggleGenre(String genre, bool on) {
    final next = {..._draft.genres};
    on ? next.add(genre) : next.remove(genre);
    setState(() => _draft = _draft.copyWith(genres: next));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final labelStyle = theme.textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w700,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Genres (multi-select)
        Text('Genre', style: labelStyle),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 10,
          children: [
            for (final (i, genre) in BooksFilter._genres.indexed)
              _stagger(
                i,
                FilterChip(
                  label: Text(genre),
                  selected: _draft.genres.contains(genre),
                  showCheckmark: false,
                  backgroundColor: const Color(0xFFF1F3F4),
                  selectedColor: scheme.primary,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: _draft.genres.contains(genre)
                        ? scheme.onPrimary
                        : scheme.onSurface,
                  ),
                  side: BorderSide.none,
                  shape: const StadiumBorder(),
                  onSelected: (on) => _toggleGenre(genre, on),
                ),
              ),
          ],
        ),

        const Padding(
          padding: EdgeInsets.symmetric(vertical: 14),
          child: Divider(height: 1),
        ),

        // Favorites on/off
        Row(
          children: [
            Icon(Icons.favorite_rounded, size: 20, color: scheme.primary),
            const SizedBox(width: 10),
            Expanded(child: Text(context.l10n.favoritesOnly, style: labelStyle)),
            Switch(
              value: _draft.favoritesOnly,
              onChanged: (v) =>
                  setState(() => _draft = _draft.copyWith(favoritesOnly: v)),
            ),
          ],
        ),

        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Divider(height: 1),
        ),

        // Rating slider
        Row(
          children: [
            Icon(Icons.star_rounded, size: 22, color: scheme.primary),
            const SizedBox(width: 10),
            Expanded(child: Text(context.l10n.minimumRating, style: labelStyle)),
            Text(
              _draft.minRating == 0
                  ? context.l10n.any
                  : '${_draft.minRating.toStringAsFixed(1)}+',
              style: theme.textTheme.labelLarge?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        Slider(
          value: _draft.minRating,
          min: 0,
          max: 5,
          divisions: 10,
          onChanged: (v) =>
              setState(() => _draft = _draft.copyWith(minRating: v)),
        ),

        const SizedBox(height: 8),

        // Actions
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _draft.isActive
                    ? () => setState(() => _draft = const BooksFilters())
                    : null,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: const StadiumBorder(),
                ),
                child:  Text(context.l10n.reset),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: FilledButton(
                onPressed: () => widget.onApply(_draft),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: const StadiumBorder(),
                ),
                child: Text(context.l10n.apply),
              ),
            ),
          ],
        ),
      ],
    );
  }
}