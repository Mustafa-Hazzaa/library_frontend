import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/profile.dart';
import 'profile_info_row.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key, required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final birthDate = profile.birthDate;

    final divider = Divider(
      height: 1,
      color: scheme.outlineVariant.withValues(alpha: 0.6),
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          ProfileInfoRow(
            icon: Icons.phone_outlined,
            label: context.l10n.profilePhone,
            value: profile.phone,
          ),
          divider,
          ProfileInfoRow(
            icon: Icons.cake_outlined,
            label: context.l10n.profileBirthDate,
            value: birthDate == null
                ? null
                : DateFormat.yMMMd(locale).format(birthDate),
          ),
          divider,
          ProfileInfoRow(
            icon: Icons.location_on_outlined,
            label: context.l10n.address,
            value: profile.address,
          ),
        ],
      ),
    );
  }
}