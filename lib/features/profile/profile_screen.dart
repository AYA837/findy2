// ============================================================================
// profile_page.dart
// Findy – "Your profile" screen (UI only, business-logic ready)
//
// Dependencies (pubspec.yaml):
//   google_fonts: ^6.2.1      -> Plus Jakarta Sans, same font as the other pages
//
// ARCHITECTURE IN ONE GLANCE
//   1. Design tokens   (_C, _S)      -> colors / spacing in ONE place
//   2. Models          (UserProfile, ProfileItem, ItemStatus)
//                      -> plain data classes; the future BL/API will fill them
//   3. ProfilePage     -> stateless, receives data + callbacks from outside
//                      -> NO logic inside: it only DISPLAYS and FORWARDS taps
//   4. Small private widgets -> one widget = one visual block (easy to reuse)
//
// Profile information is loaded by ProfileCubit. The existing posted/lost
// item examples remain local until those features are connected to a backend.
//
// NOTE: the bottom navigation bar and the center "+" button are NOT built
// here – they belong to the app shell (same as the Home / Browse pages).
// ============================================================================

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:hello_ensia/features/auth/login_screen.dart';
import 'package:hello_ensia/features/community/item_details_page.dart';
import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/features/profile/settings_screen.dart';
import 'package:hello_ensia/features/profile/profile_cubit.dart';
import 'package:hello_ensia/features/profile/profile_repository.dart';

// TODO: adjust this path/class name to match your real login page file.

class _C {
  static Color background(BuildContext context) =>
      AppColors.isLight(context)
      ? AppColors.lightBackground
      : const Color(0xFF14040A);
  static Color card(BuildContext context) => AppColors.isLight(context)
      ? AppColors.lightSurface
      : const Color(0xFF2A0A14);
  static Color cardBorder(BuildContext context) =>
      AppColors.isLight(context)
      ? AppColors.lightBorder
      : const Color(0xFF4A1524);
  static Color primary(BuildContext context) => AppColors.isLight(context)
      ? AppColors.lightPrimaryPlum
      : const Color(0xFFB91C3C);
  static Color accent(BuildContext context) => AppColors.isLight(context)
      ? AppColors.lightPrimaryRed
      : const Color(0xFFFF4D6D);
  static Color textPrimary(BuildContext context) =>
      AppColors.isLight(context)
      ? AppColors.lightTextPrimary
      : Colors.white;
  static Color textSecondary(BuildContext context) =>
      AppColors.isLight(context)
      ? AppColors.lightTextSecondary
      : const Color(0xFFB7A3A9);
  static Color foundBg(BuildContext context) =>
      AppColors.isLight(context) ? const Color(0xFFE1F0E7) : const Color(0xFF1F3A2A);
  static Color foundFg(BuildContext context) =>
      AppColors.isLight(context) ? const Color(0xFF2E6B4E) : const Color(0xFF7DE3A0);
  static Color lostBg(BuildContext context) =>
      AppColors.isLight(context) ? const Color(0xFFF4E0E2) : const Color(0xFF3F1020);
  static Color lostFg(BuildContext context) =>
      AppColors.isLight(context) ? const Color(0xFF8F2837) : const Color(0xFFFF6B81);
}

class _S {
  // Spacing scale – use these instead of "magic numbers" everywhere.
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double radius = 20; // big rounded cards
  static const double radiusSm = 14; // thumbnails / small buttons
}

// ----------------------------------------------------------------------------
// 2. MODELS
// Plain immutable classes. When the backend arrives, add fromJson()/toJson()
// here without touching any widget.
// ----------------------------------------------------------------------------

/// Status of an item. Drives the chip color, icon and label.
enum ItemStatus { found, lost } //will be later managed through backend

/// The currently logged-in user (top card of the page).
class UserProfile {
  final String fullName;
  final String email;
  final String? photoUrl; // null -> we show the initials avatar
  final Uint8List? photoBytes;
  final String? phone;
  final String? role;

  const UserProfile({
    required this.fullName,
    required this.email,
    this.photoUrl,
    this.photoBytes,
    this.phone,
    this.role,
  });

  /// "Amira Mansouri" -> "AM". Computed here so widgets stay dumb.
  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }
}

/// One row of "Your posted items" or "Your lost items".
class ProfileItem {
  final String id; // needed later to open the details page
  final String title; // "Black wallet"
  final String category; // "Wallets"
  final String place; // "Library"
  final String? imageUrl; // asset path or network url (optional)
  final ItemStatus status;

