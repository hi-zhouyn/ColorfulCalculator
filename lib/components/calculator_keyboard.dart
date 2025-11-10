// 计算器键盘组件
import 'package:flutter/material.dart';
import '../theme_config.dart';
import 'calculator_button.dart';
import 'package:vibration/vibration.dart';

class CalculatorKeyboard extends StatelessWidget {
  final ThemeConfig currentTheme;
  final double fontSize;
  final ValueChanged<String> onDigitPress;
  final ValueChanged<String> onOperationPress;
  final VoidCallback onEqualsPress;
  final VoidCallback onClearPress;
  final VoidCallback onDeletePress;
  final VoidCallback onNegativeSignPress;
  final VoidCallback onPercentagePress;
  final bool vibrationEnabled;

  const CalculatorKeyboard({
    Key? key,
    required this.currentTheme,
    required this.fontSize,
    required this.onDigitPress,
    required this.onOperationPress,
    required this.onEqualsPress,
    required this.onClearPress,
    required this.onDeletePress,
    required this.onNegativeSignPress,
    required this.onPercentagePress,
    required this.vibrationEnabled,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 使用Column替代GridView，避免嵌套滚动视图的布局问题
    // 获取安全区底部padding
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    
    return Container(
      color: currentTheme.backgroundColor,
      padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, bottomPadding > 0 ? 16.0 : 16.0),
      margin: EdgeInsets.only(bottom: bottomPadding > 0 ? bottomPadding : 0),
      child: Column(
        children: [
          // 第一行: C, %, ⌫, ÷
          _buildButtonRow(['C', '%', '⌫', '÷']),
          // 第二行: 7, 8, 9, ×
          _buildButtonRow(['7', '8', '9', '×']),
          // 第三行: 4, 5, 6, +
          _buildButtonRow(['4', '5', '6', '+']),
          // 第四行: 1, 2, 3, -
          _buildButtonRow(['1', '2', '3', '-']),
          // 第五行: 0, ., =(双倍宽度)
          _buildLastRow(),
        ],
      ),
    );
  }

  // 构建普通按钮行 - 调整为使用统一的Expanded保证按钮尺寸一致
  Widget _buildButtonRow(List<String> labels) {
    return Expanded(
      child: Row(
        children: labels.map((label) {
          if (label.isEmpty) return const SizedBox();
          return Expanded(
            child: _buildButton(label),
          );
        }).toList(),
      ),
    );
  }

  // 构建最后一行（包含+/-、0、.和=按钮）
  Widget _buildLastRow() {
    // 创建带震动效果的点击处理函数
    Future<void> handlePressWithVibration(VoidCallback callback) async {
      // 如果启用了震动且设备支持震动，触发震动
      if (vibrationEnabled) {
        try {
          // 检查设备是否支持震动
          final hasVibrator = await Vibration.hasVibrator() ?? false;
          if (hasVibrator) {
            // 减弱震动效果
            Vibration.vibrate(duration: 20);
          }
        } catch (_) {
          // 如果震动失败，忽略错误
        }
      }
      
      // 调用原始的点击处理函数
      callback();
    }

    return Expanded(
      child: Row(
        children: [
          // +/-按钮
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.0),
              ),
              child: MaterialButton(
                onPressed: () => handlePressWithVibration(onNegativeSignPress),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24.0),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ThemeConfig.lighterColor(currentTheme.numberButtonColor, 0.2),
                        currentTheme.numberButtonColor,
                        ThemeConfig.darkerColor(currentTheme.numberButtonColor, 0.2),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        offset: const Offset(2, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Text(
                    '+/-',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // 0按钮
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.0),
              ),
              child: MaterialButton(
                onPressed: () => handlePressWithVibration(() => onDigitPress('0')),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24.0),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ThemeConfig.lighterColor(currentTheme.numberButtonColor, 0.2),
                        currentTheme.numberButtonColor,
                        ThemeConfig.darkerColor(currentTheme.numberButtonColor, 0.2),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        offset: const Offset(2, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Text(
                    '0',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // .按钮
          Expanded(child: _buildButton('.')),
          // =按钮（正常宽度）
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.0),
                color: currentTheme.equalsButtonColor,
              ),
              child: MaterialButton(
                onPressed: () => handlePressWithVibration(onEqualsPress),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24.0),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ThemeConfig.lighterColor(currentTheme.equalsButtonColor, 0.2),
                        currentTheme.equalsButtonColor,
                        ThemeConfig.darkerColor(currentTheme.equalsButtonColor, 0.2),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        offset: const Offset(2, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Text(
                    '=',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 构建单个按钮
  Widget _buildButton(String label) {
    VoidCallback? onPress;
    Color? customColor;

    if ('0123456789.'.contains(label)) {
      onPress = () => onDigitPress(label);
    } else if ('+×÷'.contains(label)) {
      onPress = () => onOperationPress(label);
    } else if (label == '%') {
      onPress = () => onPercentagePress();
    } else if (label == '-') {
      // 减号按钮只处理减法运算
      onPress = () => onOperationPress('-');
    } else if (label == 'C') {
      onPress = onClearPress;
      customColor = currentTheme.clearButtonColor;
    } else if (label == '⌫') {
      onPress = onDeletePress;
      customColor = currentTheme.clearButtonColor;
    }

    return CalculatorButton(
        text: label,
        color: customColor,
        onPressed: onPress,
        currentTheme: currentTheme,
        vibrationEnabled: vibrationEnabled,
        fontSize: fontSize,
      );
  }
}