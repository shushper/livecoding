import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:livecoding/tasks_repository.dart';

List<Map<String, dynamic>> tasks = [];
TextEditingController titleController = TextEditingController();
TextEditingController filterController = TextEditingController();
bool isLoading = false;

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoApp(), // No proper theming
    ),
  );
}

class TodoApp extends StatefulWidget {
  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  @override
  void initState() {
    super.initState();
  }

  Future<void> _load() async {
    setState(() {
      isLoading = true;
    });
    var loaded = await TasksRepository.getTasks();
    tasks = loaded.map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e)).toList();
    setState(() {});
    setState(() {
      isLoading = false;
    });
  }

  void _addTask() async {
    tasks.add({"title": titleController.text, "done": false, "createdAt": DateTime.now().toString()});
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty && !isLoading) {
      _load();
    }
    return Scaffold(
      appBar: AppBar(title: Text("TODO APP")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(13.7),
              child: TextField(
                controller: titleController,
                decoration: InputDecoration(hintText: "Type a new task (can be empty)"),
                onChanged: (_) {
                  setState(() {});
                },
              ),
            ),
            SizedBox(height: 7),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: tasks.length,
              itemBuilder: (c, i) {
                var t = tasks[i];
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10.5),
                  decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12, width: 0.7))),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: t["done"] == true,
                        onChanged: (value) {
                          setState(() {
                            t["done"] = value;
                          });
                        },
                      ),
                      Expanded(
                        child: Text(
                          t["title"] ?? "Untitled",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            decoration: t["done"] == true ? TextDecoration.lineThrough : TextDecoration.none,
                            fontSize: 16.2,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete_forever),
                        onPressed: () {
                          setState(() {
                            tasks.remove(t);
                          });
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: _addTask, child: Icon(Icons.add)),
    );
  }
}
