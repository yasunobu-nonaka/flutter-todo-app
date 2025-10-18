import 'package:flutter/material.dart';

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
  final List<String> _todoItems = [
    'Flutterの基礎を学ぶ',
    'ToDoアプリを作成する',
    'UIデザインを改善する',
    'データベースを追加する',
  ];
  
  // テキスト入力用のコントローラー
  final TextEditingController _textController = TextEditingController();

  // 新しいToDoアイテムを追加するメソッド
  void _addTodoItem() {
    setState(() {
      if (_textController.text.isNotEmpty) {
        _todoItems.add(_textController.text);
        _textController.clear(); // テキストフィールドをクリア
      }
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
                return ListTile(
                  leading: const Icon(Icons.radio_button_unchecked),
                  title: Text(_todoItems[index]),
                  onTap: () {
                    // 後でタップ機能を追加します
                  },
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
