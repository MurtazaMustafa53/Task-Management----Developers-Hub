import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:taskmanagement/Controller/ListController.dart';
import 'package:taskmanagement/Model/Custombutton.dart';
import 'package:taskmanagement/Model/Customtextformfield.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final Listcontroller _listcontroller = Listcontroller();
  final TextEditingController _inputController = TextEditingController();
  bool check = false;

  List<String> _tasks = [];

  void loadlistvalue() async {
    List<String> _savedtasks = await _listcontroller.loadTasks();
    setState(() {
      _tasks = _savedtasks;
    });
  }

  void addtask() {
    String text = _inputController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _tasks.add('TODO:$text');
      });
      _listcontroller.saveTasks(_tasks);
      _inputController.clear();
    }
  }

  void deletetasks(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
    _listcontroller.saveTasks(_tasks);
  }

  void togglecheck(int index) {
    String currenttask = _tasks[index];
    setState(() {
      
    if (currenttask.startsWith('DONE:')) {
      _tasks[index] = currenttask.replaceFirst('DONE:', 'TODO:');
    } else if (currenttask.startsWith('TODO:')) {
      _tasks[index] = currenttask.replaceFirst('TODO:', 'DONE:');
    } else {
      _tasks[index] = "DONE:$currenttask";
    }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadlistvalue();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tasks", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Customtextformfeild(
                    controller: _inputController,
                    hint: "Enter a new Task.....",
                    label: "",
                  ),
                ),
                SizedBox(width: 10),
                Custombutton(
                  onTap: () {
                    addtask();
                  },
                  title: "Add",
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: _tasks.isEmpty
                  ? Center(child: Text("No tasks Added Yet"))
                  : ListView.builder(
                      itemCount: _tasks.length,
                      itemBuilder: (context, index) {
                        String rawtask = _tasks[index];

                        bool isCompleted = rawtask.startsWith('DONE:');

                        String displayText = rawtask
                            .replaceFirst('DONE:', '')
                            .replaceFirst('TODO:', '');
                        return Card(
                          elevation: 2,
                          margin: EdgeInsets.symmetric(vertical: 5),
                          child: ListTile(
                            title: Text(
                              displayText,
                              style: TextStyle(
                                decoration: isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                    color: isCompleted?Colors.grey:Colors.black87
                              ),
                            ),
                            trailing: IconButton(
                              onPressed: () => deletetasks(index),
                              icon: Icon(Icons.delete),
                            ),
                            leading: Checkbox(
                              value: isCompleted,
                              onChanged: (bool? value) {
                                togglecheck(index);
                              },
                              activeColor: Colors.lightGreen,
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
