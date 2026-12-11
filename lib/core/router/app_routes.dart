import 'package:flutter/widgets.dart';
import 'package:hello_ensia/features/admin/admin_app.dart';
import 'package:hello_ensia/features/auth/enterprise_login_screen.dart';
import 'package:hello_ensia/features/auth/enterprise_signup_screen.dart';
import 'package:hello_ensia/features/auth/login_screen.dart';
import 'package:hello_ensia/features/auth/signup_screen.dart';
import 'package:hello_ensia/features/community/community_browse_screen.dart';
import 'package:hello_ensia/features/community/create_community_screen.dart';
import 'package:hello_ensia/features/community/dashboard/community_shell.dart';
import 'package:hello_ensia/features/home/home_page.dart';
import 'package:hello_ensia/features/items/post_found_item_screen.dart';
import 'package:hello_ensia/features/items/post_lost_item_screen.dart';
import 'package:hello_ensia/features/profile/settings_screen.dart';

abstract final class AppRouteNames {
  static const login = '/login';
  static const signup = '/signup';
  static const enterpriseLogin = '/enterprise-login';
  static const enterpriseSignup = '/enterprise-signup';
  static const normalHome = '/normal-home';
  static const adminHome = '/admin-home';
  static const communityBrowse = '/community-browse';
  static const communityDashboard = '/community-dashboard';
  static const postLostItem = '/post-lost-item';
  static const postFoundItem = '/post-found-item';
  static const createCommunity = '/create-community';
  static const settings = '/settings';
}

abstract final class AppRoutes {
  static final Map<String, WidgetBuilder> routes = {
    AppRouteNames.login: (context) => const LoginScreen(),
    AppRouteNames.signup: (context) => const SignupScreen(),
    AppRouteNames.enterpriseLogin: (context) => const EnterpriseLoginScreen(),
    AppRouteNames.enterpriseSignup: (context) =>
        const EnterpriseSignupScreen(),
    AppRouteNames.normalHome: (context) => const HomePage(),
    AppRouteNames.adminHome: (context) => const FindyAdminApp(),
    AppRouteNames.communityBrowse: (context) => const CommunityBrowsePage(),
    AppRouteNames.communityDashboard: (context) => const CommunityShell(),
    AppRouteNames.postLostItem: (context) => const PostLostItemScreen(),
    AppRouteNames.postFoundItem: (context) => const PostFoundItemScreen(),
    AppRouteNames.createCommunity: (context) => const CreateCommunityScreen(),
    AppRouteNames.settings: (context) => const SettingsScreen(),
  };
}
