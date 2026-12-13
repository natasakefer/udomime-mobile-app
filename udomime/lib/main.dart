import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:udomime/providers/ad_reports_provider.dart';
import 'package:udomime/providers/advertiser_reviews_provider.dart';
import 'package:udomime/providers/auth_provider.dart';
import 'package:udomime/providers/messages_provider.dart';
import 'package:udomime/screens/add_pet_ad_screen.dart';
import 'package:udomime/screens/messages_screen.dart';

import 'consts/app_colors.dart';
import 'providers/favorites_provider.dart';
import 'providers/pet_ads_provider.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/pet_details_screen.dart';
import 'screens/root_screen.dart';

void main() => runApp(const UdomiMeApp());

// Zadržano ime iz početnog Flutter šablona radi kompatibilnosti.
class MyApp extends UdomiMeApp {
  const MyApp({super.key});
}

class UdomiMeApp extends StatelessWidget {
  const UdomiMeApp({super.key});
  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AuthProvider()),
      ChangeNotifierProvider(create: (_) => MessagesProvider()),
      ChangeNotifierProvider(create: (_) => PetAdsProvider()),
      ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ChangeNotifierProvider(create: (_) => AdReportsProvider()),
      ChangeNotifierProvider(create: (_) => AdvertiserReviewsProvider()),

    ],
    child: MaterialApp(
      title: 'UdomiMe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryGreen,
          surface: AppColors.background,
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.ink,
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.cardWhite,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.ink, width: 2.2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.ink, width: 2.2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.primaryGreen,
              width: 2.6,
            ),
          ),
        ),
      ),
      initialRoute: RootScreen.routeName,
      routes: {
        RootScreen.routeName: (_) => const RootScreen(),
        HomeScreen.routeName: (_) => const HomeScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        ForgotPasswordScreen.routeName: (_) => const ForgotPasswordScreen(),
        PetDetailsScreen.routeName: (_) => const PetDetailsScreen(),
        MessagesScreen.routeName: (_) => const MessagesScreen(),
        AddPetAdScreen.routeName: (_) => const AddPetAdScreen(),

      },
    ),
  );
}
