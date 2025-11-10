// 设置面板组件
import 'package:flutter/material.dart';
import '../theme_config.dart';

class SettingsPanel extends StatelessWidget {
  final ThemeConfig currentTheme;
  final double currentFontSize;
  final List<ThemeConfig> themes;
  final List<double> fontSizes;
  final ValueChanged<ThemeConfig> onThemeChange;
  final ValueChanged<double> onFontSizeChange;
  final VoidCallback onClose;

  const SettingsPanel({
    Key? key,
    required this.currentTheme,
    required this.currentFontSize,
    required this.themes,
    required this.fontSizes,
    required this.onThemeChange,
    required this.onFontSizeChange,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      width: MediaQuery.of(context).size.width * 0.8, // 占据80%宽度
      height: double.infinity,
      child: Container(
        decoration: BoxDecoration(
          color: currentTheme.backgroundColor,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: Offset(5, 0),
              ),
          ],
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            // 标题栏
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: currentTheme.appBarColor,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '设置',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    onPressed: onClose,
                    icon: const Icon(Icons.close),
                    color: Colors.white,
                  ),
                ],
              ),
            ),
            // 设置内容
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 主题设置
                    Text(
                      '主题选择',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    // 主题选择网格
                    GridView.builder(
                      shrinkWrap: true,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: themes.length,
                      itemBuilder: (context, index) {
                        final theme = themes[index];
                        final bool isSelected = theme.name == currentTheme.name;
                        return GestureDetector(
                          onTap: () => onThemeChange(theme),
                          child: Container(
                            decoration: BoxDecoration(
                              color: theme.numberButtonColor,
                              borderRadius: BorderRadius.circular(12.0),
                              border: isSelected
                                  ? Border.all(
                                      color: theme.operationButtonColor,
                                      width: 3.0,
                                    )
                                  : null,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.all(12.0),
                            alignment: Alignment.center,
                            child: Text(
                              theme.name,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                color: theme.name == '深色主题' ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24.0),
                    // 字号设置
                    Text(
                      '字号设置',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    // 字号滑块
                    Slider(
                      value: currentFontSize,
                      min: fontSizes.first,
                      max: fontSizes.last,
                      divisions: fontSizes.length - 1,
                      activeColor: currentTheme.operationButtonColor,
                      inactiveColor: currentTheme.name == '深色主题' ? Colors.grey[700] : Colors.grey[300],
                      onChanged: (value) {
                        // 找到最接近的预设字号
                        final closest = fontSizes.reduce((a, b) {
                          return (a - value).abs() < (b - value).abs() ? a : b;
                        });
                        onFontSizeChange(closest);
                      },
                    ),
                    const SizedBox(height: 8.0),
                    // 显示当前字号
                    Center(
                      child: Text(
                        '${currentFontSize.toInt()}pt',
                        style: TextStyle(
                          fontSize: 16,
                          color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}