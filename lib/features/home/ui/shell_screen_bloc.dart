import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/config/app_theme.dart';
import '../../../core/utils/snackbar_utils.dart';
import '../../cart/ui/cart_screen.dart';
import '../../products/ui/products_screen.dart';
import '../../settings/ui/settings_screen.dart';
import 'home_screen.dart';

class ShellScreenBloc extends StatefulWidget {
  const ShellScreenBloc({super.key});

  @override
  State<ShellScreenBloc> createState() => _ShellScreenBlocState();

  static _ShellScreenBlocState? of(BuildContext context) {
    return context.findAncestorStateOfType<_ShellScreenBlocState>();
  }
}

class _ShellScreenBlocState extends State<ShellScreenBloc> {
  int _currentIndex = 0;
  DateTime? _lastBackPressed;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ProductsScreen(),
    const CartScreen(),
    const SettingsScreen(),
  ];

  void changeTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _changeTab(int index) {
    changeTab(index);
  }

  Future<bool> _onWillPop() async {
    // If not on home tab, navigate to home
    if (_currentIndex != 0) {
      _changeTab(0);
      return false; // Don't exit app
    }

    // If on home tab, check for double back press
    final now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;
      if (mounted) {
        SnackbarUtils.showWarning(context, 'Press back again to exit');
      }
      return false; // Don't exit app
    }

    return true; // Exit app
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final shouldPop = await _onWillPop();
          if (shouldPop) {
            SystemNavigator.pop();
          }
        }
      },
      child: Scaffold(
        body: IndexedStack(index: _currentIndex, children: _screens),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _changeTab,
          selectedItemColor: AppTheme.getPrimaryColor(context),
          unselectedItemColor: Colors.grey,
          selectedIconTheme: IconThemeData(
            color: AppTheme.getPrimaryColor(context),
            size: 26,
          ),
          unselectedIconTheme: const IconThemeData(
            color: Colors.grey,
            size: 22,
          ),
          selectedLabelStyle: AppTextStyles.poppins(
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: AppTextStyles.poppins(
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.house),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.compass),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.cartShopping),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.gear),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