  const ProfileItem({
    required this.id,
    required this.title,
    required this.category,
    required this.place,
    required this.status,
    this.imageUrl,
  });
}

IconData _profileCategoryIcon(String category) {
  switch (category.toLowerCase()) {
    case 'wallet':
    case 'wallets':
      return Icons.account_balance_wallet_outlined;
    case 'phone':
    case 'phones':
      return Icons.smartphone_rounded;
    case 'key':
    case 'keys':
      return Icons.vpn_key_outlined;
    case 'bag':
    case 'bags':
      return Icons.shopping_bag_outlined;
    case 'tech':
      return Icons.power_outlined;
    case 'document':
    case 'documents':
      return Icons.description_outlined;
    default:
      return Icons.category_outlined;
  }
}

// ----------------------------------------------------------------------------
// 3. THE PAGE
// ----------------------------------------------------------------------------
class ProfilePage extends StatelessWidget {
  /// Retained for callers that used the earlier UI-only profile screen.
  /// Loaded Supabase data is authoritative for the profile card.
  final UserProfile user;
  final List<ProfileItem> postedItems;
  final List<ProfileItem> lostItems;
  final String? userId;
  final ProfileRepository? repository;
  final String? Function()? currentUserIdProvider;

  /// Events (the page only reports taps; the BL decides what happens).
  final VoidCallback? onSettingsTap;
  final VoidCallback? onEditProfileTap;
  final VoidCallback? onChangePhotoTap;
  final VoidCallback? onSeeAllPostedTap;
  final VoidCallback? onSeeAllLostTap;
  final VoidCallback? onLogoutTap;
  final ValueChanged<ProfileItem>? onItemTap;

  const ProfilePage({
    super.key,
    this.user = const UserProfile(fullName: '', email: ''),
    this.postedItems = _dummyPostedItems,
    this.lostItems = _dummyLostItems,
    this.userId,
    this.repository,
    this.currentUserIdProvider,
    this.onSettingsTap,
    this.onEditProfileTap,
    this.onChangePhotoTap,
    this.onSeeAllPostedTap,
    this.onSeeAllLostTap,
    this.onLogoutTap,
    this.onItemTap,
  });

