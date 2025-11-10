import 'package:flutter/material.dart';
import '../theme_config.dart';

class SettingsScreen extends StatefulWidget {
  final ThemeConfig currentTheme;
  final double currentFontSize;
  final List<ThemeConfig> themes;
  final List<double> fontSizes;
  final ValueChanged<ThemeConfig> onThemeChange;
  final ValueChanged<double> onFontSizeChange;
  final bool vibrationEnabled;
  final ValueChanged<bool> onVibrationToggle;

  const SettingsScreen({
    Key? key,
    required this.currentTheme,
    required this.currentFontSize,
    required this.themes,
    required this.fontSizes,
    required this.onThemeChange,
    required this.onFontSizeChange,
    required this.vibrationEnabled,
    required this.onVibrationToggle,
  }) : super(key: key);

  @override
  SettingsScreenState createState() => SettingsScreenState();
}

/// The state class for SettingsScreen.
class SettingsScreenState extends State<SettingsScreen> {

  late bool _vibrationEnabled;
  late double _currentFontSize;

  @override
  void initState() {
    super.initState();
    // 初始化内部状态
    _vibrationEnabled = widget.vibrationEnabled;
    _currentFontSize = widget.currentFontSize;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.currentTheme.backgroundColor, // 跟随主题的背景色
      appBar: AppBar(
        title: const Text('设置'),
        backgroundColor: widget.currentTheme.appBarColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        // 确保滚动视图占满整个屏幕
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:
          [
            // 主题设置
            Text(
              '主题选择',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 12.0),
            // 主题选择网格
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(), // 禁用滑动
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: widget.themes.length,
              itemBuilder: (context, index) {
                final theme = widget.themes[index];
                final bool isSelected = theme.name == widget.currentTheme.name;
                return GestureDetector(
                  onTap: () {
                    // 点击时应用主题并返回
                    widget.onThemeChange(theme);
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.backgroundColor, // 使用主题的背景色而不是按钮颜色
                      borderRadius: BorderRadius.circular(12.0),
                      border: isSelected
                          ? Border.all(
                              color: theme.operationButtonColor,
                              width: 4.0, // 增加边框宽度使选中效果更明显
                            )
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: isSelected ? theme.operationButtonColor.withOpacity(0.3) : Colors.black.withOpacity(0.1),
                          blurRadius: isSelected ? 8 : 4, // 选中时阴影更大
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(12.0),
                    alignment: Alignment.center,
                    child: Stack(
                      // 移除居中对齐，使用默认的左上角对齐以确保Positioned正常工作
                      children: [
                        // 添加Center组件确保文本居中显示
                        Center(
                          child: Text(
                            theme.name,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              color: theme.name == '深色主题' ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                        // 选中时显示对勾图标，增强视觉效果
                        if (isSelected)
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Icon(
                              Icons.check_circle,
                              color: theme.operationButtonColor,
                              size: 20,
                            ),
                          ),
                      ],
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
                color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 12.0),
            // 字号滑块
            Slider(
              value: _currentFontSize,
              min: widget.fontSizes.first,
              max: widget.fontSizes.last,
              divisions: widget.fontSizes.length - 1,
              activeColor: widget.currentTheme.operationButtonColor,
              inactiveColor: widget.currentTheme.name == '深色主题' ? Colors.grey[700] : Colors.grey[300],
              onChanged: (value) {
                // 找到最接近的预设字号
                final closest = widget.fontSizes.reduce((a, b) {
                  return (a - value).abs() < (b - value).abs() ? a : b;
                });
                // 更新内部状态并调用回调
                setState(() {
                  _currentFontSize = closest;
                });
                widget.onFontSizeChange(closest);
              },
            ),
            
            const SizedBox(height: 24.0),
            // 震动设置
            Text(
              '震动设置',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 12.0),
            
            // 震动开关
            SwitchListTile(
              title: Text(
                '启用点击震动',
                style: TextStyle(
                  fontSize: 16,
                  color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                ),
              ),
              value: _vibrationEnabled,
              onChanged: (value) {
                // 更新内部状态并调用回调
                setState(() {
                  _vibrationEnabled = value;
                });
                widget.onVibrationToggle(value);
              },
              activeColor: widget.currentTheme.operationButtonColor,
              inactiveTrackColor: widget.currentTheme.name == '深色主题' ? Colors.grey[700] : Colors.grey[300],
            ),
            
            // 添加额外空间，确保内容可以完全滚动
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}