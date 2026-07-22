import 'package:flutter/material.dart';

class AppTheme {
  
  static const Color primary = Color(0xFF0A2342);

  /// Azul marinho intermediário
  static const Color primaryLight = Color(0xFF163A63);

  /// Azul profundo para destaques
  static const Color primaryLighter = Color(0xFF1D4E89);

  /// Azul escuro para TODOS os ícones
  static const Color iconDark = Color(0xFF0A2342);

  /// Azul médio para ícones secundários
  static const Color iconSecondary = Color(0xFF4B5D73);

  /// Dourado premium
  static const Color accent = Color(0xFFD4A017);

  static const Color accentLight = Color(0xFFF5E6B3);

  /// Fundo elegante
  static const Color cream = Color(0xFFF4F7FB);

  static const Color creamDark = Color(0xFFE8EEF5);

  static const Color surface = Colors.white;
  static const Color surfaceCard = Colors.white;

  static const Color textDark = Color(0xFF0F172A);
  static const Color textMid = Color(0xFF475569);
  static const Color textLight = Color(0xFF64748B);

  static const Color divider = Color(0xFFD6E0EA);
  // Gradiente dourado premium
  static const List<Color> goldGradient = [
    Color(0xFFE3C588),
    Color(0xFFD4A017),
  ];

  /// Gradiente dourado — usado em cards de destaque (ex.: quiz).
  static const List<Color> primaryGradient = [
    Color(0xFF0A2342),
    Color(0xFF163A63),
  ];

  /// Gradiente principal — usado no header e em CTAs de destaque.

  // ────────────────────────────────────────────────────────────────
  // Cores das Categorias — paleta neutra/azulada sofisticada
  // ────────────────────────────────────────────────────────────────

  static const Map<String, Color> categoryColors = {
    'Educação': Color(0xFF0A2342),
    'Tecnologia': Color(0xFF102A43),
    'Meio Ambiente': Color(0xFF1E3A5F),
    'Saúde': Color(0xFF163A63),
    'Segurança Pública': Color(0xFF0F2D52),
    'Cultura': Color(0xFF1D3557),
    'Saúde Mental': Color(0xFF274C77),
    'Direitos Humanos': Color(0xFF0A2342),
    'Desigualdade Social': Color(0xFF334E68),
    'Globalização': Color(0xFF1B4965),
    'Igualdade de Gênero': Color(0xFF2B4C7E),
    'Sociedade': Color(0xFF243B53),
  };

  static Color getCategoryColor(String cat) => categoryColors[cat] ?? primary;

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

  // ────────────────────────────────────────────────────────────────
  // Escala de espaçamento e raios — padronização visual
  // ────────────────────────────────────────────────────────────────

  static const double radiusSm = 12;
  static const double radiusMd = 16;
  static const double radiusLg = 22;
  static const double radiusXl = 28;

  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 16;
  static const double spaceLg = 22;
  static const double spaceXl = 28;

  static List<BoxShadow> softShadow({Color? color}) => [
    BoxShadow(
      color: (color ?? primary).withOpacity(0.14),
      blurRadius: 24,
      spreadRadius: -2,
      offset: const Offset(0, 10),
    ),
  ];

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Roboto',
      splashFactory: InkRipple.splashFactory,

      colorScheme: ColorScheme.light(
        primary: primary,
        secondary: accent,
        surface: surface,
        onPrimary: Colors.white,
        onSecondary: textDark,
        primaryContainer: primaryLighter.withOpacity(0.12),
        secondaryContainer: accent.withOpacity(0.15),
        onSurface: textDark,
      ),

      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w800,
          color: textDark,
          letterSpacing: -0.2,
        ),
        titleLarge: TextStyle(fontWeight: FontWeight.w800, color: textDark),
        titleMedium: TextStyle(fontWeight: FontWeight.w700, color: textDark),
        bodyMedium: TextStyle(color: textMid, height: 1.4),
        bodySmall: TextStyle(color: textLight),
      ),

      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 0,
        shadowColor: primary.withOpacity(0.12),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
          side: const BorderSide(color: divider, width: .8),
        ),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 19,
          fontWeight: FontWeight.w800,
          letterSpacing: .2,
        ),
        iconTheme: IconThemeData(color: Colors.white, size: 26),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primary.withOpacity(.12),

        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: primary,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            );
          }

          return const TextStyle(
            color: iconSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          );
        }),

        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primary, size: 28);
          }

          return const IconThemeData(color: iconSecondary, size: 25);
        }),

        elevation: 8,
        shadowColor: Color(0x140A2342),
        surfaceTintColor: Colors.transparent,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: divider),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: divider),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: primary, width: 2),
        ),

        hintStyle: const TextStyle(color: textLight),

        prefixIconColor: iconDark,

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
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: const BorderSide(color: divider),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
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

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF121212),

      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.dark,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: const Color(0xFF1E1E1E),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}
