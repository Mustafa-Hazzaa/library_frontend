import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:library_frontend/features/admin_wallet/presentation/screens/wallet_topup_screen.dart';
import 'package:library_frontend/features/dashboard/domain/entities/borrowing_filter.dart';
import 'package:library_frontend/features/dashboard/presentation/widgets/borrowing_sheet.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/borrow_record.dart';
import '../../domain/entities/dashboard_range.dart';
import '../../domain/entities/dashboard_summary.dart';
import '../providers/dashboard_notifier.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key, this.embedded = false});

 
  final bool embedded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final recordsAsync = ref.watch(rangeBorrowingsProvider);

    final body = RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(rangeBorrowingsProvider);
        await ref.read(rangeBorrowingsProvider.future);
      },
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          const SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            sliver: SliverToBoxAdapter(
              child: Column(
                children: const [
                  _RangeCard(),
                  SizedBox(height: 12),
                  _TopUpTile(),
                ],
              ),
            ),
          ),
          ...recordsAsync.when(
            loading: () => const [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
            error: (_, _) => [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: FilledButton(
                    onPressed: () => ref.invalidate(rangeBorrowingsProvider),
                    child: Text(l10n.retry),
                  ),
                ),
              ),
            ],
          data: (records) => _dataSlivers(context, ref, records),
          ),
        ],
      ),
    );

    if (embedded) return body;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.dashboardTitle)),
      body: body,
    );
  }

   List<Widget> _dataSlivers(
    BuildContext context,
    WidgetRef ref,
    List<BorrowRecord> records,
  ) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final summary = DashboardSummary.fromRecords(records);
    final listAsync = ref.watch(listBorrowingsProvider);

    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        sliver: SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SummaryCards(summary: summary),
              const SizedBox(height: 20),
              Text(
                l10n.dashboardBorrowings,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              const _BorrowingFilterChips(),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
      ...listAsync.when<List<Widget>>(
        loading: () => const [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
        error: (_, _) => [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Center(
                child: FilledButton(
                  onPressed: () => ref.invalidate(listBorrowingsProvider),
                  child: Text(l10n.retry),
                ),
              ),
            ),
          ),
        ],
        data: (list) {
          if (list.isEmpty) {
            return [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(32, 32, 32, embedded ? 140 : 32),
                  child: Center(child: Text(l10n.dashboardNoRecords)),
                ),
              ),
            ];
          }

          return [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, embedded ? 110 : 24),
              sliver: SliverList.builder(
                itemCount: list.length,
                itemBuilder: (_, i) => _RecordTile(
                  record: list[i],
                  onTap: () => showBorrowingSheet(context, list[i]),
                ),
              ),
            ),
          ];
        },
      ),
    ];
  }
}

class _RangeCard extends ConsumerWidget {
  const _RangeCard();

