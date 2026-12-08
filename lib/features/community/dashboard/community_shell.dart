import 'package:flutter/material.dart';
import 'package:hello_ensia/features/auth/login_screen.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'community_home.dart';
import 'community_items.dart';
import 'community_members.dart';
import 'mock_data.dart';

class CommunityShell extends StatefulWidget {
  const CommunityShell({super.key});

  @override
  State<CommunityShell> createState() => _CommunityShellState();
}

class _CommunityShellState extends State<CommunityShell> {
  int _index = 0;

  List<String> _titles(AppLocalizations l10n) => [
    l10n.home,
    l10n.items,
    l10n.members,
    l10n.settings,
  ];

  static const _icons = [
    Icons.dashboard_outlined,
    Icons.inventory_2_outlined,
    Icons.people_outline,
    Icons.settings_outlined,
  ];

  void _go(int i) {
    setState(() => _index = i);
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
      (route) => false,
    );
  }

  Widget _page() {
    switch (_index) {
      case 0:
        return HomePage(onNavigate: _go);
      case 1:
        return const ItemsPage();
      case 2:
        return const MembersPage();
      default:
        return const SettingsPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppData.instance,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final titles = _titles(l10n);
        if (AppData.instance.deleted) {
          return const _DeletedView();
        }

        final wide = MediaQuery.of(context).size.width >= 900;

        final body = Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: KeyedSubtree(key: ValueKey(_index), child: _page()),
          ),
        );

        // Desktop layout: sidebar navigation.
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
                        CommunityImage(
                          AppData.instance.communityPhoto,
                          size: 40,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          l10n.findyCommunity,
                          style: TextStyle(
                            fontSize: 16,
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
                const VerticalDivider(width: 1, color: FindyColors.border),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(child: body),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: TextButton.icon(
                            onPressed: _logout,
                            icon: const Icon(Icons.logout_rounded),
                            label: Text(l10n.logOut),
                            style: TextButton.styleFrom(
                              foregroundColor: FindyColors.accent,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        // Phone layout: bottom navigation.
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text(AppData.instance.name),
            actions: [
              IconButton(
                onPressed: _logout,
                tooltip: l10n.logOut,
                icon: const Icon(
                  Icons.logout_rounded,
                  color: FindyColors.accent,
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 12),
                child: CommunityImage(
                  AppData.instance.communityPhoto,
                  size: 36,
                ),
              ),
            ],
          ),
          body: body,
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            indicatorColor: FindyColors.primary,
            backgroundColor: FindyColors.card,
            surfaceTintColor: Colors.transparent,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            onDestinationSelected: _go,
            destinations: [
              for (var i = 0; i < titles.length; i++)
                NavigationDestination(icon: Icon(_icons[i]), label: titles[i]),
            ],
          ),
        );
      },
    );
  }
}

/// Shown after the community is deleted (mock only).
/// Lets you restore the mock data so you can keep testing.
class _DeletedView extends StatelessWidget {
  const _DeletedView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.delete_outline,
                size: 56,
                color: FindyColors.accent,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.communityDeleted,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.communityNoLongerExists,
                style: TextStyle(color: FindyColors.muted),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: AppData.instance.reset,
                child: Text(l10n.restoreMockCommunity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
