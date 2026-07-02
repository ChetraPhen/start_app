import 'package:flutter/material.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoHomeScreen(),
    );
  }
}

class TodoHomeScreen extends StatefulWidget {
  const TodoHomeScreen({super.key});

  @override
  State<TodoHomeScreen> createState() => _TodoHomeScreenState();
}

class _TodoHomeScreenState extends State<TodoHomeScreen> {
  // ១. បង្កើតលីសសម្រាប់ផ្ទុកកិច្ចការ (Todo List Data)
  final List<Map<String, dynamic>> _todoItems = [
    {'title': 'រៀន Flutter ជំពូកទី ១', 'isDone': false},
    {'title': 'ធ្វើកិច្ចការផ្ទាលសាលា', 'isDone': true},
  ];

  final TextEditingController _inputController = TextEditingController();

  // ២. មុខងារសម្រាប់ថែម Task ថ្មី
  void _addTodoItem(String task) {
    if (task.isNotEmpty) {
      setState(() {
        _todoItems.add({'title': task, 'isDone': false});
      });
      _inputController.clear(); // លុបអក្សរចេញពីប្រអប់វាយអក្សរវិញ
    }
  }

  // ៣. មុខងារសម្រាប់លុប Task
  void _deleteTodoItem(int index) {
    setState(() {
      _todoItems.removeAt(index);
    });
  }

  // ៤. មុខងារសម្រាប់គូសសញ្ញា ធ្វើរួច/មិនទាន់រួច
  void _toggleTodoItem(int index) {
    setState(() {
      _todoItems[index]['isDone'] = !_todoItems[index]['isDone'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('កម្មវិធីកត់ត្រាកិច្ចការ (Todo)'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // ផ្នែកខាងលើ៖ ប្រអប់សម្រាប់វាយបញ្ចូលកិច្ចការថ្មី
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    decoration: const InputDecoration(
                      labelText: 'តើអ្នកត្រូវធ្វើអ្វីខ្លះ?',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _addTodoItem(_inputController.text),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ),
          
          // ផ្នែកខាងក្រោម៖ បង្ហាញបញ្ជីកិច្ចការទាំងអស់
          Expanded(
            child: _todoItems.isEmpty
                ? const Center(child: Text('មិនទាន់មានកិច្ចការត្រូវធ្វើទេ!'))
                : ListView.builder(
                    itemCount: _todoItems.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                        child: ListTile(
                          leading: Checkbox(
                            value: _todoItems[index]['isDone'],
                            onChanged: (value) => _toggleTodoItem(index),
                          ),
                          title: Text(
                            _todoItems[index]['title'],
                            style: TextStyle(
                              decoration: _todoItems[index]['isDone']
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteTodoItem(index),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}