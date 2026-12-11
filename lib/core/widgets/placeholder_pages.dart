import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/core/widgets/findy_bottom_nav.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'package:hello_ensia/core/services/auth_service.dart';

// only valid if this file is also in lib/screens/

/// MVP placeholder pages. Replace any of these with your real screen later;
/// delete the matching class when you do.

/*class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => const _PagePlaceholder(
    title: 'Home',
    description: 'Your community feed: recently lost and found items near you.',
    icon: Icons.home_outlined,
  );
}*/

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _PagePlaceholder(
      title: l10n.search,
      description: l10n.searchPageDescription,
      icon: Icons.search_rounded,
    );
  }
}

/// Opened by the center PLUS button.
class CreatePage extends StatelessWidget {
  const CreatePage({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void soon() => ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.comingSoon)));
    return _PagePlaceholder(
      title: l10n.create,
      description: l10n.createPageDescription,
      icon: Icons.add_circle_outline_rounded,
      isTab: false,
      footer: Column(
        children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: FindyNavColors.accentFor(context),
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: soon,
            icon: const Icon(Icons.search_off_rounded),
            label: Text(l10n.reportLostItem),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: FindyNavColors.activeFor(context),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: soon,
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: Text(l10n.postFoundThing),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _PagePlaceholder(
      title: l10n.profile,
      description: l10n.profilePageDescription,
      icon: Icons.person_outline_rounded,
      footer: kDebugMode ? const _DevRoleSwitcher() : null,
    );
  }
}

/// Visible to admins only.
class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: AuthService.instance,
    builder: (context, _) {
      final l10n = AppLocalizations.of(context);
      if (!AuthService.instance.isAdmin) return const _AccessDenied();
      return _PagePlaceholder(
        title: l10n.adminDashboard,
        description: l10n.adminDashboardDescription,
        icon: Icons.admin_panel_settings_outlined,
      );
    },
  );
}

/// Visible to community admins only.
class CommunityAdminPage extends StatelessWidget {
  const CommunityAdminPage({super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: AuthService.instance,
    builder: (context, _) {
      final l10n = AppLocalizations.of(context);
      if (!AuthService.instance.isCommunityAdmin) {
        return const _AccessDenied();
      }
      return _PagePlaceholder(
        title: l10n.communityAdmin,
        description: l10n.communityAdminDescription,
        icon: Icons.groups_outlined,
      );
    },
  );
}

// ---------------------------------------------------------------------------

class _AccessDenied extends StatelessWidget {
  const _AccessDenied();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _PagePlaceholder(
      title: l10n.accessDenied,
      description: l10n.noPermission,
      icon: Icons.lock_outline_rounded,
    );
  }
}

class _DevRoleSwitcher extends StatelessWidget {
  const _DevRoleSwitcher();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isLight = AppColors.isLight(context);
    return ListenableBuilder(
      listenable: AuthService.instance,
      builder: (context, _) => Column(
        children: [
          Text(
            l10n.devMockRole,
            style: TextStyle(
              color: isLight
                  ? Theme.of(context).colorScheme.onSurfaceVariant
                  : Colors.white54,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<UserRole>(
            showSelectedIcon: false,
            style: SegmentedButton.styleFrom(
              foregroundColor: isLight
                  ? Theme.of(context).colorScheme.onSurfaceVariant
                  : Colors.white70,
              selectedForegroundColor: isLight
                  ? Theme.of(context).colorScheme.onPrimary
                  : Colors.white,
              selectedBackgroundColor: FindyNavColors.accentFor(context),
            ),
            segments: [
              for (final r in UserRole.values)
                ButtonSegment(value: r, label: Text(r.label(l10n))),
            ],
            selected: {AuthService.instance.role},
            onSelectionChanged: (s) => AuthService.instance.setRole(s.first),
          ),
        ],
      ),
    );
  }
}

class _PagePlaceholder extends StatelessWidget {
  const _PagePlaceholder({
    required this.title,
    required this.description,
    required this.icon,
    this.isTab = true,
    this.footer,
  });

  final String title;
  final String description;
  final IconData icon;
  final bool isTab; // tabs have no back arrow; pushed pages do
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final isLight = AppColors.isLight(context);
    return Scaffold(
      backgroundColor: FindyNavColors.pageBackgroundFor(context),
      appBar: AppBar(
        automaticallyImplyLeading: !isTab,
        backgroundColor: FindyNavColors.pageBackgroundFor(context),
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: FindyNavColors.surfaceFor(context),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: FindyNavColors.dividerFor(context),
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: 38,
                    color: FindyNavColors.activeFor(context),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isLight
                        ? Theme.of(context).colorScheme.onSurfaceVariant
                        : Colors.white60,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                if (footer != null) ...[const SizedBox(height: 28), footer!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