  void _openItemDetails(BuildContext context, ProfileItem item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ItemDetailsPage(
          title: item.title,
          category: item.category,
          categoryIcon: _profileCategoryIcon(item.category),
          location: item.place,
          reportedAt: DateTime.now(),
          isFound: item.status == ItemStatus.found,
          showContactSection: false,
        ),
      ),
    );
  }

  void _openAllItems(
    BuildContext context, {
    required String title,
    required List<ProfileItem> items,
    required ValueChanged<ProfileItem> onItemTap,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ProfileItemsPage(title: title, items: items, onItemTap: onItemTap),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = ProfileCubit(
          repository ?? ProfileRepository(),
          currentUserIdProvider: currentUserIdProvider,
        );
        if (userId == null) {
          cubit.loadCurrentUserProfile();
        } else {
          cubit.loadProfile(userId!);
        }
        return cubit;
      },
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final profileUser = state is ProfileLoaded
              ? UserProfile(
                  fullName: state.profile.fullName,
                  email: state.profile.email?.trim().isNotEmpty == true
                      ? state.profile.email!
                      : 'Not provided',
                  photoUrl:
                      state.profile.profileImage?.trim().isNotEmpty == true
                      ? state.profile.profileImage
                      : null,
                  phone: state.profile.phone?.trim().isNotEmpty == true
                      ? state.profile.phone
                      : 'Not provided',
                  role: state.profile.role,
                )
              : user;
          final settings = AppSettingsScope.maybeOf(context);
          if (settings == null) {
            return _buildProfile(context, profileUser, state);
          }
          return ListenableBuilder(
            listenable: settings,
            builder: (context, _) => _buildProfile(
              context,
              UserProfile(
                fullName: settings.hasCustomFullName
                    ? settings.fullName
                    : profileUser.fullName,
                email: profileUser.email,
                photoUrl: profileUser.photoUrl,
                phone: profileUser.phone,
                role: profileUser.role,
                photoBytes: settings.profilePhoto ?? profileUser.photoBytes,
              ),
              state,
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfile(
    BuildContext context,
    UserProfile displayedUser,
    ProfileState profileState,
  ) {
    final l10n = AppLocalizations.of(context);
    final handleItemTap =
        onItemTap ?? (item) => _openItemDetails(context, item);

    return Scaffold(
      backgroundColor: _C.background(context),
      // SafeArea keeps content away from the status bar / notch.
      body: SafeArea(
        // CustomScrollView + slivers = one single scrollable that lazily
        // builds the long lists (more efficient than Column + ListView).
        child: CustomScrollView(
          slivers: [
            // ---- Title row: back button + "Your profile" + settings icon --
            SliverToBoxAdapter(
              child: _TopBar(
                onSettingsTap:
                    onSettingsTap ??
                    () => _openSettings(context, displayedUser.fullName),
              ),
            ),

            // ---- User card (avatar, name, email, change photo, edit) -----
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: _S.lg),
                child: profileState is ProfileLoaded
                    ? _UserCard(
                        user: displayedUser,
                        onEditTap:
                            onEditProfileTap ??
                            () =>
                                _openSettings(context, displayedUser.fullName),
                        onChangePhotoTap:
                            onChangePhotoTap ??
                            () =>
                                _openSettings(context, displayedUser.fullName),
                      )
                    : _ProfileStateCard(
                        state: profileState,
                        localName: displayedUser.fullName,
                        onRetry: () {
                          final cubit = context.read<ProfileCubit>();
                          if (userId == null) {
                            cubit.loadCurrentUserProfile();
                          } else {
                            cubit.loadProfile(userId!);
                          }
                        },
                      ),
              ),
            ),

            // ---- Counters: posted items / lost items ----------------------
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(_S.lg, _S.md, _S.lg, 0),
                child: Row(
                  children: [
                    // Expanded -> both cards share the width equally.
                    Expanded(
                      child: _StatCard(
                        icon: Icons.ios_share_rounded,
                        // TODO(BL): replace with a value from the backend if
                        // the list is paginated (list.length may be partial).
                        value: postedItems.length,
                        label: l10n.postedItems,
                      ),
                    ),
                    const SizedBox(width: _S.md),
                    Expanded(
                      child: _StatCard(
                        icon: Icons.search_rounded,
                        value: lostItems.length,
                        label: l10n.lostItems,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ---- Section 1: posted items ----------------------------------
            SliverToBoxAdapter(
              child: _SectionHeader(
                title: l10n.yourPostedItems,
                onSeeAllTap:
                    onSeeAllPostedTap ??
                    () => _openAllItems(
                      context,
                      title: l10n.yourPostedItems,
                      items: postedItems,
                      onItemTap: handleItemTap,
                    ),
              ),
            ),
            _ItemsSliver(items: postedItems, onItemTap: handleItemTap),

            // ---- Section 2: lost items ------------------------------------
            SliverToBoxAdapter(
              child: _SectionHeader(
                title: l10n.yourLostItems,
                onSeeAllTap:
                    onSeeAllLostTap ??
                    () => _openAllItems(
                      context,
                      title: l10n.yourLostItems,
                      items: lostItems,
                      onItemTap: handleItemTap,
                    ),
              ),
            ),
            _ItemsSliver(items: lostItems, onItemTap: handleItemTap),

            // ---- Logout button, centered at the bottom of the page --------
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: _S.xl),
                // Center -> puts the button in the middle of the page width.
                child: Center(
                  child: _LogoutButton(onTap: () => _logout(context)),
                ),
              ),
            ),

            // Bottom space so the last tile is never hidden behind the
            // floating "+" button / navbar of the app shell.
            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        ),
      ),
    );
  }

  /// Logout flow: 1) let the BL do its work (clear session / token),
  /// 2) open the login page on top of the current one.
  void _logout(BuildContext context) {
    // TODO(BL): sign the user out here (or inside onLogoutTap).
    onLogoutTap?.call();

    Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
  }

  void _openSettings(BuildContext context, String initialName) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(initialName: initialName),
      ),
    );
  }
}

class ProfileItemsPage extends StatelessWidget {
  const ProfileItemsPage({
    super.key,
    required this.title,
    required this.items,
    required this.onItemTap,
  });

