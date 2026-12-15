import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:library_frontend/l10n/app_localizations.dart'; // adjust to your package name

import '../../data/bill.dart';
import 'bill_stamp.dart';

const _ink = Color(0xFF1F2430);
const _muted = Color(0xFF4A4F5C);

// One place that decides how money looks (currency follows the app locale).
String formatMoney(BuildContext context, double value) {
  final locale = Localizations.localeOf(context).toString();
  return NumberFormat.simpleCurrency(locale: locale).format(value);
}

// One page of the pad: header, books, footer.
class BillSheetView extends StatelessWidget {
  const BillSheetView({super.key, required this.sheet});

  final BillSheet sheet;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final bill = sheet.bill;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ---- title row ----
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.billBookTitle,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _ink)),
              if (sheet.pageCount > 1)
                Text(l10n.billPageOf(sheet.pageNumber, sheet.pageCount),
                    style: const TextStyle(fontSize: 12, color: _muted)),
            ],
          ),
          const Divider(color: _ink, thickness: 2, height: 16),
          const SizedBox(height: 4),

          // ---- header fields (compact) ----
          if (sheet.isFirst) ...[
            _FieldRow(
              _Field(l10n.billUsername, bill.username),
              _Field(l10n.billPhone, bill.phone),
            ),
            _FieldRow(
              _Field(l10n.billOrderId, bill.id),
              _Field(l10n.billOrderDate, DateFormat.yMMMd(locale).format(bill.orderDate)),
            ),
            _FieldRow(
              _Field(l10n.billAddress, bill.address),
              _Field(l10n.billPricePerDay, l10n.billPerBook(formatMoney(context, bill.pricePerDay))),
              flexes: const [3, 2],
            ),
          ] else
            // Next pages only repeat what identifies the bill.
            _FieldRow(
              _Field(l10n.billUsername, bill.username),
              _Field(l10n.billOrderId, bill.id),
            ),
          const Divider(color: _ink, thickness: 1, height: 12),

          // ---- carried over from the previous page ----
          if (!sheet.isFirst)
            Container(
              color: const Color(0xFFEFE9DA),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(l10n.billBroughtForward(sheet.itemsBefore),
                        style: const TextStyle(fontWeight: FontWeight.w600, color: _ink)),
                  ),
                  Text(formatMoney(context, sheet.broughtForward),
                      style: const TextStyle(fontWeight: FontWeight.w700, color: _ink)),
                ],
              ),
            ),

          // ---- books ----
          for (final item in sheet.items)
            _ItemRow(item: item, rate: bill.pricePerDay, locale: locale),

          // ---- footer ----
          const SizedBox(height: 18),
          if (sheet.isLast)
            Row(
              children: [
                BillStamp(status: bill.status),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(l10n.billTotal.toUpperCase(),
                        style: const TextStyle(fontSize: 11, letterSpacing: 1.2, color: _muted)),
                    Text(formatMoney(context, bill.total),
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: _ink)),
                    Text(l10n.billBooksCount(bill.items.length),
                        style: const TextStyle(fontSize: 12, color: _muted)),
                  ],
                ),
              ],
            )
          else
            // No stamp and no total yet: they only appear on the last page.
            Row(
              children: [
                Expanded(
                  child: Text(l10n.billContinued,
                      style: const TextStyle(fontWeight: FontWeight.w600, color: _muted)),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(l10n.billSubtotal.toUpperCase(),
                        style: const TextStyle(fontSize: 11, letterSpacing: 1.2, color: _muted)),
                    Text(formatMoney(context, sheet.subtotal),
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: _ink)),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field(this.label, this.value);
  final String label, value;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(),
              style: const TextStyle(fontSize: 10, letterSpacing: 1.1, color: _muted)),
          Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _ink)),
        ],
      );
}

class _FieldRow extends StatelessWidget {
  const _FieldRow(this.a, this.b, {this.flexes = const [1, 1]});
  final Widget a, b;
  final List<int> flexes;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: flexes[0], child: a),
            const SizedBox(width: 12),
            Expanded(flex: flexes[1], child: b),
          ],
        ),
      );
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({required this.item, required this.rate, required this.locale});
  final BillItem item;
  final double rate;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final due = DateFormat.yMMMd(locale).format(item.dueDate);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFF8A8F9C))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(item.title,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: _ink)),
              ),
              Text(formatMoney(context, item.price),
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _ink)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${l10n.billDue(due)} · ${l10n.billDaysTimesRate(item.days, formatMoney(context, rate))}',
                  style: const TextStyle(fontSize: 12, color: _muted),
                ),
              ),
              _ItemStatusPill(item.status),
            ],
          ),
        ],
      ),
    );
  }
}

class _ItemStatusPill extends StatelessWidget {
  const _ItemStatusPill(this.status);
  final ItemStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (label, color) = switch (status) {
      ItemStatus.borrowed => (l10n.billItemBorrowed, const Color(0xFF0081A7)),
      ItemStatus.returned => (l10n.billItemReturned, const Color(0xFF1E6B45)),
      ItemStatus.overdue => (l10n.billItemOverdue, const Color(0xFFB3261E)),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(border: Border.all(color: color, width: 1.5)),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color)),
    );
  }
}
