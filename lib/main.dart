// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
import 'services/expense_service.dart';
import 'services/razorpay_service.dart';
import 'services/ai_categorization.dart';
import 'services/budget_forecast.dart';
import 'services/smart_budgeting.dart';
import 'services/cache_service.dart';
import 'theme_provider.dart';
import 'screens/home_screen.dart';
import 'screens/add_expense_screen.dart';
import 'screens/bank_link_screen.dart';
import 'screens/expense_chart.dart';
import 'screens/export_pdf_csv.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding .ensureInitialized();
  await Firebase.initializeApp();
  await CacheService.init();
  await NotificationService.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        Provider(create: (context) => AuthService()),
        Provider(create: (context) => SmartBudgetingService()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); 
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}
