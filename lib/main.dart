import 'package:flutter/material.dart';

// Todoモデルクラス
class Todo {
  final String id;
  final String text;
  bool isCompleted;

  Todo({
    required this.id,
    required this.text,
    this.isCompleted = false,
  });
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
          ),
        ),
      ),
      home: const MyHomePage(title: 'ToDo List'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // ToDoアイテムのリスト
  final List<Todo> _todoItems = [
    Todo(id: '1', text: 'Flutterの基礎を学ぶ'),
    Todo(id: '2', text: 'ToDoアプリを作成する'),
    Todo(id: '3', text: 'UIデザインを改善する'),
    Todo(id: '4', text: 'データベースを追加する'),
  ];
  
  // テキスト入力用のコントローラー
  final TextEditingController _textController = TextEditingController();

  // 新しいToDoアイテムを追加するメソッド
  void _addTodoItem() {
    setState(() {
      if (_textController.text.isNotEmpty) {
        final newTodo = Todo(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: _textController.text,
        );
        _todoItems.add(newTodo);
        _textController.clear(); // テキストフィールドをクリア
      }
    });
  }

  // ToDoアイテムの完了状態を切り替えるメソッド
  void _toggleTodo(String id) {
    setState(() {
      final todoIndex = _todoItems.indexWhere((todo) => todo.id == id);
      if (todoIndex != -1) {
        _todoItems[todoIndex].isCompleted = !_todoItems[todoIndex].isCompleted;
      }
    });
  }

  // ToDoアイテムを削除するメソッド
  void _deleteTodo(String id) {
    setState(() {
      _todoItems.removeWhere((todo) => todo.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = _todoItems.where((todo) => todo.isCompleted).length;
    final totalCount = _todoItems.length;
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: Column(
          children: [
            Text(
              widget.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              '$completedCount / $totalCount 完了',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // テキスト入力フィールド
          Container(
            margin: const EdgeInsets.all(16.0),
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(
                      hintText: '新しいToDoを入力してください',
                      hintStyle: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                      prefixIcon: Icon(
                        Icons.add_task,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onSubmitted: (_) => _addTodoItem(), // Enterキーで追加
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: _addTodoItem,
                  icon: const Icon(Icons.add),
                  label: const Text('追加'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // ToDoリスト
          Expanded(
            child: _todoItems.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.task_alt,
                          size: 80,
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'ToDoがありません',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '上の入力フィールドから新しいToDoを追加してください',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _todoItems.length,
                    itemBuilder: (context, index) {
                      final todo = _todoItems[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Dismissible(
                          key: Key(todo.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          confirmDismiss: (direction) async {
                            // 削除確認ダイアログを表示
                            return await showDialog<bool>(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text('削除確認'),
                                  content: Text('「${todo.text}」を削除しますか？'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(false),
                                      child: const Text('キャンセル'),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(true),
                                      child: const Text('削除'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          onDismissed: (direction) {
                            _deleteTodo(todo.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('「${todo.text}」を削除しました'),
                                action: SnackBarAction(
                                  label: '元に戻す',
                                  onPressed: () {
                                    setState(() {
                                      _todoItems.insert(index, todo);
                                    });
                                  },
                                ),
                              ),
                            );
                          },
                          child: Card(
                            child: ListTile(
                              leading: Checkbox(
                                value: todo.isCompleted,
                                onChanged: (_) => _toggleTodo(todo.id),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              title: Text(
                                todo.text,
                                style: TextStyle(
                                  decoration: todo.isCompleted 
                                      ? TextDecoration.lineThrough 
                                      : TextDecoration.none,
                                  color: todo.isCompleted 
                                      ? Theme.of(context).colorScheme.onSurface.withOpacity(0.6)
                                      : null,
                                  fontWeight: todo.isCompleted 
                                      ? FontWeight.normal 
                                      : FontWeight.w500,
                                ),
                              ),
                              onTap: () => _toggleTodo(todo.id),
                              trailing: todo.isCompleted
                                  ? Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                      size: 20,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // テキストフィールドにフォーカスを当てる
          FocusScope.of(context).requestFocus(FocusNode());
          _textController.clear();
        },
        tooltip: 'Clear Input',
        icon: const Icon(Icons.clear_all),
        label: const Text('クリア'),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        foregroundColor: Theme.of(context).colorScheme.onSecondary,
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}
