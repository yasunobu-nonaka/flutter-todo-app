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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          // テキスト入力フィールド
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: '新しいToDoを入力してください',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTodoItem(), // Enterキーで追加
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTodoItem,
                  child: const Text('追加'),
                ),
              ],
            ),
          ),
          // ToDoリスト
          Expanded(
            child: ListView.builder(
              itemCount: _todoItems.length,
              itemBuilder: (context, index) {
                final todo = _todoItems[index];
                return Dismissible(
                  key: Key(todo.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20.0),
                    color: Colors.red,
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
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.isCompleted,
                      onChanged: (_) => _toggleTodo(todo.id),
                    ),
                    title: Text(
                      todo.text,
                      style: TextStyle(
                        decoration: todo.isCompleted 
                            ? TextDecoration.lineThrough 
                            : TextDecoration.none,
                        color: todo.isCompleted 
                            ? Colors.grey 
                            : null,
                      ),
                    ),
                    onTap: () => _toggleTodo(todo.id),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // テキストフィールドにフォーカスを当てる
          FocusScope.of(context).requestFocus(FocusNode());
          _textController.clear();
        },
        tooltip: 'Clear Input',
        child: const Icon(Icons.clear),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}
