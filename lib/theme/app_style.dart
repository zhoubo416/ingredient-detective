import 'package:flutter/material.dart';

class AppColors {
  static const ink = Color(0xFF182C4A);
  static const inkSoft = Color(0xFF405775);
  static const inkFaint = Color(0xFF526783);
  static const pageBg = Color(0xFFEAF1FC);
  static const surfaceMuted = Color(0xFFF4F6FA);
  static const line = Color(0xFFD9E1ED);

  // 海军蓝用于操作和摘要，蜜橙用于深色面板的重点及选中状态。
  static const primary = Color(0xFF204B93);
  static const primarySoft = Color(0xFFDFEBFF);
  static const primaryPale = Color(0xFFEFF5FF);
  static const panelStart = Color(0xFF102752);
  static const panelEnd = Color(0xFF1C4486);
  static const accent = Color(0xFFFFAD60);
  static const accentSoft = Color(0xFFFFDFB2);

  // 安全、评分和风险标签保持独立的前景与底色。
  static const safe = Color(0xFF106C43);
  static const safeSoft = Color(0xFFDAF6E3);
  static const amber = Color(0xFF855000);
  static const amberSoft = Color(0xFFFFF0C3);
  static const caution = Color(0xFFA03F0D);
  static const cautionSoft = Color(0xFFFFE5D3);
  static const danger = Color(0xFFB4293D);
  static const dangerSoft = Color(0xFFFFE5E8);
  static const dangerLine = Color(0xFFF1BBC2);
  static const info = Color(0xFF285886);
  static const infoSoft = Color(0xFFE3F1FF);
}

class AppTheme {
  static ThemeData light({
    TargetPlatform? platform,
    String? fontFamily,
    List<String>? fontFamilyFallback,
  }) => ThemeData(
    platform: platform,
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.primarySoft,
      onPrimaryContainer: AppColors.panelStart,
      secondaryContainer: AppColors.accent,
      onSecondaryContainer: AppColors.ink,
      surface: Colors.white,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.inkSoft,
      outlineVariant: AppColors.line,
      error: AppColors.danger,
      errorContainer: AppColors.dangerSoft,
      onErrorContainer: AppColors.danger,
    ),
    scaffoldBackgroundColor: AppColors.pageBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.pageBg,
      foregroundColor: AppColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
    ),
  );
}

class AppDecorations {
  static const panelGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.panelStart, AppColors.panelEnd],
  );

  static const mealGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.accentSoft, AppColors.accent],
  );

  static BoxDecoration panel({double radius = 22}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: panelGradient,
      boxShadow: const [
        BoxShadow(
          color: Color(0x14102752),
          blurRadius: 16,
          offset: Offset(0, 6),
        ),
      ],
    );
  }

  static BoxDecoration card({double radius = 18, Color color = Colors.white}) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.line),
    );
  }

  /// 热量估算页顶部延续拍餐食的蜜橙，编辑区域留白。
  static BoxDecoration mealPanel() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.accentSoft, Colors.white],
        stops: [0, 0.48],
      ),
      border: Border.all(color: AppColors.line),
    );
  }

  /// 深色面板上的半透明底色。
  static BoxDecoration ghost({double radius = 14}) {
    return BoxDecoration(
      color: Colors.white.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
    );
  }
}

class AppText {
  static const pageTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
  );
  static const panelBody = TextStyle(
    fontSize: 12,
    height: 1.5,
    color: AppColors.primarySoft,
  );
  static const sectionTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
  );
  static const body = TextStyle(
    fontSize: 12,
    height: 1.5,
    color: AppColors.inkSoft,
  );
  static const caption = TextStyle(fontSize: 10, color: AppColors.inkFaint);
}

class AppSpacing {
  static const gap = 12.0;
  static const gapSmall = 8.0;
  static const pagePadding = EdgeInsets.fromLTRB(16, 12, 16, 24);
}
