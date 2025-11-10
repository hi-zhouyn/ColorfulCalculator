import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'calculator_logic.dart';
import 'theme_config.dart';
import 'components/calculator_keyboard.dart';
import 'components/calculator_display.dart';
import 'screens/history_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 设置初始主题数据
    final initialTheme = ThemeConfig.getThemes()[0];
    
    return MaterialApp(
      title: 'Colorful Calculator',
      theme: ThemeData(
        brightness: initialTheme.name == '深色主题' 
            ? Brightness.dark 
            : Brightness.light,
        primaryColor: initialTheme.appBarColor,
        appBarTheme: AppBarTheme(
          backgroundColor: initialTheme.appBarColor,
        ),
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

/// The private state class for CalculatorScreen.
class CalculatorScreenState extends State<CalculatorScreen> {

  // 使用模块化的计算器逻辑
  final CalculatorLogic _calculatorLogic = CalculatorLogic();
  
  // 状态变量
  int _themeIndex = 0;
  double _fontSize = 48;
  final List<double> _fontSizes = [40, 48, 56, 64];
  bool _vibrationEnabled = false; // 震动功能开关 (默认关闭)
  
  // 存储键
  static const String _themeIndexKey = 'calculator_theme_index';
  static const String _fontSizeKey = 'calculator_font_size';
  static const String _vibrationKey = 'calculator_vibration_enabled';
  static const String _historyKey = 'calculator_history';
  
  @override
  void initState() {
    super.initState();
    // 加载保存的设置
    _loadSettings();
  }
  
  // 加载设置
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
        
      if (mounted) {
        setState(() {
          _themeIndex = prefs.getInt(_themeIndexKey) ?? 0;
          _fontSize = prefs.getDouble(_fontSizeKey) ?? 40;
          _vibrationEnabled = prefs.getBool(_vibrationKey) ?? false;
          
          // 加载历史记录
          final List<String>? savedHistory = prefs.getStringList(_historyKey);
          if (savedHistory != null) {
            _calculatorLogic.loadHistory(savedHistory);
          }
        });
      }
    } catch (_) {
      // 静默处理加载设置时可能出现的错误
    }
  }
  
  // 保存设置
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
        
      await prefs.setInt(_themeIndexKey, _themeIndex);
      await prefs.setDouble(_fontSizeKey, _fontSize);
      await prefs.setBool(_vibrationKey, _vibrationEnabled);
      
      // 保存历史记录
      await prefs.setStringList(_historyKey, _calculatorLogic.getHistoryForStorage());
    } catch (_) {
      // 静默处理保存设置时可能出现的错误
    }
  }
  
  // 处理震动开关切换
  void _onVibrationToggle(bool value) {
    setState(() {
      _vibrationEnabled = value;
    });
    _saveSettings();
  }
  
  @override
  Widget build(BuildContext context) {
    final currentTheme = ThemeConfig.getThemes()[_themeIndex];
    
    return Scaffold(
      backgroundColor: currentTheme.backgroundColor,
      appBar: AppBar(
        // 移除背景色，使用透明背景
        backgroundColor: Colors.transparent,
        elevation: 0, // 移除阴影
        leading: Container(
          margin: const EdgeInsets.only(left: 16),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: currentTheme.name == '深色主题' 
                ? Colors.black.withOpacity(0.6)
                : Colors.black.withOpacity(0.4),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _navigateToSettings,
            color: currentTheme.name == '深色主题' 
                ? Colors.white
                : currentTheme.operationButtonColor,
            iconSize: 20,
            padding: EdgeInsets.zero,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: currentTheme.name == '深色主题' 
                ? Colors.black.withOpacity(0.6)
                : Colors.black.withOpacity(0.4),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.history),
              onPressed: _navigateToHistory,
              color: currentTheme.name == '深色主题' 
                  ? Colors.white
                  : currentTheme.operationButtonColor,
              iconSize: 20,
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
      body: SizedBox.expand(
        child: Column(
          children: [
            // 显示区域
            Expanded(
              flex: 1,
              child: CalculatorDisplay(
                expression: _calculatorLogic.expression,
                display: _calculatorLogic.display,
                currentTheme: currentTheme,
                fontSize: _fontSize,
              ),
            ),
            // 键盘区域
            Expanded(
              flex: 2,
              child: CalculatorKeyboard(
                onDigitPress: _onDigitPress,
                onOperationPress: _onOperationPress,
                onEqualsPress: _onEqualsPress,
                onClearPress: _onClearPress,
                onDeletePress: _onDeletePress,
                onNegativeSignPress: _onNegativeSignPress,
                onPercentagePress: _onPercentagePress,
                currentTheme: currentTheme,
                fontSize: _fontSize,
                vibrationEnabled: _vibrationEnabled,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // 处理数字按钮点击
  void _onDigitPress(String digit) {
    setState(() {
      _calculatorLogic.onDigitPress(digit);
    });
  }

  // 处理运算符按钮点击
  void _onOperationPress(String operation) {
    setState(() {
      _calculatorLogic.onOperationPress(operation);
    });
  }

  // 处理等号按钮点击
  void _onEqualsPress() {
    setState(() {
      _calculatorLogic.onEqualsPress();
    });
    // 保存历史记录
    _saveSettings();
  }

  // 处理清除按钮点击
  void _onClearPress() {
    setState(() {
      _calculatorLogic.onClearPress();
    });
  }

  // 处理删除按钮点击
  void _onDeletePress() {
    setState(() {
      _calculatorLogic.onDeletePress();
    });
  }
  
  // 处理负号按钮点击
  void _onNegativeSignPress() {
    setState(() {
      _calculatorLogic.onNegativeSignPress();
    });
  }
  
  // 处理百分比按钮点击
  void _onPercentagePress() {
    setState(() {
      _calculatorLogic.onPercentagePress();
    });
  }
  
  // 导航到历史记录页面
  void _navigateToHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryScreen(
          history: _calculatorLogic.history,
          currentTheme: ThemeConfig.getThemes()[_themeIndex],
          onHistoryUpdate: (newHistory) {
            setState(() {
              _calculatorLogic.loadHistory(newHistory);
            });
            _saveSettings();
          },
        ),
      ),
    );
  }
  
  // 导航到设置页面
  void _navigateToSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SettingsScreen(
          currentTheme: ThemeConfig.getThemes()[_themeIndex],
          currentFontSize: _fontSize,
          themes: ThemeConfig.getThemes(),
          fontSizes: _fontSizes,
          onThemeChange: _onThemeChange,
          onFontSizeChange: _onFontSizeChange,
          vibrationEnabled: _vibrationEnabled,
          onVibrationToggle: _onVibrationToggle,
        ),
      ),
    );
  }
  
  // 处理主题切换
  void _onThemeChange(ThemeConfig theme) {
    setState(() {
      _themeIndex = ThemeConfig.getThemes().indexOf(theme);
    });
    _saveSettings();
  }
  
  // 处理字号调整
  void _onFontSizeChange(double size) {
    setState(() {
      _fontSize = size;
    });
    _saveSettings();
  }
}
