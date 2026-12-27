import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/book.dart';

class BookDetailsOverview extends StatefulWidget {
  const BookDetailsOverview({
    super.key,
    required this.book,
  });

  final Book book;

  @override
  State<BookDetailsOverview> createState() =>
      _BookDetailsOverviewState();
}

class _BookDetailsOverviewState
    extends State<BookDetailsOverview> {
  static const int _collapsedLines = 4;

  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.overview,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              final style = theme.textTheme.bodyMedium;

              final painter = TextPainter(
                text: TextSpan(
                  text: widget.book.description,
                  style: style,
                ),
                maxLines: _collapsedLines,
                textDirection: Directionality.of(context),
                textScaler: MediaQuery.textScalerOf(context),
              )..layout(maxWidth: constraints.maxWidth);

              final isLong = painter.didExceedMaxLines;
              painter.dispose();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.book.description,
                    style: style,
                    maxLines: _isExpanded ? null : _collapsedLines,
                    overflow: _isExpanded
                        ? TextOverflow.visible
                        : TextOverflow.ellipsis,
                  ),
                  if (isLong)
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 36),
                        tapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        setState(() => _isExpanded = !_isExpanded);
                      },
                      child: Text(
                        _isExpanded
                            ? context.l10n.readLess
                            : context.l10n.readMore,
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}