// 计算器显示区域组件
import 'package:flutter/material.dart';
import '../theme_config.dart';

class CalculatorDisplay extends StatelessWidget {
  final String expression;
  final String display;
  final ThemeConfig currentTheme;
  final double fontSize;

  const CalculatorDisplay({
    Key? key,
    required this.expression,
    required this.display,
    required this.currentTheme,
    required this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: currentTheme.backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 表达式显示行（支持多行显示）
          if (expression.isNotEmpty) ...[
            Container(
              constraints: BoxConstraints(maxHeight: fontSize * 3), // 设置最大高度，允许最多显示3行
              child: Text(
                expression,
                textAlign: TextAlign.right,
                overflow: TextOverflow.visible, // 允许文本溢出显示
                maxLines: 3, // 最多显示3行
                softWrap: true, // 允许自动换行
                style: TextStyle(
                  fontSize: fontSize * 0.5, // 表达式字体稍小
                  color: currentTheme.name == '深色主题' ? Colors.white70 : Colors.grey[700],
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            const SizedBox(height: 8.0), // 表达式和结果之间的间距
          ],
          // 结果显示行 - 支持自动调整字体大小
          LayoutBuilder(
            builder: (context, constraints) {
              // 计算合适的字体大小，确保文本能在一行内显示
              double calculateFontSize(String text, double maxWidth, double initialSize) {
                double currentSize = initialSize;
                final textPainter = TextPainter(
                  textDirection: TextDirection.ltr,
                  text: TextSpan(
                    text: text,
                    style: TextStyle(
                      fontSize: currentSize,
                      color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
                
                // 不断减小字体大小，直到文本宽度小于容器宽度或达到最小字体大小
                while (true) {
                  textPainter.layout();
                  if (textPainter.width <= maxWidth || currentSize <= 24) {
                    break;
                  }
                  currentSize -= 2;
                  textPainter.text = TextSpan(
                    text: text,
                    style: TextStyle(
                      fontSize: currentSize,
                      color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }
                return currentSize;
              }
              
              // 计算当前显示内容需要的字体大小
              final adjustedFontSize = calculateFontSize(display, constraints.maxWidth, fontSize);
              
              return Text(
                display,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: adjustedFontSize,
                  color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}