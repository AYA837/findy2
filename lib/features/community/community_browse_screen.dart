// ============================================================================
// community_browse_page.dart
// ----------------------------------------------------------------------------
// Page shown after opening a community (e.g. "University Campus").
// It lists the community's LOST items and FOUND items (UI only).
//
// FILE STRUCTURE
//   1. Data models          -> reported_item.dart
//   2. CommunityBrowsePage  -> the screen itself (assembles the widgets)
//   3. Small reusable widgets, each with ONE responsibility:
//        - BrowseHeader (back button + title)
//        - ItemsSectionCard (+ _SectionHeader, _CountBadge)
//        - ItemListTile
//
// Colors come from app_colors.dart (AppColors).
//
// NOTE: Backend integration is not implemented here.
// ============================================================================

import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:hello_ensia/features/community/browse_found_items.dart';
import 'package:hello_ensia/features/community/browse_lost_items.dart';
import 'package:hello_ensia/features/community/item_details_page.dart';
import 'package:hello_ensia/features/community/reported_item.dart';

import 'package:hello_ensia/core/theme/app_colors.dart';

// ---- Temporary sample data (UI preview only) -------------------------------
// TODO(backend): remove these and load the real items of the community
// (e.g. from a repository / provider), separated by ItemStatus.
final List<ReportedItem> _sampleLostItems = [
  ReportedItem(
    id: 'lost-1',
    title: 'Black leather wallet',
    category: ItemCategory.wallets,
    location: 'Library',
    reportedAt: DateTime.now().subtract(const Duration(hours: 2)),
    status: ItemStatus.lost,
  ),
  ReportedItem(
    id: 'lost-2',
    title: 'Phone, blue case',
    category: ItemCategory.phones,
    location: 'Block B',
    reportedAt: DateTime.now().subtract(const Duration(days: 1)),
    status: ItemStatus.lost,
  ),
];

//dummy data of found items and lost items
final List<ReportedItem> _sampleFoundItems = [
  ReportedItem(
    id: 'found-1',
    title: 'Car keys, red tag',
    category: ItemCategory.keys,
    location: 'Cafeteria',
    reportedAt: DateTime.now().subtract(const Duration(hours: 5)),
    status: ItemStatus.found,
    description:
        'Two keys and a red leather tag. Handed to nobody yet, kept safe by the finder.',
    contactName: 'Finder name',
  ),
  ReportedItem(
    id: 'found-2',
    title: 'Laptop charger',
    category: ItemCategory.tech,
    location: 'Lecture hall A',
    reportedAt: DateTime.now().subtract(const Duration(days: 2)),
    status: ItemStatus.found,
  ),
];

// ============================================================================
// 2. COMMUNITY BROWSE PAGE
// ----------------------------------------------------------------------------
// The screen. It only ASSEMBLES smaller widgets; it contains no styling
// details itself, which keeps it short and easy to read.
// ============================================================================
class CommunityBrowsePage extends StatelessWidget {
  /// Name displayed in the header (comes from the community the user opened).
  final String communityName;

  /// Whether the community is currently "live" (shows the Live pill).
  final bool isLive;

  /// Items to display. When null, the temporary sample data is used.
  final List<ReportedItem>? lostItems;
  final List<ReportedItem>? foundItems;

  const CommunityBrowsePage({
    super.key,
    this.communityName = 'Ensia Campus',
    this.isLive = true,
    this.lostItems,
    this.foundItems,
  });

  // Padding shared by the whole page content.
  static const double _pagePadding = 20;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Fall back to sample data while the backend is not connected.
    final lost = lostItems ?? _sampleLostItems;
    final found = foundItems ?? _sampleFoundItems;

    return Scaffold(
      backgroundColor: AppColors.backgroundFor(context),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(_pagePadding),
          children: [
            // TODO(backend): receive the community id from the Home page and
            // use it to load this community's name, live status and items.
            // The header contains the back button that returns to whatever
            // page opened this one.
            BrowseHeader(communityName: communityName, isLive: isLive),
            const SizedBox(height: 20),

            // TODO(backend): filter both lists as the user types.
            const SizedBox(height: 20),

            // ---------------- Lost items ----------------
            ItemsSectionCard(
              title: l10n.lostItems,
              headerIcon: Icons.search_rounded,
              accentColor: AppColors.lostAccentFor(context),
              items: lost,
              onSeeAll: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LostItemsPage(
                      communityName: communityName,
                      items: lost,
                    ),
                  ),
                );
              },
              onItemTap: (item) => _openItemDetails(context, item),
            ),
            const SizedBox(height: 18),

            // ---------------- Found items ----------------
            ItemsSectionCard(
              title: l10n.foundItems,
              headerIcon: Icons.check_rounded,
              accentColor: AppColors.foundAccentFor(context),
              items: found,
              onSeeAll: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        FoundItemsPage(
                          communityName: communityName,
                          items: found,
                        ),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          final begin = Offset(
                            Directionality.of(context) == TextDirection.rtl
                                ? -1
                                : 1,
                            0,
                          );
                          const end = Offset.zero;
                          const curve = Curves.easeInOutCubicEmphasized;

                          final tween = Tween(
                            begin: begin,
                            end: end,
                          ).chain(CurveTween(curve: curve));

                          return SlideTransition(
                            position: animation.drive(tween),
                            child: child,
                          );
                        },
                    transitionDuration: const Duration(milliseconds: 500),
                  ),
                );
              },
              onItemTap: (item) => _openItemDetails(context, item),
            ),
          ],
        ),
      ),
    );
  }

  /// Shared handler for tapping any item (lost or found).
  void _openItemDetails(BuildContext context, ReportedItem item) {
    openReportedItemDetails(context, item);
  }
}

