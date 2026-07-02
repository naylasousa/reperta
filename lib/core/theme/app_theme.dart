import 'package:flutter/material.dart';

class AppTheme {
  // ─── Paleta Marrom Profissional ───────────────────────────────────
  static const Color primary       = Color(0xFF5C3317); // marrom escuro rico
  static const Color primaryLight  = Color(0xFF7D4E2D); // marrom médio
  static const Color primaryLighter= Color(0xFFA0673A); // marrom caramelo
  static const Color accent        = Color(0xFFD4A04A); // dourado amadeirado
  static const Color accentLight   = Color(0xFFF0C97A); // dourado claro
  static const Color cream         = Color(0xFFFDF6EE); // creme quente
  static const Color creamDark     = Color(0xFFF5E9D6); // creme mais escuro
  static const Color surface       = Color(0xFFFFFFFF);
  static const Color surfaceCard   = Color(0xFFFFF8F2);
  static const Color textDark      = Color(0xFF2C1A0E); // texto escuro quente
  static const Color textMid       = Color(0xFF6B4C30); // texto médio
  static const Color textLight     = Color(0xFF9A7A5C); // texto claro
  static const Color divider       = Color(0xFFE8D5BF);

  // ─── Cores por Categoria ─────────────────────────────────────────
  static const Map<String, Color> categoryColors = {
    'Educação':            Color(0xFF2E6DA4),
    'Tecnologia':          Color(0xFF7B4EA6),
    'Meio Ambiente':       Color(0xFF2E8B57),
    'Saúde':               Color(0xFFB03A2E),
    'Segurança Pública':   Color(0xFFCA6F1E),
    'Cultura':             Color(0xFF0E7C7B),
    'Saúde Mental':        Color(0xFF6A5ACD),
    'Direitos Humanos':    Color(0xFFC0392B),
    'Desigualdade Social': Color(0xFF8E44AD),
    'Globalização':        Color(0xFF16A085),
    'Igualdade de Gênero': Color(0xFFD91E7A),
    'Sociedade':           Color(0xFF2C3E7A),
  };

  static Color getCategoryColor(String cat) =>
      categoryColors[cat] ?? const Color(0xFF6B4C30);

  static IconData getCategoryIcon(String cat) {
    switch (cat) {
      case 'Educação':            return Icons.school_rounded;
      case 'Tecnologia':          return Icons.memory_rounded;
      case 'Meio Ambiente':       return Icons.forest_rounded;
      case 'Saúde':               return Icons.favorite_rounded;
      case 'Segurança Pública':   return Icons.shield_rounded;
      case 'Cultura':             return Icons.auto_awesome_rounded;
      case 'Saúde Mental':        return Icons.psychology_rounded;
      case 'Direitos Humanos':    return Icons.balance_rounded;
      case 'Desigualdade Social': return Icons.people_alt_rounded;
      case 'Globalização':        return Icons.public_rounded;
      case 'Igualdade de Gênero': return Icons.woman_rounded;
      case 'Sociedade':           return Icons.groups_rounded;
      default:                    return Icons.menu_book_rounded;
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
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: divider, width: 1),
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
          letterSpacing: 0.3,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primary.withOpacity(0.15),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11, fontWeight: FontWeight.w700, color: primary,
            );
          }
          return TextStyle(
            fontSize: 11, fontWeight: FontWeight.w500, color: textLight,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primary);
          }
          return const IconThemeData(color: Color(0xFF9A7A5C));
        }),
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        hintStyle: const TextStyle(color: textLight),
        prefixIconColor: textLight,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      dividerTheme: const DividerThemeData(color: divider, thickness: 1),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: textDark,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
