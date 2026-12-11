import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/core/theme/findy_colors.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'admin_shell.dart';

class MainAppPage extends StatelessWidget {
  const MainAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isLight = Theme.of(context).brightness == Brightness.light;
    return Scaffold(
      backgroundColor:
          isLight ? AppColors.lightBackground : FindyColors.bgFor(context),
      appBar: AppBar(
        backgroundColor:
            isLight ? AppColors.lightBackground : FindyColors.bgFor(context),
        title: Text(l10n.findy, style: TextStyle(fontWeight: FontWeight.w800)),
        leading: IconButton(
          icon: const BackButtonIcon(),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_rounded, size: 80, color: FindyColors.accentFor(context)),
                const SizedBox(height: 16),
                Text(
                  l10n.welcomeToFindy,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.findyTagline,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isLight
                        ? AppColors.lightTextSecondary
                        : FindyColors.mutedFor(context),
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 40),
                _RoleCard(
                  icon: Icons.admin_panel_settings_outlined,
                  title: l10n.adminDashboard,
                  subtitle: l10n.manageFindyPlatform,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AdminShell(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return Card(
      color: isLight ? AppColors.lightSurface : FindyColors.cardFor(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isLight ? AppColors.lightBorder : FindyColors.borderFor(context),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(icon, color: FindyColors.accentFor(context), size: 36),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(subtitle, style: TextStyle(color: FindyColors.mutedFor(context))),
                  ],
                ),
              ),
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.arrow_back_ios
                    : Icons.arrow_forward_ios,
                size: 17,
                color: FindyColors.accentFor(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
