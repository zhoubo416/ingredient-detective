import 'package:flutter/material.dart';

/// 全局视觉基准：与「对决」页共用同一套颜色和卡片样式。
class AppColors {
  static const ink = Color(0xFF163020);
  static const inkSoft = Color(0xFF5D7762);
  static const inkFaint = Color(0xFF8A9A8D);
  static const pageBg = Color(0xFFF4F8F4);
  static const line = Color(0xFFDEE9E0);
  static const primary = Color(0xFF2F7D32);
  static const primarySoft = Color(0xFFDFF1E0);
  static const primaryPale = Color(0xFFE8F2E9);
  static const gold = Color(0xFFFFC65C);
  static const goldSoft = Color(0xFFFFD98A);
  static const danger = Color(0xFFC73535);
  static const panelStart = Color(0xFF153A25);
  static const panelEnd = Color(0xFF1F5236);
}

class AppDecorations {
  static const panelGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.panelStart, AppColors.panelEnd],
  );

  /// 深绿主面板：额度、积分、用户信息等焦点区域。
  static BoxDecoration panel({double radius = 22}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: panelGradient,
      boxShadow: const [
        BoxShadow(
          color: Color(0x1A17301A),
          blurRadius: 20,
          offset: Offset(0, 10),
        ),
      ],
    );
  }

  /// 普通内容卡片。
  static BoxDecoration card({double radius = 18, Color color = Colors.white}) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.line),
    );
  }

  /// 大面积浅色面板：首页操作区、历史概览、个人头部等。
  /// 深绿只保留给对决页积分卡这类小面积焦点。
  static BoxDecoration softPanel({double radius = 22}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFAFDFA), Color(0xFFEDF6EE)],
      ),
      border: Border.all(color: const Color(0xFFDCE9DD)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0817301A),
          blurRadius: 16,
          offset: Offset(0, 6),
        ),
      ],
    );
  }

  /// 半透明覆盖层，用于深绿面板上的次要按钮。
  static BoxDecoration ghost({double radius = 14}) {
    return BoxDecoration(
      color: Colors.white.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
    );
  }

  /// 浅色面板上的轻量标签。
  static BoxDecoration softChip({double radius = 10}) {
    return BoxDecoration(
      color: Colors.white.withValues(alpha: 0.85),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: const Color(0xFFDCE9DD)),
    );
  }
}

class AppText {
  static const pageTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
  );
  static const panelLabel = TextStyle(fontSize: 10, color: Colors.white54);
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