  final String title;
  final List<ProfileItem> items;
  final ValueChanged<ProfileItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: _C.background(context),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                _S.lg,
                _S.lg,
                _S.lg,
                _S.md,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: l10n.backToProfile,
                    icon: const BackButtonIcon(),
                  ),
                  const SizedBox(width: _S.sm),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: _C.textPrimary(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: Text(
                        l10n.noItemsYet,
                        style: GoogleFonts.plusJakartaSans(
                          color: _C.textSecondary(context),
                          fontSize: 15,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        _S.lg,
                        0,
                        _S.lg,
                        _S.lg,
                      ),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: _S.md),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return _ItemTile(
                          item: item,
                          onTap: () => onItemTap(item),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------------
// 4. PRIVATE WIDGETS (one per visual block)
// ----------------------------------------------------------------------------

/// Back button (left) + "Your profile" title + settings button (right).
/// The back button pops the current route, so it returns to whichever page
/// navigated here. maybePop does nothing if there is no previous page.
class _TopBar extends StatelessWidget {
  final VoidCallback? onSettingsTap;
  const _TopBar({this.onSettingsTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(_S.lg, _S.lg, _S.sm, _S.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ---- Back button: returns to whatever page opened this one ----
          Material(
            color: _C.card(context),
            shape: CircleBorder(
              side: BorderSide(color: _C.cardBorder(context)),
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.maybePop(context),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: BackButtonIcon(),
              ),
            ),
          ),
          const SizedBox(width: _S.md),

          // ---- Title (takes the remaining width, pushes settings right) --
          Expanded(
            child: Text(
              l10n.yourProfile,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: _C.textPrimary(context),
              ),
            ),
          ),

          // ---- Settings button ----
          IconButton(
            onPressed: onSettingsTap,
            tooltip: l10n.settingsTooltip,
            icon: Icon(
              Icons.settings_outlined,
              color: _C.accent(context),
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}

/// Centered "Log out" pill. The tap is detected by a GestureDetector and
/// forwarded to the outside (the page itself contains no logout logic).
class _LogoutButton extends StatelessWidget {
  final VoidCallback? onTap;
  const _LogoutButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GestureDetector(
      onTap: onTap, // TODO(BL): sign the user out and go to the login page.
      behavior: HitTestBehavior.opaque, // the whole pill area is tappable
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: _S.xl, vertical: _S.md),
        decoration: BoxDecoration(
          color: _C.lostBg(context),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: _C.lostFg(context)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // pill hugs its content
          children: [
            Icon(
              Icons.logout_rounded,
              color: _C.lostFg(context),
              size: 20,
            ),
            const SizedBox(width: _S.sm),
            Text(
              l10n.logOut,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: _C.lostFg(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Big rounded card with avatar, name, email and actions.
class _UserCard extends StatelessWidget {
  final UserProfile user;
  final VoidCallback? onEditTap;
  final VoidCallback? onChangePhotoTap;

  const _UserCard({required this.user, this.onEditTap, this.onChangePhotoTap});

  @override
  Widget build(BuildContext context) {
    return _Surface(
      padding: const EdgeInsets.all(_S.lg),
      child: Row(
        children: [
          _Avatar(user: user, onCameraTap: onChangePhotoTap),
          const SizedBox(width: _S.lg),

          // Name / email / change photo take all the remaining width.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis, // avoids overflow errors
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: _C.textPrimary(context),
                  ),
                ),
                const SizedBox(height: _S.xs),
                Text(
                  user.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: _C.textSecondary(context),
                  ),
                ),
                if (user.phone != null) ...[
                  const SizedBox(height: _S.xs),
                  Text(
                    'Phone: ${user.phone!.isEmpty ? 'Not provided' : user.phone}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: _C.textSecondary(context),
                    ),
                  ),
                ],
                if (user.role != null) ...[
                  const SizedBox(height: _S.xs),
                  Text(
                    'Role: ${user.role}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: _C.textSecondary(context),
                    ),
                  ),
                ],
                const SizedBox(height: _S.md),
                // Outlined pill button "Change photo".
                OutlinedButton.icon(
                  onPressed: onChangePhotoTap,
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: Text(AppLocalizations.of(context).changePhoto),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _C.accent(context),
                    side: BorderSide(color: _C.accent(context)),
                    shape: const StadiumBorder(),
                    visualDensity: VisualDensity.compact,
                    textStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Thin vertical divider + square "edit" button on the right.
          const SizedBox(width: _S.sm),
          Container(
            width: 1,
            height: 70,
            color: _C.cardBorder(context),
          ),
          const SizedBox(width: _S.md),
          _SquareIconButton(icon: Icons.edit_outlined, onTap: onEditTap),
        ],
      ),
    );
  }
}

class _ProfileStateCard extends StatelessWidget {
  const _ProfileStateCard({
    required this.state,
    required this.localName,
    required this.onRetry,
  });

  final ProfileState state;
  final String localName;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final (message, showRetry) = switch (state) {
      ProfileLoading() => ('Loading profile...', false),
      ProfileUnauthenticated() => (
        'No signed-in user. Open this page after authentication or supply a user ID.',
        false,
      ),
      ProfileError(profileNotFound: true) => (
        'No profile was found for this user.',
        true,
      ),
      ProfileError() => (
        'Could not load your profile. Check your connection and try again.',
        true,
      ),
      _ => ('Profile has not been loaded.', true),
    };

    return _Surface(
      padding: const EdgeInsets.all(_S.lg),
      child: Row(
        children: [
          if (state is ProfileLoading)
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: _C.accent(context),
              ),
            )
          else
            Icon(Icons.info_outline, color: _C.accent(context)),
          const SizedBox(width: _S.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: _C.textSecondary(context),
                  ),
                ),
                if (state is ProfileUnauthenticated && localName.isNotEmpty)
                  Text(
                    localName,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _C.textPrimary(context),
                    ),
                  ),
              ],
            ),
          ),
          if (showRetry)
            IconButton(
              onPressed: onRetry,
              tooltip: 'Retry profile load',
              icon: Icon(
                Icons.refresh_rounded,
                color: _C.accent(context),
              ),
            ),
        ],
      ),
    );
  }
}

