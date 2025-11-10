import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme_config.dart';

class HistoryScreen extends StatefulWidget {
  final List<String> history;
  final ThemeConfig currentTheme;
  final void Function(List<String> newHistory)? onHistoryUpdate;

  const HistoryScreen({
    Key? key,
    required this.history,
    required this.currentTheme,
    this.onHistoryUpdate,
  }) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late List<String> history;
  final GlobalKey<AnimatedListState> _animatedListKey = GlobalKey<AnimatedListState>();

  @override
  void initState() {
    super.initState();
    history = List.from(widget.history);
  }

  @override
  void didUpdateWidget(covariant HistoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.history != widget.history) {
      setState(() {
        history = List.from(widget.history);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.currentTheme.backgroundColor, // 使用主题背景色
      appBar: AppBar(
        title: const Text('历史记录'),
        backgroundColor: widget.currentTheme.appBarColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (history.isNotEmpty) ...[
            IconButton(
              icon: const Icon(Icons.delete_outline),
              color: Colors.white,
              onPressed: () {
                _showClearAllDialog(context);
              },
            )
          ],
        ],
      ),
      body: history.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history_outlined,
                    size: 80,
                    color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black26,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '暂无历史记录',
                    style: TextStyle(
                      fontSize: 18,
                      color: widget.currentTheme.name == '深色主题' ? Colors.white54 : Colors.black54,
                    ),
                  ),
                ],
              ),
            )
          : AnimatedList(
              key: _animatedListKey,
              padding: const EdgeInsets.symmetric(vertical: 16),
              initialItemCount: history.length,
              itemBuilder: (context, index, animation) {
                final String item = history[history.length - 1 - index]; // 反向显示
                return SizeTransition(
                  sizeFactor: animation,
                  child: FadeTransition(
                    opacity: animation,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                      decoration: BoxDecoration(
                        color: widget.currentTheme.name == '深色主题'
                            ? Colors.grey[800]?.withOpacity(0.8)
                            : Colors.grey[50],
                        borderRadius: BorderRadius.circular(12.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black87,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.copy, 
                                  size: 16,
                                  color: widget.currentTheme.name == '深色主题' ? Colors.white54 : Colors.grey[600],
                                ),
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: item));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Center(
                                        child: Text(
                                          '已复制到剪贴板',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                                          ),
                                        ),
                                      ),
                                      duration: const Duration(seconds: 2),
                                      backgroundColor: widget.currentTheme.name == '深色主题' ? Colors.grey[800] : Colors.grey[200],
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  );
                                },
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 32),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.delete, 
                                  size: 16,
                                  color: widget.currentTheme.name == '深色主题' ? Colors.red.shade300 : Colors.red.shade500,
                                ),
                                onPressed: () {
                                  _deleteHistoryItem(index, context);
                                },
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 32),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  void _deleteHistoryItem(int index, BuildContext context) {
    final int actualIndex = history.length - 1 - index; // 获取实际的索引位置
    final String removedItem = history[actualIndex];
    
    // 先从数据源中移除项目
    setState(() {
      history.removeAt(actualIndex);
    });
    
    // 从AnimatedList中移除项目并添加动画
    if (_animatedListKey.currentState != null) {
      _animatedListKey.currentState!.removeItem(
        index, 
        (context, animation) => SizeTransition(
          sizeFactor: animation,
          child: FadeTransition(
            opacity: animation,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
              margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
              decoration: BoxDecoration(
                color: widget.currentTheme.name == '深色主题'
                    ? Colors.grey[800]?.withOpacity(0.8)
                    : Colors.grey[50],
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                removedItem, // 使用预先保存的项目文本
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black87,
                ),
              ),
            ),
          ),
        ), 
        duration: const Duration(milliseconds: 300),
      );
    }
    
    // 通过回调函数通知父组件更新历史记录
    if (widget.onHistoryUpdate != null) {
      widget.onHistoryUpdate!(List.from(history));
    }
    
    // 显示删除成功的提示信息
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Center(
          child: Text(
            '已删除',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black,
            ),
          ),
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: widget.currentTheme.name == '深色主题' ? Colors.grey[800] : Colors.grey[200],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }

  void _showClearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        elevation: 8.0,
        backgroundColor: widget.currentTheme.backgroundColor,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 图标
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.currentTheme.name == '深色主题' 
                      ? Colors.red.shade900.withOpacity(0.3)
                      : Colors.red.shade50,
                ),
                child: Icon(
                  Icons.delete_outline,
                  size: 36,
                  color: widget.currentTheme.name == '深色主题' ? Colors.red.shade300 : Colors.red.shade500,
                ),
              ),
              const SizedBox(height: 20),
              // 标题
              Text(
                '清空历史记录',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.currentTheme.name == '深色主题' ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              // 内容
              Text(
                '确定要清空所有历史记录吗？',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: widget.currentTheme.name == '深色主题' ? Colors.white70 : Colors.black.withOpacity(0.76),
                ),
              ),
              const SizedBox(height: 24),
              // 按钮区域
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        side: BorderSide(
                          color: widget.currentTheme.name == '深色主题' ? Colors.grey[600]! : Colors.grey[300]!,
                        ),
                      ),
                      child: Text(
                        '取消',
                        style: TextStyle(
                          fontSize: 16,
                          color: widget.currentTheme.equalsButtonColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // 先更新本地状态
                        setState(() {
                          history.clear();
                        });
                        // 然后通知父组件
                        if (widget.onHistoryUpdate != null) {
                          widget.onHistoryUpdate!([]);
                        }
                        // 关闭对话框
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade500,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      child: const Text(
                        '确定',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}