  Future<void> _pickFrom(
    BuildContext context,
    WidgetRef ref,
    DashboardRange range,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: range.from,
      firstDate: DateTime(2020),
      lastDate: range.to ?? DateTime.now(),
    );
    if (picked == null) return;
    ref.read(dashboardRangeProvider.notifier).set(range.copyWith(from: picked));
  }

  Future<void> _pickTo(
    BuildContext context,
    WidgetRef ref,
    DashboardRange range,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: range.to ?? DateTime.now(),
      firstDate: range.from,
      lastDate: DateTime.now(),
    );
    if (picked == null) return;
    ref.read(dashboardRangeProvider.notifier).set(range.copyWith(to: picked));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final range = ref.watch(dashboardRangeProvider);
    final notifier = ref.read(dashboardRangeProvider.notifier);

    String format(DateTime d) => DateFormat.yMMMd(locale).format(d);

    final presets = <(String, DashboardRange)>[
      (l10n.dashboardLast7, DashboardRange.lastDays(7)),
      (l10n.dashboardLast30, DashboardRange.lastDays(30)),
      (l10n.dashboardThisMonth, DashboardRange.thisMonth()),
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _DateField(
                  label: l10n.dashboardFrom,
                  value: format(range.from),
                  onTap: () => _pickFrom(context, ref, range),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DateField(
                  label: l10n.dashboardTo,
                  value: range.to == null
                      ? l10n.dashboardNow
                      : format(range.to!),
                  onTap: range.untilNow
                      ? null
                      : () => _pickTo(context, ref, range),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: Text(l10n.dashboardUntilNow)),
              Switch(
                value: range.untilNow,
                onChanged: (on) {
                  final now = DateTime.now();
                  final today = DateTime(now.year, now.month, now.day);
                  notifier.set(
                    on ? range.copyWith(clearTo: true) : range.copyWith(to: today),
                  );
                },
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final (label, preset) in presets)
                ChoiceChip(
                  label: Text(label),
                  selected: range == preset,
                  showCheckmark: false,
                  selectedColor: scheme.secondaryContainer,
                  side: BorderSide(color: scheme.outlineVariant),
                  shape: const StadiumBorder(),
                  onSelected: (_) => notifier.set(preset),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Opacity(
      opacity: onTap == null ? 0.55 : 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 16,
                    color: scheme.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryCards extends StatelessWidget {
  const _SummaryCards({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;

     return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
        Expanded(
          flex: 3,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.tertiary,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dashboardProfit,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '\$${summary.profit.toStringAsFixed(2)}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: scheme.onTertiary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.dashboardEstimated,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onTertiary.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dashboardBorrowings,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${summary.borrowCount}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    )
   );
  }
}

class _RecordTile extends StatelessWidget {
  const _RecordTile({required this.record, required this.onTap});

  final BorrowRecord record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();

    final borrowedAt = record.borrowedAt;
    final parts = <String>[
      if (record.userName != null && record.userName!.isNotEmpty)
        record.userName!,
      if (borrowedAt != null) DateFormat.MMMd(locale).format(borrowedAt),
      '${record.days} ${l10n.days(record.days)}',
    ];

    final (statusLabel, statusColor) = switch (record.status) {
      'borrowed' => (l10n.itemBorrowed, scheme.primary),
      'returned' => (l10n.itemReturned, const Color(0xFF1E6B45)),
      'overdue' => (l10n.itemOverdue, scheme.error),
      'pending' => (l10n.itemPending, scheme.onSurfaceVariant),
      _ => (record.status, scheme.onSurfaceVariant),
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        record.bookTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        parts.join(' · '),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${record.subtotal.toStringAsFixed(2)}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: statusColor, width: 1.5),
                      ),
                      child: Text(
                        statusLabel,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopUpTile extends StatelessWidget {
  const _TopUpTile();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context, rootNavigator: true).push(
          MaterialPageRoute<void>(builder: (_) => const WalletTopUpScreen()),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: scheme.secondary,
                foregroundColor: scheme.onSecondary,
                child: const Icon(Icons.account_balance_wallet_outlined),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(context.l10n.walletTopUpEntry)),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
class _BorrowingFilterChips extends ConsumerWidget {
  const _BorrowingFilterChips();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final selected = ref.watch(borrowingFilterProvider);

    final options = <(BorrowingFilter, String)>[
      (BorrowingFilter.all, l10n.all),
      (BorrowingFilter.overdue, l10n.itemOverdue),
      (BorrowingFilter.closestDue, l10n.dashboardClosestDue),
    ];

    return Wrap(
      spacing: 8,
      children: [
        for (final (filter, label) in options)
          ChoiceChip(
            label: Text(label),
            selected: selected == filter,
            showCheckmark: false,
            selectedColor: scheme.secondaryContainer,
            side: BorderSide(color: scheme.outlineVariant),
            shape: const StadiumBorder(),
            onSelected: (_) =>
                ref.read(borrowingFilterProvider.notifier).set(filter),
          ),
      ],
    );
  }
}