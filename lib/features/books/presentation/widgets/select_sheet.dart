import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';

Future<T?> showSelectSheet<T>({
  required BuildContext context,
  required String title,
  required List<T> items,
  required String Function(T item) labelOf,
  required bool Function(T item) isSelected,
  Future<T?> Function(String query)? onCreate,
  String Function(String query)? createLabel,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _SelectSheet<T>(
      title: title,
      items: items,
      labelOf: labelOf,
      isSelected: isSelected,
      onCreate: onCreate,
      createLabel: createLabel,
    ),
  );
}

class _SelectSheet<T> extends StatefulWidget {
  const _SelectSheet({
    required this.title,
    required this.items,
    required this.labelOf,
    required this.isSelected,
    this.onCreate,
    this.createLabel,
  });

  final String title;
  final List<T> items;
  final String Function(T item) labelOf;
  final bool Function(T item) isSelected;
  final Future<T?> Function(String query)? onCreate;
  final String Function(String query)? createLabel;

  @override
  State<_SelectSheet<T>> createState() => _SelectSheetState<T>();
}

class _SelectSheetState<T> extends State<_SelectSheet<T>> {
  final _search = TextEditingController();
  String _query = '';
  bool _busy = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final onCreate = widget.onCreate;
    if (onCreate == null || _busy) return;

    setState(() => _busy = true);
    final created = await onCreate(_query.trim());
    if (!mounted) return;

    if (created != null) {
      Navigator.of(context).pop(created);
    } else {
      setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final q = _query.trim().toLowerCase();

    final filtered = q.isEmpty
        ? widget.items
        : widget.items
              .where((i) => widget.labelOf(i).toLowerCase().contains(q))
              .toList();

    final exactMatch = widget.items.any(
      (i) => widget.labelOf(i).trim().toLowerCase() == q,
    );
    final canCreate = widget.onCreate != null && q.isNotEmpty && !exactMatch;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text(
                widget.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                controller: _search,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: context.l10n.bookFormSearch,
                  prefixIcon: const Icon(Icons.search_rounded),
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  if (canCreate)
                    ListTile(
                      leading: _busy
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Icon(
                              Icons.add_circle_outline_rounded,
                              color: scheme.tertiary,
                            ),
                      title: Text(
                        widget.createLabel?.call(_query.trim()) ??
                            _query.trim(),
                        style: TextStyle(
                          color: scheme.tertiary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: _busy ? null : _create,
                    ),
                  for (final item in filtered)
                    ListTile(
                      title: Text(widget.labelOf(item)),
                      trailing: widget.isSelected(item)
                          ? Icon(Icons.check_rounded, color: scheme.tertiary)
                          : null,
                      onTap: () => Navigator.of(context).pop(item),
                    ),
                  if (filtered.isEmpty && !canCreate)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(child: Text(context.l10n.bookFormNoResults)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}