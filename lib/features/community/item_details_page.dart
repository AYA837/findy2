import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:hello_ensia/core/theme/app_colors.dart';

class ItemDetailsPage extends StatelessWidget {
  const ItemDetailsPage({
    super.key,
    required this.title,
    required this.category,
    required this.categoryIcon,
    required this.location,
    required this.reportedAt,
    required this.isFound,
    this.description,
    this.contactName,
    this.contactPhone,
    this.showContactSection = true,
  });

  final String title;
  final String category;
  final IconData categoryIcon;
  final String location;
  final DateTime reportedAt;
  final bool isFound;
  final String? description;
  final String? contactName;
  final String? contactPhone;
  final bool showContactSection;

  String _statusLabel(AppLocalizations l10n) =>
      isFound ? l10n.found : l10n.lost;
  String _personName(AppLocalizations l10n) =>
      contactName?.trim().isNotEmpty == true
      ? contactName!.trim()
      : isFound
      ? l10n.finderName
      : l10n.reporterName;
  String _description(AppLocalizations l10n) =>
      description?.trim().isNotEmpty == true
      ? description!.trim()
      : l10n.noAdditionalDetails;

  String _postedLabel(AppLocalizations l10n) {
    final elapsed = DateTime.now().difference(reportedAt);
    if (elapsed.inDays >= 1) {
      return elapsed.inDays == 1
          ? l10n.postedYesterday
          : l10n.postedDaysAgo(elapsed.inDays);
    }
    if (elapsed.inHours >= 1) return l10n.postedHoursAgo(elapsed.inHours);
    if (elapsed.inMinutes >= 1) return l10n.postedMinutesAgo(elapsed.inMinutes);
    return l10n.postedJustNow;
  }

  String _contactInitials(AppLocalizations l10n) {
    final words = _personName(l10n).trim().split(RegExp(r'\s+'));
    return words.take(2).map((word) => word[0].toUpperCase()).join();
  }

  Future<void> _contact(BuildContext context, {required bool message}) async {
    final l10n = AppLocalizations.of(context);
    final phone = contactPhone?.trim();
    if (phone == null || phone.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noPhoneAvailable)));
      return;
    }

    final uri = Uri(scheme: message ? 'sms' : 'tel', path: phone);
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message ? l10n.couldNotOpenMessaging : l10n.couldNotStartCall,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final statusLabel = _statusLabel(l10n);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundFor(context),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Column(
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const BackButtonIcon(),
                      label: Text(l10n.statusItem(statusLabel)),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.textSecondaryFor(context),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        Container(
                          height: 165,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.itemTileStartFor(context),
                                AppColors.itemTileEndFor(context),
                              ],
                            ),
                          ),
                          child: Icon(
                            categoryIcon,
                            color: AppColors.accentFor(context),
                            size: 52,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          children: [
                            _DetailBadge(
                              label: category,
                              background: AppColors.badgeOnSurfaceFor(context),
                              foreground: AppColors.textSecondaryFor(context),
                            ),
                            _DetailBadge(
                              label: statusLabel,
                              background: AppColors.primaryFor(context),
                              foreground: colors.onPrimary,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          title,
                          style: TextStyle(
                            color: AppColors.textPrimaryFor(context),
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceFor(context),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.borderFor(context)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: AppColors.accentTextFor(context),
                                    size: 19,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      l10n.itemAtLocation(
                                        statusLabel,
                                        location,
                                      ),
                                      style: TextStyle(
                                        color: AppColors.textSecondaryFor(context),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _description(l10n),
                                style: TextStyle(
                                  color: AppColors.textSecondaryFor(context),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (showContactSection) ...[
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceFor(context),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: AppColors.borderFor(context),
                              ),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 21,
                                  backgroundColor: AppColors.primaryFor(context),
                                  child: Text(
                                    _contactInitials(l10n),
                                    style: TextStyle(
                                      color: colors.onPrimary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _personName(l10n),
                                        style: TextStyle(
                                          color: AppColors.textPrimaryFor(context),
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        _postedLabel(l10n),
                                        style: TextStyle(
                                          color: AppColors.textSecondaryFor(context),
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (showContactSection) ...[
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton(
                        onPressed: () => _contact(context, message: true),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryFor(context),
                          foregroundColor: colors.onPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          isFound
                              ? l10n.messageTheFinder
                              : l10n.messageTheReporter,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => _contact(context, message: false),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colors.primary,
                          side: BorderSide(color: AppColors.borderFor(context)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          isFound ? l10n.callTheFinder : l10n.callTheReporter,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailBadge extends StatelessWidget {
  const _DetailBadge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
