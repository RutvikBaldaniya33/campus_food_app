import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/order_tracking_screen.dart';
import 'screens/profile_screen.dart';
import 'models/menu_item.dart';
import 'screens/vendor_login_screen.dart';
import 'screens/vendor_dashboard_screen.dart';
import 'screens/menu_management_screen.dart';
import 'screens/vendor_order_history_screen.dart';
import 'screens/admin_panel_screen.dart';

void main() {
  runApp(const CampusFoodApp());
}

class CampusFoodApp extends StatelessWidget {
  const CampusFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Food App',
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: const Color(0xFFFFF8E1), // light yellow
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF7043), // vibrant orange-red
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFFFC107), // yellow
            foregroundColor: Colors.red,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.red).copyWith(
          secondary: Color(0xFFFFC107), // yellow accent
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case '/home':
            return MaterialPageRoute(builder: (_) => HomeScreen());
          case '/menu':
            final vendor = settings.arguments as Map<String, dynamic>?;
            return MaterialPageRoute(
              builder: (_) => MenuScreen(vendor: vendor),
            );
          case '/cart':
            final item = settings.arguments as MenuItem?;
            // For demo, pass single item in cart
            return MaterialPageRoute(
              builder: (_) => CartScreen(cartItems: item != null ? [item] : []),
            );
          case '/order_tracking':
            return MaterialPageRoute(
              builder: (_) => OrderTrackingScreen(currentStatus: 0),
            );
          case '/profile':
            return MaterialPageRoute(builder: (_) => ProfileScreen());
          case '/vendor_login':
            return MaterialPageRoute(builder: (_) => VendorLoginScreen());
          case '/vendor_dashboard':
            return MaterialPageRoute(builder: (_) => VendorDashboardScreen());
          case '/menu_management':
            return MaterialPageRoute(builder: (_) => MenuManagementScreen());
          case '/discount_configuration':
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: Text('Discount Configuration')),
                body: Center(child: Text('Discount Configuration Screen')),
              ),
            );
          case '/order_management':
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: Text('Order Management')),
                body: Center(child: Text('Order Management Screen')),
              ),
            );
          case '/sales_reports':
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: Text('Sales Reports')),
                body: Center(child: Text('Sales Reports Screen')),
              ),
            );
          case '/vendor_profile':
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: Text('Vendor Profile')),
                body: Center(child: Text('Vendor Profile Screen')),
              ),
            );
          case '/vendorOrderHistory':
            return MaterialPageRoute(
              builder: (_) => VendorOrderHistoryScreen(),
            );
          case '/admin_panel':
            return MaterialPageRoute(builder: (_) => AdminPanelScreen());
          default:
            return MaterialPageRoute(builder: (_) => const LoginScreen());
        }
      },
    );
  }
}
