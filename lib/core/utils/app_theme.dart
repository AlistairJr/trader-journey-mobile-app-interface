import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  // ==================== COULEURS ====================
  static const Color primaryColor = Color(0xFFEB5E28);
  static const Color backgroundColor = Color(0xFF1C191C);
  static const Color surfaceColor = Color(0xFF2A2A2A);
  static const Color cardColor = Color(0xFF232323);
  static const Color accountHeaderColor = Color(0xFF6B3A2C); // <- couleur bande capital
  
  static const Color textPrimaryColor = Colors.white;
  static const Color textSecondaryColor = Color(0xFFB0B0B0);
  static const Color textTertiaryColor = Colors.grey;
  
  static const Color successColor = Color(0xFF25B763);
  static const Color errorColor = Color(0xFFFF5252);
  static const Color warningColor = Color(0xFFFFC107);
  static const Color infoColor = Color(0xFF2196F3);
  static const Color buttonColor = Color(0xFF0041D1);
  
  static const Color dividerColor = Color(0xFF3A3A3A);
  static const Color shadowColor = Colors.black26;

  // ==================== TAILLES DE TEXTE ====================
  static double displayXLarge = 48;
  static double displayLarge = 36;
  static double displayMedium = 24;
  
  // Titres
  static double heading1 = 32;
  static double heading2 = 28;
  static double heading3 = 24;
  static double heading4 = 20;
  static double heading5 = 18;
  
  // Corps de texte
  static double bodyLarge = 16;
  static double bodyMedium = 14;
  static double bodySmall = 12;
  
  // Spécial
  static double caption = 11;
  static double button = 16;

  // ==================== ESPACEMENTS ====================
  static double spacing4 = 4;
  static double spacing8 = 8;
  static double spacing12 = 12;
  static double spacing16 = 16;
  static double spacing20 = 20;
  static double spacing24 = 24;
  static double spacing32 = 32;
  static double spacing48 = 48;
  static double spacing64 = 64;

  // ==================== RAYONS DE BORDURE ====================
  static double radiusSmall = 8;
  static double radiusMedium = 12;
  static double radiusLarge = 16;
  static double radiusXLarge = 24;

  // ==================== TAILLES D'ICÔNES ====================
  static double iconSmall = 16;
  static double iconMedium = 24;
  static double iconLarge = 32;
  static double iconXLarge = 48;

  static double spacingSmall = 8;
  static double spacingMedium = 16;
  static double spacingLarge = 24;

  static double headlineSmall = 24;


  // ==================== INITIALISATION ====================
  // Méthode à appeler après l'initialisation de ScreenUtil
  static void init() {
    displayXLarge = 48.sp;
    displayLarge = 36.sp;
    displayMedium = 24.sp;
    heading1 = 32.sp;
    heading2 = 28.sp;
    heading3 = 24.sp;
    heading4 = 20.sp;
    heading5 = 18.sp;
    
    bodyLarge = 16.sp;
    bodyMedium = 14.sp;
    bodySmall = 12.sp;
    
    caption = 11.sp;
    button = 16.sp;

    spacing4 = 4.w;
    spacing8 = 8.w;
    spacing12 = 12.w;
    spacing16 = 16.w;
    spacing20 = 20.w;
    spacing24 = 24.w;
    spacing32 = 32.w;
    spacing48 = 48.w;
    spacing64 = 64.w;

    radiusSmall = 8.r;
    radiusMedium = 12.r;
    radiusLarge = 16.r;
    radiusXLarge = 24.r;

    iconSmall = 16.w;
    iconMedium = 24.w;
    iconLarge = 32.w;
    iconXLarge = 48.w;
  }

  // ==================== STYLES DE TEXTE ====================
  
  // Styles pour afficher des valeurs très grandes (tableaux de bord, stats)
  static TextStyle get displayXLargeStyle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: displayXLarge,
        fontWeight: FontWeight.bold,
        color: primaryColor,
        height: 1.0,
      );

  static TextStyle get displayLargeStyle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: displayLarge,
        fontWeight: FontWeight.w700,
        color: primaryColor,
        height: 1.0,
      );

  static TextStyle get displayMediumStyle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: displayMedium,
        fontWeight: FontWeight.w600,
        color: textPrimaryColor,
        height: 1.1,
      );

  // Titres
  static TextStyle get h1 => TextStyle(
        fontFamily: 'Poppins',
        fontSize: heading1,
        fontWeight: FontWeight.bold,
        color: textPrimaryColor,
        height: 1.2,
      );

  static TextStyle get h2 => TextStyle(
        fontFamily: 'Poppins',
        fontSize: heading2,
        fontWeight: FontWeight.bold,
        color: textPrimaryColor,
        height: 1.3,
      );

  static TextStyle get h3 => TextStyle(
        fontFamily: 'Poppins',
        fontSize: heading3,
        fontWeight: FontWeight.w600,
        color: textPrimaryColor,
        height: 1.3,
      );

  static TextStyle get h4 => TextStyle(
        fontFamily: 'Poppins',
        fontSize: heading4,
        fontWeight: FontWeight.w600,
        color: textPrimaryColor,
        height: 1.4,
      );

  static TextStyle get h5 => TextStyle(
        fontFamily: 'Poppins',
        fontSize: heading5,
        fontWeight: FontWeight.w500,
        color: textPrimaryColor,
        height: 1.4,
      );

  // Corps de texte
  static TextStyle get bodyLargeStyle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: bodyLarge,
        fontWeight: FontWeight.normal,
        color: textPrimaryColor,
        height: 1.5,
      );

  static TextStyle get bodyMediumStyle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: bodyMedium,
        fontWeight: FontWeight.normal,
        color: textPrimaryColor,
        height: 1.5,
      );

  static TextStyle get bodySmallStyle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: bodySmall,
        fontWeight: FontWeight.normal,
        color: textPrimaryColor,
        height: 1.5,
      );

  // Texte secondaire
  static TextStyle get bodyLargeSecondary => bodyLargeStyle.copyWith(
        color: textSecondaryColor,
      );

  static TextStyle get bodyMediumSecondary => bodyMediumStyle.copyWith(
        color: textSecondaryColor,
      );

  static TextStyle get bodySmallSecondary => bodySmallStyle.copyWith(
        color: textSecondaryColor,
      );

  // Texte primaire (orange)
  static TextStyle get bodyLargePrimary => bodyLargeStyle.copyWith(
        color: primaryColor,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get bodyMediumPrimary => bodyMediumStyle.copyWith(
        color: primaryColor,
        fontWeight: FontWeight.w600,
      );

  // Caption
  static TextStyle get captionStyle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: caption,
        fontWeight: FontWeight.normal,
        color: textSecondaryColor,
        height: 1.4,
      );

  // Boutons
  static TextStyle get buttonStyle => TextStyle(
        fontFamily: 'Poppins',
        fontSize: button,
        fontWeight: FontWeight.w600,
        color: textPrimaryColor,
      );

  // ==================== THÈME FLUTTER ====================
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'Poppins',
      
      // Couleurs
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      cardColor: cardColor,
      dividerColor: dividerColor,
      
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: primaryColor,
        surface: surfaceColor,
        error: errorColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textPrimaryColor,
        onError: Colors.white,
      ),

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textPrimaryColor, size: iconMedium),
        titleTextStyle: h4,
      ),

      // Boutons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: spacing24,
            vertical: spacing12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSmall),
          ),
          textStyle: buttonStyle,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          textStyle: buttonStyle,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: primaryColor, width: 1.5),
          padding: EdgeInsets.symmetric(
            horizontal: spacing24,
            vertical: spacing12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSmall),
          ),
          textStyle: buttonStyle,
        ),
      ),

      // Champs de texte
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: const BorderSide(color: errorColor, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: const BorderSide(color: errorColor, width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: spacing16,
          vertical: spacing12,
        ),
        hintStyle: bodyMediumStyle.copyWith(color: textTertiaryColor),
        labelStyle: bodyMediumStyle.copyWith(color: textSecondaryColor),
      ),

      // Icônes
      iconTheme: IconThemeData(
        color: textPrimaryColor,
        size: iconMedium,
      ),

      // Bottom Sheet
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusLarge),
          ),
        ),
      ),

      // Snackbar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceColor,
        contentTextStyle: bodyMediumStyle,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
        ),
        behavior: SnackBarBehavior.floating,
      ),

      // Divider
      dividerTheme: DividerThemeData(
        color: dividerColor,
        thickness: 1,
        space: spacing16,
      ),
    );
  }

  // ==================== DÉCORATIONS COMMUNES ====================
  
  static BoxDecoration get cardDecoration => BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(radiusMedium),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );

  static BoxDecoration get primaryGradientDecoration => BoxDecoration(
        gradient: LinearGradient(
          colors: [
            primaryColor,
            primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(radiusMedium),
      );

  static BoxDecoration get surfaceDecoration => BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(radiusMedium),
      );

  // ==================== OMBRES ====================
  
  static List<BoxShadow> get shadowSmall => [
        BoxShadow(
          color: shadowColor,
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get shadowMedium => [
        BoxShadow(
          color: shadowColor,
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get shadowLarge => [
        BoxShadow(
          color: shadowColor,
          blurRadius: 16,
          offset: const Offset(0, 8),
        ),
      ];
}