/// Circle avatar: photo if available, initials otherwise, + camera badge.
class _Avatar extends StatelessWidget {
  final UserProfile user;
  final VoidCallback? onCameraTap;
  const _Avatar({required this.user, this.onCameraTap});

  static const double _size = 84;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _size,
      height: _size,
      // Stack lets us overlap the camera badge on the avatar corner.
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: _size / 2,
            backgroundColor: _C.primary(context),
            // TODO(BL): swap for CachedNetworkImageProvider if you use
            // network photos (better caching).
            backgroundImage: user.photoBytes != null
                ? MemoryImage(user.photoBytes!)
                : user.photoUrl != null
                ? NetworkImage(user.photoUrl!)
                : null,
            child: user.photoBytes == null && user.photoUrl == null
                ? Text(
                    user.initials,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  )
                : null,
          ),
          // Camera badge, bottom-right.
          PositionedDirectional(
            end: -4,
            bottom: -4,
            child: GestureDetector(
              onTap: onCameraTap,
              child: Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: _C.card(context),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _C.accent(context),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  Icons.photo_camera_outlined,
                  size: 16,
                  color: _C.accent(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Counter card: icon + big number + label.
class _StatCard extends StatelessWidget {
  final IconData icon;
  final int value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return _Surface(
      padding: const EdgeInsets.symmetric(horizontal: _S.lg, vertical: _S.lg),
      child: Row(
        children: [
          Icon(icon, color: _C.accent(context), size: 34),
          const SizedBox(width: _S.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$value',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: _C.textPrimary(context),
                    height: 1.1,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: _C.textSecondary(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Section title + "See all >" link.
class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAllTap;
  const _SectionHeader({required this.title, this.onSeeAllTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(_S.lg, _S.xl, _S.lg, _S.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: _C.textPrimary(context),
            ),
          ),
          // InkWell gives the ripple effect on tap.
          InkWell(
            onTap: onSeeAllTap,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(_S.xs),
              child: Row(
                children: [
                  Text(
                    l10n.seeAll,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: _C.accent(context),
                    ),
                  ),
                  Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Icons.chevron_left_rounded
                        : Icons.chevron_right_rounded,
                    color: _C.accent(context),
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Lazy list of item tiles, used for BOTH sections (posted + lost).
/// SliverList.separated builds only the rows that are visible -> efficient.
class _ItemsSliver extends StatelessWidget {
  final List<ProfileItem> items;
  final ValueChanged<ProfileItem>? onItemTap;
  const _ItemsSliver({required this.items, this.onItemTap});

  @override
  Widget build(BuildContext context) {
    // TODO(BL): when loading, show a skeleton here; when empty, show an
    // "empty state" widget instead of nothing.
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: _S.lg),
      sliver: SliverList.separated(
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: _S.md),
        itemBuilder: (context, index) {
          final item = items[index];
          return _ItemTile(item: item, onTap: () => onItemTap?.call(item));
        },
      ),
    );
  }
}

/// One item row: thumbnail | title + "category · place" | status chip.
class _ItemTile extends StatelessWidget {
  final ProfileItem item;
  final VoidCallback? onTap;
  const _ItemTile({required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return _Surface(
      onTap: onTap,
      padding: const EdgeInsets.all(_S.sm + 2),
      child: Row(
        children: [
          _Thumbnail(imageUrl: item.imageUrl),
          const SizedBox(width: _S.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: _C.textPrimary(context),
                  ),
                ),
                const SizedBox(height: _S.xs),
                Text(
                  '${item.category} · ${item.place}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    color: _C.textSecondary(context),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: _S.sm),
          _StatusChip(status: item.status),
        ],
      ),
    );
  }
}

/// Square rounded thumbnail with a safe fallback icon.
class _Thumbnail extends StatelessWidget {
  final String? imageUrl;
  const _Thumbnail({this.imageUrl});

  static const double _size = 68;

  @override
  Widget build(BuildContext context) {
    // Shown when there is no image OR the image fails to load.
    final fallback = Icon(
      Icons.image_outlined,
      color: _C.accent(context),
      size: 28,
    );

    Widget content = fallback;
    if (imageUrl != null) {
      // Works with network urls and with local assets.
      final isNetwork = imageUrl!.startsWith('http');
      content = isNetwork
          ? Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              cacheWidth: 200, // decode small -> saves memory
              errorBuilder: (_, _, _) => fallback,
            )
          : Image.asset(
              imageUrl!,
              fit: BoxFit.cover,
              cacheWidth: 200,
              errorBuilder: (_, _, _) => fallback,
            );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(_S.radiusSm),
      child: Container(
        width: _size,
        height: _size,
        color: _C.primary(context).withValues(alpha: 0.55),
        alignment: Alignment.center,
        child: content,
      ),
    );
  }
}

/// "Found" (green + check) or "Lost" (red + alert) pill.
class _StatusChip extends StatelessWidget {
  final ItemStatus status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    // Map the enum to its visual style in ONE place.
    final isFound = status == ItemStatus.found;
    final bg = isFound
        ? _C.foundBg(context)
        : _C.lostBg(context);
    final fg = isFound
        ? _C.foundFg(context)
        : _C.lostFg(context);
    final icon = isFound ? Icons.check_rounded : Icons.error_rounded;
    final l10n = AppLocalizations.of(context);
    final label = isFound ? l10n.found : l10n.lost;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: _S.md, vertical: _S.sm),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // chip hugs its content
        children: [
          Icon(icon, color: fg, size: 20),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

/// Small square outlined icon button (the "edit" button in the user card).
class _SquareIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  const _SquareIconButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_S.radiusSm),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: _C.primary(context).withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(_S.radiusSm),
            border: Border.all(color: _C.cardBorder(context)),
          ),
          child: Icon(
            icon,
            color: _C.accent(context),
            size: 22,
          ),
        ),
      ),
    );
  }
}

/// Reusable card surface (background + border + radius + optional tap).
/// Every card on this page uses it, so the look is changed in ONE place.
class _Surface extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const _Surface({required this.child, required this.padding, this.onTap});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_S.radius);
    return Material(
      color: _C.card(context),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: _C.cardBorder(context)),
      ),
      // InkWell inside Material -> ripple stays clipped to the rounded shape.
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

// Sample posted/lost items remain local until their own features are connected.
const _dummyPostedItems = <ProfileItem>[
  ProfileItem(
    id: '1',
    title: 'Black wallet',
    category: 'Wallets',
    place: 'Library',
    status: ItemStatus.found,
    // imageUrl: 'assets/images/wallet.png',
  ),
  ProfileItem(
    id: '2',
    title: 'Silver keys',
    category: 'Keys',
    place: 'Cafeteria',
    status: ItemStatus.found,
    // imageUrl: 'assets/images/keys.png',
  ),
];

const _dummyLostItems = <ProfileItem>[
  ProfileItem(
    id: '3',
    title: 'Blue headphones',
    category: 'Tech',
    place: 'Block B',
    status: ItemStatus.lost,
    // imageUrl: 'assets/images/headphones.png',
  ),
  ProfileItem(
    id: '4',
    title: 'Student ID card',
    category: 'Documents',
    place: 'Main hall',
    status: ItemStatus.lost,
    // imageUrl: 'assets/images/student_id.png',
  ),
];
