import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/core/theme/findy_colors.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:hello_ensia/features/auth/login_screen.dart';
import 'package:hello_ensia/features/profile/settings_screen.dart';

import 'mock_data.dart';

// ---------------------------------------------------------------------------
// Shared colors, helpers and small reusable widgets (used by all screens)
// ---------------------------------------------------------------------------

String initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  return parts.take(2).map((p) => p[0]).join().toUpperCase();
}

IconData categoryIcon(String category) {
  switch (category) {
    case 'Technology':
      return Icons.smartphone;
    case 'Electronics':
      return Icons.headphones;
    case 'Clothes':
      return Icons.checkroom;
    case 'Books':
      return Icons.menu_book;
    case 'Wallets':
      return Icons.account_balance_wallet;
    case 'Keys':
      return Icons.vpn_key;
    case 'Accessories':
      return Icons.watch;
    case 'Documents':
      return Icons.description;
    case 'Bags':
      return Icons.backpack;
    case 'Jewelry':
      return Icons.diamond;
    default:
      return Icons.category;
  }
}

Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
}) async {
  final l10n = AppLocalizations.of(context);
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: FindyColors.cardFor(context),
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(confirmLabel ?? l10n.confirm),
        ),
      ],
    ),
  );

  return result ?? false;
}

class Avatar extends StatelessWidget {
  const Avatar(this.name, {super.key, this.size = 44});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: FindyColors.primaryFor(context),
        shape: BoxShape.circle,
      ),
      child: Text(
        initials(name),
        style: TextStyle(
          fontSize: size * 0.34,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}

class FindyCard extends StatelessWidget {
  const FindyCard({
    super.key,
    required this.child,
    this.onTap,
    this.highlight = false,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final VoidCallback? onTap;
  final bool highlight;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20);
    final isLight = AppColors.isLight(context);

    return Container(
      decoration: BoxDecoration(
        color: highlight ? null : FindyColors.cardFor(context),
        gradient: highlight
            ? LinearGradient(
                colors: [
                  if (isLight) ...[
                    AppColors.lightSecondarySurface,
                    AppColors.lightBackground,
                  ] else ...[
                    AppColors.liveGradientStart,
                    AppColors.liveGradientEnd,
                  ],
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        borderRadius: radius,
        border: Border.all(color: FindyColors.borderFor(context)),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip(this.label, this.color, {super.key});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(40),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(140)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
  });

  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: TextStyle(color: FindyColors.mutedFor(context)),
                  ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.actionLabel, this.onAction});

  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
          ),
          if (actionLabel != null)
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
        ],
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow(this.label, this.value, {super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: TextStyle(color: FindyColors.mutedFor(context)),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class ItemThumb extends StatelessWidget {
  const ItemThumb(this.category, {super.key, this.size = 48});

  final String category;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: FindyColors.primaryFor(context).withAlpha(70),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        categoryIcon(category),
        color: FindyColors.accentFor(context),
        size: size * 0.5,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Dashboard
// ---------------------------------------------------------------------------

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  String _greeting(AppLocalizations l10n) {
    final h = DateTime.now().hour;

    if (h < 12) return l10n.goodMorning;
    if (h < 18) return l10n.goodAfternoon;

    return l10n.goodEvening;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppData.instance,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final d = AppData.instance;

        final stats = <_Stat>[
          _Stat(
            Icons.people,
            '${d.members.length}',
            l10n.totalMembers,
            5,
            highlight: true,
          ),
          _Stat(
            Icons.apartment,
            '${d.acceptedCommunities}',
            l10n.totalCommunities,
            4,
          ),
          _Stat(
            Icons.search_off,
            '${d.lostItemsCount}',
            l10n.totalLostItems,
            2,
          ),
          _Stat(
            Icons.inventory_2,
            '${d.items.length}',
            l10n.totalFoundItems,
            2,
          ),
          _Stat(
            Icons.hourglass_top,
            '${d.pendingRequests.length}',
            l10n.pendingRequests,
            4,
          ),
        ];

        final recent = [...d.items]
          ..sort((a, b) => b.dateFound.compareTo(a.dateFound));

        return LayoutBuilder(
          builder: (context, c) {
            const pad = 20.0;
            const gap = 12.0;

            final avail = c.maxWidth - pad * 2;
            final cols = c.maxWidth >= 900 ? 5 : (c.maxWidth >= 600 ? 3 : 2);

            final cardW = (avail - gap * (cols - 1)) / cols;
            final wide = c.maxWidth >= 900;

            final recentSection = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle(
                  l10n.recentlyFoundItems,
                  actionLabel: l10n.viewAll,
                  onAction: () => onNavigate(2),
                ),
                FindyCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  child: Column(
                    children: [
                      for (final item in recent.take(4))
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              ItemThumb(item.category, size: 44),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      '${item.category} • ${MaterialLocalizations.of(context).formatMediumDate(item.dateFound)}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: FindyColors.mutedFor(context),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              item.claim == ClaimStatus.claimed
                                  ? StatusChip(
                                      l10n.statusClaimed,
                                      FindyColors.greenFor(context),
                                    )
                                  : StatusChip(
                                      l10n.statusUnclaimed,
                                      FindyColors.amberFor(context),
                                    ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            );

            final pending = d.pendingRequests;

            final pendingSection = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle(
                  l10n.pendingCommunityRequests,
                  actionLabel: l10n.review,
                  onAction: () => onNavigate(4),
                ),
                FindyCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  child: pending.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: Text(
                              l10n.noPendingRequests,
                              style: TextStyle(color: FindyColors.mutedFor(context)),
                            ),
                          ),
                        )
                      : Column(
                          children: [
                            for (final r in pending)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            r.name,
                                            style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          Text(
                                            l10n.createdByDate(
                                              r.creator,
                                              MaterialLocalizations.of(
                                                context,
                                              ).formatMediumDate(r.requestDate),
                                            ),
                                            style: TextStyle(
                                              color: FindyColors.mutedFor(context),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    StatusChip(l10n.pending, FindyColors.amberFor(context)),
                                  ],
                                ),
                              ),
                          ],
                        ),
                ),
              ],
            );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(pad),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Avatar('Findy Admin'),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _greeting(l10n),
                            style: TextStyle(color: FindyColors.mutedFor(context)),
                          ),
                          Text(
                            'Findy Admin',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final s in stats)
                        SizedBox(
                          width: cardW,
                          child: FindyCard(
                            highlight: s.highlight,
                            onTap: s.tab == null
                                ? null
                                : () => onNavigate(s.tab!),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(s.icon, color: FindyColors.accentFor(context)),
                                const SizedBox(height: 14),
                                Text(
                                  s.value,
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Text(
                                  s.label,
                                  style: TextStyle(
                                    color: FindyColors.mutedFor(context),
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  if (wide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: recentSection),
                        const SizedBox(width: 16),
                        Expanded(child: pendingSection),
                      ],
                    )
                  else ...[
                    recentSection,
                    const SizedBox(height: 20),
                    pendingSection,
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _Stat {
  const _Stat(
    this.icon,
    this.value,
    this.label,
    this.tab, {
    this.highlight = false,
  });

  final IconData icon;
  final String value;
  final String label;
  final int? tab;
  final bool highlight;
}

// ---------------------------------------------------------------------------
// Profile
// ---------------------------------------------------------------------------

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _openSettings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SettingsScreen(preferencesOnly: true),
      ),
    );
  }

  // Sign out and return to the login page.
  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        PageHeader(title: l10n.profile, subtitle: l10n.adminAccount),
        FindyCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Avatar('Findy Admin', size: 80),
              const SizedBox(height: 14),
              Text(
                'Findy Admin',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              Text(
                'admin@findy.app',
                style: TextStyle(color: FindyColors.mutedFor(context)),
              ),
              const SizedBox(height: 16),
              Divider(color: FindyColors.borderFor(context)),
              InfoRow(l10n.role, l10n.administrator),
              InfoRow(l10n.status, l10n.active),
              const SizedBox(height: 8),
              Text(
                l10n.placeholderAdminProfile,
                textAlign: TextAlign.center,
                style: TextStyle(color: FindyColors.mutedFor(context)),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () => _openSettings(context),
                icon: const Icon(Icons.settings_outlined),
                label: Text(l10n.settings),
              ),
              const SizedBox(height: 8),

              // Sign out button
              OutlinedButton.icon(
                onPressed: () => _logout(context),
                icon: const Icon(Icons.logout),
                label: Text(l10n.signOut),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
