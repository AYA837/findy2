import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'package:hello_ensia/core/services/auth_service.dart';

class FindyNavColors {
  static const background = Color(0xFF150508);
  static const surface = Color(0xFF2A0D12);
  static const divider = Color(0x33C21F3A);
  static const accent = Color(0xFFC21F3A);
  static const accentGlow = Color(0x8CC21F3A);
  static const active = Color(0xFFFF7A87);
  static const inactive = Color(0xFFE6D6D8);

  static Color backgroundFor(BuildContext context) =>
      AppColors.isLight(context) ? AppColors.lightSurface : background;
  static Color pageBackgroundFor(BuildContext context) =>
      AppColors.isLight(context) ? AppColors.lightBackground : background;
  static Color surfaceFor(BuildContext context) =>
      AppColors.isLight(context) ? AppColors.lightSecondarySurface : surface;
  static Color dividerFor(BuildContext context) =>
      AppColors.isLight(context) ? AppColors.lightBorder : divider;
  static Color accentFor(BuildContext context) =>
      AppColors.isLight(context) ? AppColors.lightPrimaryRed : accent;
  static Color activeFor(BuildContext context) =>
      AppColors.isLight(context) ? AppColors.lightPrimaryPlum : active;
  static Color inactiveFor(BuildContext context) =>
      AppColors.isLight(context) ? AppColors.lightTextSecondary : inactive;
}

/// Main navigation destinations (shown inside the bottom bar).
enum NavTab { home, profile, admin, community }

/// Tabs visible for a role. Admin and Community buttons are mutually exclusive.
List<NavTab> navTabsFor(UserRole role) => switch (role) {
  UserRole.user => const [NavTab.home, NavTab.profile],
  UserRole.admin => const [NavTab.home, NavTab.profile, NavTab.admin],
  UserRole.communityAdmin => const [
    NavTab.home,
    NavTab.profile,
    NavTab.community,
  ],
};

class _NavSpec {
  const _NavSpec(this.icon, this.activeIcon);
  final IconData icon;
  final IconData activeIcon;
}

const Map<NavTab, _NavSpec> _specs = {
  NavTab.home: _NavSpec(Icons.home_outlined, Icons.home_rounded),

  NavTab.profile: _NavSpec(Icons.person_outline_rounded, Icons.person_rounded),
  NavTab.admin: _NavSpec(
    Icons.admin_panel_settings_outlined,
    Icons.admin_panel_settings,
  ),
  NavTab.community: _NavSpec(Icons.groups_outlined, Icons.groups_rounded),
};

String _navLabel(AppLocalizations l10n, NavTab tab) => switch (tab) {
  NavTab.home => l10n.home,
  NavTab.profile => l10n.profile,
  NavTab.admin => l10n.admin,
  NavTab.community => l10n.community,
};

/// Reusable bottom navigation bar with a centered, elevated PLUS button.
///
/// Layout: [first two tabs] [PLUS] [remaining tabs]
///   user:      Home Search  (+)  Profile
///   admin:     Home Search  (+)  Profile Admin
///   community: Home Search  (+)  Profile Community
class FindyBottomNav extends StatelessWidget {
  const FindyBottomNav({
    super.key,
    required this.tabs,
    required this.current,
    required this.onTabSelected,
    required this.onCreate,
  });

  final List<NavTab> tabs;
  final NavTab current;
  final ValueChanged<NavTab> onTabSelected;
  final VoidCallback onCreate;

  static const double _barHeight = 64;
  static const double _fabSize = 58;
  static const double _overhang = 24; // how far the PLUS sticks out of the bar

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.of(context).padding.bottom; // safe area
    final background = FindyNavColors.backgroundFor(context);
    final left = tabs.take(1).toList();
    final right = tabs.skip(1).toList();

    Widget item(NavTab t) => Expanded(
      child: _NavItem(
        spec: _specs[t]!,
        label: _navLabel(l10n, t),
        selected: t == current,
        onTap: () => onTabSelected(t),
      ),
    );

    return Material(
      color: background,
      child: SizedBox(
        height: _overhang + _barHeight + bottomInset,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: _overhang),
              child: Container(
                padding: EdgeInsets.only(bottom: bottomInset),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: FindyNavColors.dividerFor(context)),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(child: Row(children: left.map(item).toList())),
                    const SizedBox(width: _fabSize + 12),
                    Expanded(child: Row(children: right.map(item).toList())),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Semantics(
                button: true,
                label: l10n.create,
                child: GestureDetector(
                  onTap: onCreate,
                  child: Container(
                    width: _fabSize,
                    height: _fabSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: FindyNavColors.accentFor(context),
                      border: Border.all(
                        color: background,
                        width: 4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: FindyNavColors.accentFor(context).withValues(
                            alpha: 0.55,
                          ),
                          blurRadius: 22,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.add_rounded,
                      color: Colors.white,
                      size: 30,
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

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.spec,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final _NavSpec spec;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? FindyNavColors.activeFor(context)
        : FindyNavColors.inactiveFor(context);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 32,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              selected ? spec.activeIcon : spec.icon,
              color: color,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
