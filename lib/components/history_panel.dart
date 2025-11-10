// 历史记录面板组件
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme_config.dart';

class HistoryPanel extends StatelessWidget {
  final List<String> history;
  final ThemeConfig currentTheme;
  final VoidCallback onClose;
  final void Function(List<String> newHistory)? onHistoryUpdate;

  const HistoryPanel({
    Key? key,
    required this.history,
    required this.currentTheme,
    required this.onClose,
    this.onHistoryUpdate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      right: 0,
      width: MediaQuery.of(context).size.width * 0.8, // 占据80%宽度
      height: double.infinity,
      child: Container(
        decoration: BoxDecoration(
          color: currentTheme.backgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(-8, 0),
            ),
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomLeft: Radius.circular(20),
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
                  topLeft: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '历史记录',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      if (history.isNotEmpty && onHistoryUpdate != null) ...[
                        IconButton(
                        onPressed: () {
                          _showClearAllDialog(context);
                        },
                        icon: const Icon(Icons.delete_outline),
                        color: currentTheme.name == '深色主题' ? Colors.white : Colors.grey[600],
                        iconSize: 18,
                      ),
                      ],
                      IconButton(
                        onPressed: onClose,
                        icon: const Icon(Icons.close),
                        color: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // 历史记录列表
            Expanded(
              child: history.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.history_outlined,
                            size: 70,
                            color: currentTheme.name == '深色主题' ? Colors.white38 : Colors.black26,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            '暂无历史记录',
                            style: TextStyle(
                              fontSize: 17,
                              color: currentTheme.name == '深色主题' ? Colors.white54 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final String item = history[history.length - 1 - index]; // 反向显示
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                          margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                          decoration: BoxDecoration(
                            color: currentTheme.name == '深色主题'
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
                                    color: currentTheme.name == '深色主题' ? Colors.white : Colors.black87,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.copy, 
                                      size: 16,
                                      color: currentTheme.name == '深色主题' ? Colors.white54 : Colors.grey[600],
                                    ),
                                    onPressed: () {
                                      Clipboard.setData(ClipboardData(text: item));
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('已复制到剪贴板')),
                                      );
                                    },
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(minWidth: 32),
                                  ),
                                  if (onHistoryUpdate != null) ...[
                                    IconButton(
                                      icon: Icon(
                                        Icons.delete,
                                        size: 16,
                                        color: currentTheme.name == '深色主题' ? Colors.red.shade300 : Colors.red.shade500,
                                      ),
                                      onPressed: () {
                                        _deleteHistoryItem(index);
                                      },
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(minWidth: 32),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteHistoryItem(int index) {
    if (onHistoryUpdate != null) {
      List<String> newHistory = List.from(history);
      newHistory.removeAt(newHistory.length - 1 - index);
      onHistoryUpdate!(newHistory);
    }
  }

  void _showClearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: currentTheme.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        title: Text(
          '清空历史记录',
          style: TextStyle(
            color: currentTheme.name == '深色主题' ? Colors.white : Colors.black,
          ),
        ),
        content: Text(
          '确定要清空所有历史记录吗？',
          style: TextStyle(
            color: currentTheme.name == '深色主题' ? Colors.white70 : Colors.black.withOpacity(0.76),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              '取消',
              style: TextStyle(color: currentTheme.operationButtonColor),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (onHistoryUpdate != null) {
                onHistoryUpdate!([]);
              }
            },
            child: const Text(
              '确定',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}