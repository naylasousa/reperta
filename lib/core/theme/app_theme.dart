import 'package:flutter/material.dart';

class AppTheme {
  // ────────────────────────────────────────────────────────────────
  // Identidade Visual Premium Roxa
  // ────────────────────────────────────────────────────────────────

  static const Color primary = Color(0xFF6C4CF1);

  static const Color primaryLight = Color(0xFF8A73F6);

  static const Color primaryLighter = Color(0xFFECE8FF);

  static const Color accent = Color(0xFFA78BFA);

  static const Color accentLight = Color(0xFFF3F0FF);

  static const Color cream = Color(0xFFF8F7FF);

  static const Color creamDark = Color(0xFFF1EEFF);

  static const Color surface = Colors.white;

  static const Color surfaceCard = Colors.white;

  static const Color textDark = Color(0xFF2E2A42);

  static const Color textMid = Color(0xFF68627F);

  static const Color textLight = Color(0xFFA39DB8);

  static const Color divider = Color(0xFFE3DDFC);

  // ────────────────────────────────────────────────────────────────
  // Cores das Categorias
  // ────────────────────────────────────────────────────────────────

  static const Map<String, Color> categoryColors = {
    'Educação': Color(0xFF5B6EF5),
    'Tecnologia': Color(0xFF7C4DFF),
    'Meio Ambiente': Color(0xFF43A047),
    'Saúde': Color(0xFFE53935),
    'Segurança Pública': Color(0xFFFF9800),
    'Cultura': Color(0xFF8E44AD),
    'Saúde Mental': Color(0xFF9575CD),
    'Direitos Humanos': Color(0xFFD81B60),
    'Desigualdade Social': Color(0xFF6A1B9A),
    'Globalização': Color(0xFF26A69A),
    'Igualdade de Gênero': Color(0xFFAB47BC),
    'Sociedade': Color(0xFF3949AB),
  };

  static Color getCategoryColor(String cat) =>
      categoryColors[cat] ?? primary;

  static IconData getCategoryIcon(String cat) {
    switch (cat) {
      case 'Educação':
        return Icons.school_rounded;
      case 'Tecnologia':
        return Icons.memory_rounded;
      case 'Meio Ambiente':
        return Icons.forest_rounded;
      case 'Saúde':
        return Icons.favorite_rounded;
      case 'Segurança Pública':
        return Icons.shield_rounded;
      case 'Cultura':
        return Icons.auto_awesome_rounded;
      case 'Saúde Mental':
        return Icons.psychology_rounded;
      case 'Direitos Humanos':
        return Icons.balance_rounded;
      case 'Desigualdade Social':
        return Icons.people_alt_rounded;
      case 'Globalização':
        return Icons.public_rounded;
      case 'Igualdade de Gênero':
        return Icons.woman_rounded;
      case 'Sociedade':
        return Icons.groups_rounded;
      default:
        return Icons.menu_book_rounded;
    }
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Roboto',

      colorScheme: ColorScheme.light(
        primary: primary,
        secondary: accent,
        surface: surface,
        onPrimary: Colors.white,
        onSecondary: textDark,
        primaryContainer: primaryLighter.withOpacity(0.15),
        secondaryContainer: accent.withOpacity(0.15),
        onSurface: textDark,
      ),

      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 6,
        shadowColor: Colors.black12,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(
            color: divider,
            width: .8,
          ),
        ),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: .3,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primary.withOpacity(.15),

        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: primary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            );
          }

          return const TextStyle(
            color: textLight,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          );
        }),

        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(
              color: primary,
            );
          }

          return const IconThemeData(
            color: textLight,
          );
        }),

        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: divider),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: divider),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: primary,
            width: 2,
          ),
        ),

        hintStyle: const TextStyle(
          color: textLight,
        ),

        prefixIconColor: textLight,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      dividerTheme: const DividerThemeData(
        color: divider,
        thickness: 1,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: textDark,
        contentTextStyle: const TextStyle(
          color: Colors.white,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

