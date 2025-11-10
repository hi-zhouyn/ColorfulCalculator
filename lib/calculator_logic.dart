// 计算器核心逻辑
class CalculatorLogic {
  String display = '0';
  String expression = '';
  double firstOperand = 0;
  String operation = '';
  bool waitingForSecondOperand = false;
  List<String> history = [];
  static const int maxHistoryLength = 20;

  // 清空历史记录
  void clearHistory() {
    history.clear();
  }

  // 删除单条历史记录
  void removeHistoryItem(int index) {
    if (index >= 0 && index < history.length) {
      history.removeAt(index);
    }
  }

  // 从持久化存储加载历史记录
  void loadHistory(List<String> savedHistory) {
    history = List.from(savedHistory);
  }

  // 获取历史记录用于持久化存储
  List<String> getHistoryForStorage() {
    return List.from(history);
  }

  void onDigitPress(String digit) {
    if (waitingForSecondOperand) {
      display = digit;
      waitingForSecondOperand = false;
    } else {
      // 防止输入多个小数点
      if (digit == '.') {
        // 如果已经包含小数点，则不执行任何操作
        if (display.contains('.')) {
          return;
        }
        // 如果显示的是'0'，则添加小数点变成'0.'
        if (display == '0') {
          display = '0.';
          return;
        }
      }
      display = display == '0' ? digit : display + digit;
    }
  }

  // 处理负号输入，在乘号和除号后面支持输入负号
  void onNegativeSignPress() {
    if (waitingForSecondOperand) {
      // 如果是在乘号或除号后面，可以直接输入负号作为第二个操作数的开头
      display = '-';
      waitingForSecondOperand = false;
    } else if (display == '0') {
      // 如果当前显示的是0，可以输入负号开始一个负数
      display = '-';
    } else if (display.startsWith('-')) {
      // 如果已经是负数，移除负号
      display = display.substring(1);
    } else {
      // 否则添加负号
      display = '-' + display;
    }
  }

  void onOperationPress(String operation) {
    if (this.operation.isNotEmpty) {
      // 如果已经有操作符，直接更新操作符，不进行计算
      this.operation = operation;
      String firstOperandText = firstOperand.truncateToDouble() == firstOperand 
          ? firstOperand.toStringAsFixed(0)
          : firstOperand.toString();
      expression = '$firstOperandText $operation'; // 更新表达式显示
      waitingForSecondOperand = true;
      return;
    }
    firstOperand = double.parse(display);
    this.operation = operation;
    // 显示整数时不显示.0
    String displayText = display.endsWith('.0') ? display.substring(0, display.length - 2) : display;
    expression = '$displayText $operation'; // 更新表达式显示
    waitingForSecondOperand = true;
  }
  
  void onPercentagePress() {
    double value = double.parse(display);
    // 将当前显示的值除以100
    display = (value / 100).toStringAsFixed(9).replaceAll(RegExp(r'\.?0*$'), '');
    
    // 如果在等待第二个操作数，更新firstOperand
    if (waitingForSecondOperand && operation.isNotEmpty) {
      firstOperand = double.parse(display);
      String firstOperandText = firstOperand.truncateToDouble() == firstOperand 
          ? firstOperand.toStringAsFixed(0)
          : firstOperand.toString();
      expression = '$firstOperandText $operation';
    }
  }

  void onEqualsPress() {
    if (operation.isNotEmpty) {
      calculate();
    }
  }

  void calculate() {
    final double secondOperand = double.parse(display);
    double result = 0;
    
    // 显示整数时不显示.0
    String firstOperandText = firstOperand.truncateToDouble() == firstOperand 
        ? firstOperand.toStringAsFixed(0)
        : firstOperand.toString();
    String secondOperandText = secondOperand.truncateToDouble() == secondOperand 
        ? secondOperand.toStringAsFixed(0)
        : secondOperand.toString();
    
    String expression = '$firstOperandText $operation $secondOperandText = ';

    switch (operation) {
      case '+':
        result = firstOperand + secondOperand;
        break;
      case '-':
        result = firstOperand - secondOperand;
        break;
      case '×':
        result = firstOperand * secondOperand;
        break;
      case '÷':
        if (secondOperand != 0) {
          result = firstOperand / secondOperand;
        } else {
          display = 'Error';
          operation = '';
          waitingForSecondOperand = true;
          return;
        }
        break;
      case '%':
        // 百分比运算 - 将数字除以100
        result = (firstOperand / 100) * (secondOperand / 100);
        break;
    }

    // 修复计算结果的格式化
    display = result.truncateToDouble() == result 
        ? result.toStringAsFixed(0)
        : result.toStringAsFixed(9).replaceAll(RegExp(r'\.?0*$'), '');
    
    this.expression = '$expression$display'; // 完成表达式
    history.add(this.expression);
    
    // 限制历史记录数量为最多20条
    if (history.length > maxHistoryLength) {
      history.removeAt(0);
    }
    
    operation = '';
    waitingForSecondOperand = true;
  }

  void onClearPress() {
    display = '0';
    expression = '';
    firstOperand = 0;
    operation = '';
    waitingForSecondOperand = false;
  }

  // 删除按钮功能
  void onDeletePress() {
    // 如果是错误状态，直接清除
    if (display == 'Error') {
      display = '0';
      waitingForSecondOperand = false;
      return;
    }

    // 如果正在等待第二个操作数，不执行删除
    if (waitingForSecondOperand) {
      return;
    }

    // 删除最后一个字符
    if (display.length > 1) {
      display = display.substring(0, display.length - 1);
    } else {
      // 如果只剩下一个字符，设置为0
      display = '0';
    }
  }
}