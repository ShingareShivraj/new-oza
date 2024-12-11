import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import Google Fonts package
import 'package:oza/router.locator.dart';
import 'package:oza/router.router.dart';
import 'package:oza/screens/splash_screen.dart';
import 'package:stacked_services/stacked_services.dart';

import 'themes/color_schemes.g.dart';
import 'themes/custom_color.g.dart';

void main() {
  setupLocator();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
        ColorScheme lightScheme;
        ColorScheme darkScheme;

        // Default to blueAccent if dynamic colors are not available
        if (lightDynamic != null && darkDynamic != null) {
          lightScheme = lightDynamic.harmonized();
          darkScheme = darkDynamic.harmonized();
        } else {
          lightScheme = lightColorScheme.copyWith(primary: Colors.blueAccent);
          darkScheme = darkColorScheme.copyWith(primary: Colors.blueAccent);
        }

        // Override specific colors to ensure blueAccent is used
        lightScheme = lightScheme.copyWith(
          primary: Colors.blueAccent,
          onPrimary: Colors.white, // Ensure contrast for text/icons on primary
        );

        darkScheme = darkScheme.copyWith(
          primary: Colors.blueAccent,
          onPrimary: Colors.white, // Ensure contrast for text/icons on primary
        );

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorKey: StackedService.navigatorKey,
          onGenerateRoute: StackedRouter().onGenerateRoute,
          theme: ThemeData(
            useMaterial3: true,
            fontFamily:
                'Montserrat', // Custom font for the app, fallback to Montserrat
            colorScheme: lightScheme,
            textTheme: TextTheme(
              displayLarge: GoogleFonts.poppins(
                // Google font for larger display text
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: lightScheme.onSurface,
              ),
              bodyLarge: GoogleFonts.openSans(
                // Google font for body text
                fontSize: 16,
                color: lightScheme.onSurface,
              ),
              labelLarge: GoogleFonts.montserrat(
                // Google font for labels
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: lightScheme.primary,
                foregroundColor: Colors.white,
                textStyle: GoogleFonts.montserrat(
                  // Use Montserrat for button text
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: lightScheme.primary,
              foregroundColor: lightScheme.onPrimary,
              titleTextStyle: GoogleFonts.montserrat(
                // Use Montserrat for button text
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            extensions: [lightCustomColors],
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            fontFamily:
                'Montserrat', // Custom font for the app, fallback to Montserrat
            colorScheme: darkScheme,
            textTheme: TextTheme(
              displayLarge: GoogleFonts.poppins(
                // Google font for display in dark mode
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: darkScheme.onSurface,
              ),
              bodyLarge: GoogleFonts.openSans(
                // Google font for body text in dark mode
                fontSize: 16,
                color: darkScheme.onSurface,
              ),
              labelLarge: GoogleFonts.montserrat(
                // Google font for labels in dark mode
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: darkScheme.primary,
                foregroundColor: Colors.white,
                textStyle: GoogleFonts.montserrat(
                  // Use Montserrat for button text in dark mode
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: darkScheme.primary,
              foregroundColor: darkScheme.onPrimary,
              titleTextStyle: GoogleFonts.roboto(
                // Example Google Font for appBar in dark mode
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: darkScheme.onPrimary,
              ),
            ),
            extensions: [darkCustomColors],
          ),
          themeMode: ThemeMode.light, // Set the default theme to light
          home: const SplashScreen(),
        );
      },
    );
  }
}
