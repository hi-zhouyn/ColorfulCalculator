// 计算器按钮组件
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

// 确保在 pubspec.yaml 中添加 vibration 依赖
// vibration: ^1.7.6 或更新版本
import '../theme_config.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final Color? color;
  final VoidCallback? onPressed;
  final int flex;
  final ThemeConfig currentTheme;
  final bool vibrationEnabled;
  final double fontSize;

  const CalculatorButton({
    Key? key,
    required this.text,
    this.color,
    this.onPressed,
    this.flex = 1,
    required this.currentTheme,
    required this.vibrationEnabled,
    required this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 确定按钮颜色
    Color buttonColor;
    if (color != null) {
      buttonColor = color!;
    } else if (text == 'C') {
      buttonColor = currentTheme.clearButtonColor;
    } else if ('+-×÷%'.contains(text)) {
      buttonColor = currentTheme.operationButtonColor;
    } else if (text == '=') {
      buttonColor = currentTheme.equalsButtonColor;
    } else {
      buttonColor = currentTheme.numberButtonColor;
    }

    bool isNumberButton = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '.'].contains(text);
    bool isOperationButton = ['+', '-', '×', '÷', '%'].contains(text);
    bool isEqualsButton = text == '=';
    bool isClearButton = text == 'C';

    // 定义基础按钮样式 - 移除高光效果
    BoxDecoration baseDecoration = BoxDecoration(
      color: buttonColor,
      borderRadius: BorderRadius.circular(24.0), // 更大的圆角增加真实感
      boxShadow: [
        BoxShadow(
          color: ThemeConfig.darkerColor(buttonColor, 0.3), // 更深的阴影
          offset: const Offset(0, 0), // 无偏移
          blurRadius: 6, // 更强的模糊效果
        ),
      ],
    );

    // 深色主题的特殊样式 - 移除高光效果
    BoxDecoration darkThemeDecoration = BoxDecoration(
      color: buttonColor,
      borderRadius: BorderRadius.circular(24.0),
      boxShadow: [
              // 所有按钮的阴影都跟随按钮颜色来适配
              BoxShadow(
                color: ThemeConfig.darkerColor(buttonColor, 0.4),
                offset: const Offset(0, 0), // 无偏移
                blurRadius: 5,
              ),
            ],
      // 为深色主题添加简单的渐变效果
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          buttonColor,
          ThemeConfig.darkerColor(buttonColor, 0.15)
        ],
        stops: const [0.05, 0.95],
      ),
    );

    // 浅色主题添加渐变和边框 - 移除高光效果
    BoxDecoration lightThemeDecoration = BoxDecoration(
      borderRadius: BorderRadius.circular(24.0),
      boxShadow: [
        BoxShadow(
          color: ThemeConfig.darkerColor(buttonColor, 0.3),
          offset: const Offset(0, 0), // 无偏移
          blurRadius: 6,
        ),
      ],
      // 添加简单的渐变效果
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          buttonColor,
          ThemeConfig.darkerColor(buttonColor, 0.15)
        ],
        stops: const [0.05, 0.95],
      ),
      // 添加细微的边框增强轮廓感
      border: Border.all(
        color: ThemeConfig.lighterColor(buttonColor, 0.5),
          width: 1.0,
      ),
    );

    // 根据主题选择装饰
    BoxDecoration buttonDecoration = currentTheme.name == '深色主题'
        ? darkThemeDecoration
        : lightThemeDecoration;

    Color textColor;
    if (currentTheme.name == '深色主题') {
      textColor = Colors.white;
    } else {
      textColor = isNumberButton || isClearButton ? Colors.black : Colors.white;
    }

    // 简单的点击处理函数
    // 创建带震动效果的点击处理函数
    void handlePress() async {
      // 如果启用了震动且设备支持震动，触发震动
      if (vibrationEnabled) {
        try {
          // 检查设备是否支持震动
          final hasVibrator = await Vibration.hasVibrator() ?? false;
          if (hasVibrator) {
            // 减弱震动效果 - 使用pattern参数创建更柔和的震动
            // 对于Android设备，我们使用一个较短且强度较低的震动模式
            // 对于iOS设备，duration参数会影响震动感觉
            Vibration.vibrate(duration: 5);
          }
        } catch (e) {
          // 如果震动失败，忽略错误
          print('震动功能失败: $e');
        }
      }
      
      // 调用原始的点击处理函数
      onPressed?.call();
    }

    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: AspectRatio(
        aspectRatio: 1, // 确保按钮是正方形
        child: MaterialButton(
          onPressed: onPressed != null ? handlePress : null,
          padding: EdgeInsets.zero,
          elevation: 8,
          highlightElevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
          ),
          splashColor: Colors.white.withOpacity(0.3),
          highlightColor: Colors.white.withOpacity(0.2),
          child: Container(
            decoration: buttonDecoration,
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(
                fontSize: fontSize * 0.6, // 使用传入的fontSize的0.6倍作为按钮字号
                fontWeight: FontWeight.bold,
                color: textColor,
                // 添加细微的文字阴影增强可读性
                shadows: currentTheme.name == '深色主题' && !isNumberButton
                    ? [
                        const Shadow(
                          color: Colors.black26,
                          offset: Offset(1, 1),
                          blurRadius: 1,
                        ),
                      ]
                    : [],
              ),
            ),
          ),
        ),
      ),
    );
  }
}