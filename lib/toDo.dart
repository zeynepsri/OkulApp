import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ToDoPage extends StatefulWidget {
  const ToDoPage({Key? key}) : super(key: key);

  @override
  _TodoState createState() => _TodoState();
}

class _TodoState extends State<ToDoPage> {
  List<Map<String, String>> tasks = [];

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? savedList = pref.getString('tasks');
    if (savedList != null) {
      setState(() {
        tasks = List<Map<String, String>>.from(json.decode(savedList));
      });
    }
  }

  Future<void> _addNewTask(String title, String deadline) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    tasks.add({"title": title, "deadline": deadline});
    await pref.setString('tasks', json.encode(tasks));
    setState(() {});
  }

  Future<void> _deleteTask(int index) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    tasks.removeAt(index);
    await pref.setString('tasks', json.encode(tasks));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController titleController = TextEditingController();
    TextEditingController deadlineController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text('To Do List' ,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.indigo ,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Görev Başlığı',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: deadlineController,
              decoration: const InputDecoration(
                labelText: 'Son Tarih',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty && deadlineController.text.isNotEmpty) {
                  _addNewTask(titleController.text, deadlineController.text);
                  titleController.clear();
                  deadlineController.clear();
                }
              },
              child: const Text('Ekle'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(tasks[index]['title'] ?? ''),
                      subtitle: Text(tasks[index]['deadline'] ?? ''),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteTask(index),
                      ),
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
}

