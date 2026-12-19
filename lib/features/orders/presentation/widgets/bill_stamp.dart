import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:library_frontend/l10n/generated/app_localizations.dart'; // adjust to your package name

import '../../data/bill.dart';

// One colour per status. The SVG is a single-colour shape, and we paint it
// with this colour (colorFilter below), so the text and the frame always match.
// You can swap these for your AppcColors values.
const _stampColors = {
  BillStatus.pending: Color(0xFF8A5200),
  BillStatus.cancelled: Color(0xFF5B6270),
  BillStatus.approved: Color(0xFF00717A),
  BillStatus.rejected: Color(0xFFB3261E),
  BillStatus.failed: Color(0xFF7A1F4D),
  BillStatus.completed: Color(0xFF1E6B45),
  BillStatus.active: Color(0xFF0081A7),
};

class BillStamp extends StatelessWidget {
  const BillStamp({super.key, required this.status});

  final BillStatus status;

  // The stamp WORD comes from the ARB files, never from the SVG.
  String _label(AppLocalizations l10n) => switch (status) {
        BillStatus.pending => l10n.billStampPending,
        BillStatus.cancelled => l10n.billStampCancelled,
        BillStatus.approved => l10n.billStampApproved,
        BillStatus.rejected => l10n.billStampRejected,
        BillStatus.failed => l10n.billStampFailed,
        BillStatus.completed => l10n.billStampCompleted,
        BillStatus.active => l10n.billStampActive,
      };

  @override
  Widget build(BuildContext context) {
    final color = _stampColors[status]!;
    final label = _label(AppLocalizations.of(context)!);

    return Transform.rotate(
      angle: -0.12, // a stamp is never perfectly straight
      child: SizedBox(
        width: 180,
        height: 72, // same 2.5 : 1 shape as the SVG
        child: Stack(
          fit: StackFit.expand,
          children: [
            SvgPicture.asset(
              'assets/stamps/stamp_${status.name}.svg',
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 34),
              child: Center(
                // FittedBox shrinks long translations instead of overflowing.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: TextStyle(
                      color: color,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
