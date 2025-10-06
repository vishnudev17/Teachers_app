import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/core/firebase_notification.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/profile_page/profile_controller.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class AppBottomNavigation extends StatefulWidget {
  Widget child;
  AppBottomNavigation(this.child);

  @override
  State<AppBottomNavigation> createState() => _AppBottomNavigationState();
}

class _AppBottomNavigationState extends State<AppBottomNavigation> {
  @override
  void initState() {
    FirebaseNotificationImpl(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ProfileController>(
            create: (_) => ProfileController()),
      ],
      child: Scaffold(
        body: widget.child,
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
                activeIcon:
                    SvgPicture.asset(Utils.getAssetSvg('ic_home_active')),
                icon: SvgPicture.asset(Utils.getAssetSvg('ic_home')),
                label: ''),
            BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(
                    Utils.getAssetSvg('ic_notification_active')),
                icon: SvgPicture.asset(Utils.getAssetSvg('ic_notification')),
                label: ''),
            BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(
                    Utils.getAssetSvg('ic_remuneration_active')),
                icon: SvgPicture.asset(Utils.getAssetSvg('ic_remuneration')),
                label: ''),
            BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(Utils.getAssetSvg(
                  'ic_profile_active',
                )),
                icon: SvgPicture.asset(Utils.getAssetSvg(
                  'ic_profile',
                )),
                label: ''),
          ],
          currentIndex: _calculateSelectedIndex(context),
          onTap: (index) => _onItemTapped(index, context),
        ),
      ),
    );
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.goNamed(AppRoute.home.name);
        break;
      case 1:
        context.goNamed(AppRoute.notification.name);
        break;
      case 2:
        context.goNamed(AppRoute.remuneration.name);
        break;
      default:
        context.goNamed(AppRoute.profile.name);
        break;
    }
  }

  int _calculateSelectedIndex(BuildContext context) {
    // final GoRouter route = GoRouter.of(context);
    // final String location = route.location;
    final String location = GoRouterState.of(context).uri.toString();

    if (location.startsWith('/home')) {
      return 0;
    } else if (location.startsWith('/notification')) {
      return 1;
    } else if (location.startsWith('/remuneration')) {
      return 2;
    } else {
      return 3;
    }
  }
}
