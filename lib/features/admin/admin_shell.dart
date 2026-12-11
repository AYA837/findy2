import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/core/theme/findy_colors.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:hello_ensia/features/home/home_page.dart';

import 'admin_dashboard.dart';
import 'admin_management.dart';
import 'found_items.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _index = 1;

  List<String> _titles(AppLocalizations l10n) => [
    l10n.mainApp,
    l10n.dashboard,
    l10n.foundItemsTitle,
    l10n.categories,
    l10n.communities,
    l10n.members,
    l10n.profile,
  ];

  List<String> _shortTitles(AppLocalizations l10n) => [
    l10n.mainApp,
    l10n.dashboard,
    l10n.items,
    l10n.categories,
    l10n.groups,
    l10n.people,
  ];

  static const _icons = [
    Icons.home_outlined,
    Icons.dashboard_outlined,
    Icons.inventory_2_outlined,
    Icons.category_outlined,
    Icons.groups_outlined,
    Icons.people_outline,
    Icons.person_outline,
  ];

  // Keep the admin shell underneath the main app so its dashboard is one tap away.
  void _go(int i) {
    if (i == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HomePage(isAdmin: true)),
      );
    } else {
      setState(() => _index = i);
    }
  }

  Widget _page() {
    switch (_index) {
      case 1:
        return DashboardPage(onNavigate: _go);
      case 2:
        return const FoundItemsPage();
      case 3:
        return const CategoriesPage();
      case 4:
        return const CommunitiesPage();
      case 5:
        return const MembersPage();
      default:
        return const ProfilePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final titles = _titles(l10n);
    final shortTitles = _shortTitles(l10n);
    final wide = MediaQuery.of(context).size.width >= 900;
    final isLight = Theme.of(context).brightness == Brightness.light;

    final body = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: KeyedSubtree(key: ValueKey(_index), child: _page()),
      ),
    );

    if (wide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              extended: true,
              selectedIndex: _index,
              onDestinationSelected: _go,
              leading: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 12,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Avatar('Findy Admin', size: 40),
                    SizedBox(width: 10),
                    Text(
                      l10n.findyAdmin,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              destinations: [
                for (var i = 0; i < titles.length; i++)
                  NavigationRailDestination(
                    icon: Icon(_icons[i]),
                    label: Text(titles[i]),
                  ),
              ],
            ),
            VerticalDivider(
              width: 1,
              color: isLight ? AppColors.lightBorder : FindyColors.borderFor(context),
            ),
            Expanded(child: body),
          ],
        ),
      );
    }

    // Phone layout: bottom navigation (5 tabs), Profile via the avatar.
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.findyAdmin),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => setState(() => _index = 6),
              child: const Avatar('Findy Admin', size: 36),
            ),
          ),
        ],
      ),
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index < 6 ? _index : 0,
        indicatorColor: _index < 6
            ? (isLight ? AppColors.lightPrimaryPlum : FindyColors.primaryFor(context))
            : Colors.transparent,
        backgroundColor:
            isLight ? AppColors.lightSurface : FindyColors.cardFor(context),
        surfaceTintColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: _go,
        destinations: [
          for (var i = 0; i < shortTitles.length; i++)
            NavigationDestination(icon: Icon(_icons[i]), label: shortTitles[i]),
        ],
      ),
    );
  }
}
