import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

/// Whether an item was lost by someone, or found by someone.
enum ItemStatus { lost, found }

/// Category of an item. Each category knows its own label and icon.
enum ItemCategory {
  wallets('Wallets', Icons.account_balance_wallet_outlined),
  phones('Phones', Icons.smartphone_rounded),
  keys('Keys', Icons.vpn_key_outlined),
  bags('Bags', Icons.shopping_bag_outlined),
  accessories('Accessories', Icons.category_outlined),
  tech('Tech', Icons.power_outlined);

  final String label;
  final IconData icon;

  const ItemCategory(this.label, this.icon);

  String localizedLabel(AppLocalizations l10n) => switch (this) {
    ItemCategory.wallets => l10n.wallets,
    ItemCategory.phones => l10n.phones,
    ItemCategory.keys => l10n.keys,
    ItemCategory.bags => l10n.bags,
    ItemCategory.accessories => l10n.accessories,
    ItemCategory.tech => l10n.tech,
  };
}

/// One lost or found item reported inside a community.
class ReportedItem {
  final String id;
  final String title;
  final ItemCategory category;
  final String location;
  final DateTime reportedAt;
  final ItemStatus status;
  final String? description;
  final String? contactName;
  final String? contactPhone;

  const ReportedItem({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.reportedAt,
    required this.status,
    this.description,
    this.contactName,
    this.contactPhone,
  });

  String subtitle(AppLocalizations l10n) =>
      '${category.localizedLabel(l10n)} · $location';

  String timeAgo(AppLocalizations l10n) {
    final diff = DateTime.now().difference(reportedAt);
    if (diff.inMinutes < 1) return l10n.now;
    if (diff.inHours < 1) return l10n.minutesAgoShort(diff.inMinutes);
    if (diff.inDays < 1) return l10n.hoursAgoShort(diff.inHours);
    return l10n.daysAgoShort(diff.inDays);
  }
}
