import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/providers/cart_provider.dart';
import 'core/providers/checkout_provider.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const NirmaanApp());
}

class NirmaanApp extends StatelessWidget {
  const NirmaanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => CheckoutProvider()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Nirmaan',
        theme: AppTheme.lightTheme,
        routerConfig: AppRoutes.router,
      ),
    );
  }
}