void openReportedItemDetails(BuildContext context, ReportedItem item) {
  final l10n = AppLocalizations.of(context);
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ItemDetailsPage(
        title: item.title,
        category: item.category.localizedLabel(l10n),
        categoryIcon: item.category.icon,
        location: item.location,
        reportedAt: item.reportedAt,
        isFound: item.status == ItemStatus.found,
        description: item.description,
        contactName: item.contactName,
        contactPhone: item.contactPhone,
      ),
    ),
  );
}

// ============================================================================
// 3. REUSABLE WIDGETS
// ============================================================================

// ----------------------------------------------------------------------------
// BrowseHeader: back button on the left, then "Browse in" + community name.
// The back button pops the current route, so it returns to whichever page
// navigated here. maybePop does nothing if there is no previous page.
// ----------------------------------------------------------------------------
class BrowseHeader extends StatelessWidget {
  final String communityName;
  final bool isLive;

  const BrowseHeader({
    super.key,
    required this.communityName,
    required this.isLive,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ---- Back button: returns to whatever page opened this one ----
        Material(
          color: AppColors.surfaceFor(context),
          shape: CircleBorder(
            side: BorderSide(color: AppColors.borderFor(context)),
          ),
          child: Tooltip(
            message: MaterialLocalizations.of(context).backButtonTooltip,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.maybePop(context),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: BackButtonIcon(),
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),

        // ---- Title block (takes all the remaining width) ----
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.browseIn,
                style: TextStyle(
                  color: AppColors.textSecondaryFor(context),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                communityName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textPrimaryFor(context),
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

//----------------------------------------------------------------------------

// ----------------------------------------------------------------------------
// ItemsSectionCard: a card with a colored left strip, a header
// (icon + title + count + "See all") and a list of items.
// Used twice: once for LOST items and once for FOUND items.
// ----------------------------------------------------------------------------
class ItemsSectionCard extends StatelessWidget {
  final String title; // "Lost items" / "Found items"
  final IconData headerIcon; // icon shown before the title
  final Color accentColor; // color of the left strip
  final List<ReportedItem> items;
  final VoidCallback onSeeAll; // action of the "See all" button
  final ValueChanged<ReportedItem> onItemTap; // action when a row is tapped

  const ItemsSectionCard({
    super.key,
    required this.title,
    required this.headerIcon,
    required this.accentColor,
    required this.items,
    required this.onSeeAll,
    required this.onItemTap,
  });

  // Width of the colored strip on the left edge of the card.
  static const double _accentWidth = 4;

  @override
  Widget build(BuildContext context) {
    // Material (instead of Container) so the tap ripple of the rows is visible
    // and the corners clip the left strip nicely.
    return Material(
      color: AppColors.surfaceFor(context),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColors.borderFor(context)),
      ),
      child: Stack(
        children: [
          // ---- Card content ----
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 16, 6),
            child: Column(
              children: [
                _SectionHeader(
                  title: title,
                  icon: headerIcon,
                  // TODO(backend): use the TOTAL count returned by the API
                  // (this list may only contain the latest few items).
                  count: items.length,
                  onSeeAll: onSeeAll,
                ),
                const SizedBox(height: 8),

                // Rows separated by thin dividers. The inner list literal
                // with "..." inserts the divider + tile pair for each item.
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.dividerFor(context),
                    ),
                  ItemListTile(
                    item: items[i],
                    onTap: () => onItemTap(items[i]),
                  ),
                ],
              ],
            ),
          ),

          // ---- Colored strip on the left edge (full card height) ----
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            width: _accentWidth,
            child: ColoredBox(color: accentColor),
          ),
        ],
      ),
    );
  }
}

// Header row of a section: icon + title + count badge ... "See all".
class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final int count;
  final VoidCallback onSeeAll;

  const _SectionHeader({
    required this.title,
    required this.icon,
    required this.count,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.accentTextFor(context)),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            color: AppColors.textPrimaryFor(context),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 10),
        _CountBadge(count: count),
        const Spacer(), // pushes "See all" to the far right
        TextButton(
          onPressed: onSeeAll,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.accentTextFor(context),
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            l10n.seeAll,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ),
      ],
    );
  }
}

// Small rounded badge showing the number of items.
class _CountBadge extends StatelessWidget {
  final int count;

  const _CountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.countBadgeFor(context),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        '$count',
        style: TextStyle(
          color: AppColors.countBadgeTextFor(context),
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------------
// ItemListTile: one row = icon tile | title + subtitle | time ago
// ----------------------------------------------------------------------------
class ItemListTile extends StatelessWidget {
  final ReportedItem item;
  final VoidCallback onTap;

  const ItemListTile({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            // ---- Square gradient tile with the category icon ----
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.itemTileStartFor(context), AppColors.itemTileEndFor(context)],
                ),
              ),
              // TODO(backend): if items have photos, show a thumbnail here
              // instead of the category icon.
              child: Icon(
                item.category.icon,
                color: AppColors.itemIconFor(context),
                size: 26,
              ),
            ),
            const SizedBox(width: 14),

            // ---- Title + subtitle (takes all the remaining width) ----
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textPrimaryFor(context),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.subtitle(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textSecondaryFor(context),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),

            // ---- Relative time ("2h", "1d") ----
            Text(
              item.timeAgo(l10n),
              style: TextStyle(
                color: AppColors.textSecondaryFor(context),
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
