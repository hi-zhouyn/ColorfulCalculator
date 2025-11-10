import 'package:flutter/material.dart';
import 'dart:math' as math;

class ThemeConfig {
  final String name;
  final Color backgroundColor;
  final Color appBarColor;
  final Color numberButtonColor;
  final Color operationButtonColor;
  final Color clearButtonColor;
  final Color equalsButtonColor;

  const ThemeConfig({
    required this.name,
    required this.backgroundColor,
    required this.appBarColor,
    required this.numberButtonColor,
    required this.operationButtonColor,
    required this.clearButtonColor,
    required this.equalsButtonColor,
  });

  // 获取预定义的主题列表
  static List<ThemeConfig> getThemes() {
    return [
      // 默认主题 - 深色主题（参考图片风格）
      const ThemeConfig(
        name: '深色主题',
        backgroundColor: Color(0xFF1C1C1E),
        appBarColor: Color(0xFF1C1C1E),
        numberButtonColor: Color(0xFF3A3A3C),
        operationButtonColor: Color(0xFFFF9500),
        clearButtonColor: Color(0xFFFFCDD2),
        equalsButtonColor: Color(0xFFFF9500),
      ),
      // 阳光黄主题
      const ThemeConfig(
        name: '阳光黄',
        backgroundColor: Color(0xFFFFF3E0),
        appBarColor: Color(0xFF64B5F6),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFFFEB3B),
        clearButtonColor: Color(0xFFFFCDD2),
        equalsButtonColor: Color(0xFFFFC107),
      ),
      // 活力蓝主题
      const ThemeConfig(
        name: '活力蓝',
        backgroundColor: Color(0xFFE3F2FD),
        appBarColor: Color(0xFF1976D2),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFBBDEFB),
        clearButtonColor: Color(0xFFEF9A9A),
        equalsButtonColor: Color(0xFF90CAF9),
      ),
      // 森林绿主题
      const ThemeConfig(
        name: '森林绿',
        backgroundColor: Color(0xFFE8F5E9),
        appBarColor: Color(0xFF388E3C),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFA5D6A7),
        clearButtonColor: Color(0xFFEF9A9A),
        equalsButtonColor: Color(0xFF66BB6A),
      ),
      // 海洋蓝主题
      const ThemeConfig(
        name: '海洋蓝',
        backgroundColor: Color(0xFFE0F7FA),
        appBarColor: Color(0xFF0277BD),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFB2EBF2),
        clearButtonColor: Color(0xFFFF8A65),
        equalsButtonColor: Color(0xFF4DD0E1),
      ),
      // 樱花粉主题
      const ThemeConfig(
        name: '樱花粉',
        backgroundColor: Color(0xFFFFEBEE),
        appBarColor: Color(0xFFC2185B),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFF8BBD0),
        clearButtonColor: Color(0xFF81D4FA),
        equalsButtonColor: Color(0xFFEC407A),
      ),
      // 日落橙主题
      const ThemeConfig(
        name: '日落橙',
        backgroundColor: Color(0xFFFFF8E1),
        appBarColor: Color(0xFFF57C00),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFFFE0B2),
        clearButtonColor: Color(0xFF90CAF9),
        equalsButtonColor: Color(0xFFFFA726),
      ),
      // 紫罗兰主题
      const ThemeConfig(
        name: '紫罗兰',
        backgroundColor: Color(0xFFEDE7F6),
        appBarColor: Color(0xFF6A1B9A),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFD1C4E9),
        clearButtonColor: Color(0xFF80DEEA),
        equalsButtonColor: Color(0xFF9C27B0),
      ),
      // 柠檬绿主题
      const ThemeConfig(
        name: '柠檬绿',
        backgroundColor: Color(0xFFF1F8E9),
        appBarColor: Color(0xFF558B2F),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFDCEDC8),
        clearButtonColor: Color(0xFFE57373),
        equalsButtonColor: Color(0xFF8BC34A),
      ),
      // 梦幻紫主题
      const ThemeConfig(
        name: '梦幻粉',
        backgroundColor: Color(0xFFF8BBD0),
        appBarColor: Color(0xFFE91E63),
        numberButtonColor: Color(0xFFFFFFFF),
        operationButtonColor: Color(0xFFFCE4EC),
        clearButtonColor: Color(0xFF4DD0E1),
        equalsButtonColor: Color(0xFFF06292),
      ),
      // 科技蓝主题
      const ThemeConfig(
        name: '科技蓝',
        backgroundColor: Color(0xFF90CAF9),
        appBarColor: Color(0xFF01579B),
        numberButtonColor: Color(0xFF81D4FA),
        operationButtonColor: Color(0xFF29B6F6),
        clearButtonColor: Color(0xFFFFCC80),
        equalsButtonColor: Color(0xFF03A9F4),
      ),
      // 沙漠金主题
      const ThemeConfig(
        name: '沙漠金',
        backgroundColor: Color(0xFFF5F5DC),
        appBarColor: Color(0xFFD4AF37),
        numberButtonColor: Color(0xFFF5F5DC),
        operationButtonColor: Color(0xFFDEB887),
        clearButtonColor: Color(0xFFCD853F),
        equalsButtonColor: Color(0xFFB8860B),
      ),

    ];
  }

  // 获取字号选项
  static List<double> getFontSizes() {
    return [32.0, 40.0, 48.0, 56.0, 64.0];
  }

  // 辅助方法：使颜色变深
  static Color darkerColor(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl.withLightness(math.max(0, hsl.lightness - amount)).toColor();
  }

  // 辅助方法：使颜色变浅
  static Color lighterColor(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl.withLightness(math.min(1, hsl.lightness + amount)).toColor();
  }
}