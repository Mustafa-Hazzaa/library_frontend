import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../data/bill.dart';

class BillStamp extends StatelessWidget {
  const BillStamp({
    super.key,
    required this.status,
    this.width = 220,
    this.angle = -6, // degrees, same tilt as the original
  });

  final BillStatus status;
  final double width;
  final double angle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Transform.rotate(
      angle: angle * math.pi / 180,
      child: SizedBox(
        width: width,
        child: AspectRatio(
          aspectRatio: 360 / 140,
          child: FittedBox(
            child: SizedBox(
              width: 360,
              height: 140,
              child: Stack(
                children: [
                  // box + icon, drawn exactly as in the SVG
                  SvgPicture.asset(
                    'assets/stamps_l10n/stamp_${status.name}.svg',
                    width: 360,
                    height: 140,
                  ),
                  // translated word, placed where the SVG text used to be
                  Positioned(
                    left: 120,
                    top: 0,
                    width: 230,
                    height: 140,
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          status.label(l10n),
                          style: TextStyle(
                            color: status.stampColor,
                            fontSize: 31,
                            fontWeight: FontWeight.w800,
                            letterSpacing: isArabic ? 0 : 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension BillStatusPresentation on BillStatus {
  String label(AppLocalizations l10n) => switch (this) {
        BillStatus.pending => l10n.billStatusPending,
        BillStatus.cancelled => l10n.billStatusCancelled,
        BillStatus.approved => l10n.billStatusApproved,
        BillStatus.rejected => l10n.billStatusRejected,
        BillStatus.failed => l10n.billStatusFailed,
        BillStatus.completed => l10n.billStatusCompleted,
        BillStatus.active => l10n.billStatusActive,
      };

  Color get stampColor => switch (this) {
        BillStatus.pending => const Color(0xFFB7791F),
        BillStatus.cancelled => const Color(0xFF64748B),
        BillStatus.approved => const Color(0xFF1E6B45),
        BillStatus.rejected => const Color(0xFFB3261E),
        BillStatus.failed => const Color(0xFFB3261E),
        BillStatus.completed => const Color(0xFF1E6B45),
        BillStatus.active => const Color(0xFF0081A7),
      };
}
