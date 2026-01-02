import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app/database/todo_database.dart';
import 'package:to_do_app/splash_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       home: SplashScreen(),
       title: 'To-Do App',
       debugShowCheckedModeBanner: false,
     );
  }
}

class TodoHomePage extends StatefulWidget{
  @override
  State<TodoHomePage> createState() {
    return _TodoHomePageState();
  }
}

class _TodoHomePageState extends State<TodoHomePage>{

  List<Map<String, dynamic>> _tasks = [];
  TextEditingController _taskController = TextEditingController();

  @override
  void initState(){
    super.initState();
    _loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[500],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Todo List App'),
        centerTitle: true,
      ),



      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _taskController,
              decoration: InputDecoration(
                labelText: 'Enter Your Task'

              ),
          ),
            SizedBox(height: 10,),

            ElevatedButton(onPressed: (){
               _addTask();
            },
                child: Text('Add Task'),
            ),

            Expanded(

                child: _tasks.isEmpty ? Center(
                  child: Text('No Task yet. (add a new task)', textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                  ),
                )
                : ListView.builder(
                  itemCount: _tasks.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        leading: Checkbox(
                          value: _tasks[index]['isDone'] == 1,
                          onChanged: (value) async {
                            int newValue = value! ? 1 : 0;
                            await TodoDatabase.instance.updateTaskStatus(
                              _tasks[index]['id'],
                              newValue,
                            );
                            _loadTasks();
                          },
                        ),



                        title: Text(
                          _tasks[index]['title'],
                        style: TextStyle(
                          decoration: _tasks[index]['isDone'] == 1 ? TextDecoration.lineThrough : TextDecoration.none,
                          color: _tasks[index]['isDone'] == 1 ? Colors.grey : Colors.black,
                        ),
                        ),

                        trailing: IconButton(
                            onPressed: () async{
                             await TodoDatabase.instance.deleteTask(
                               _tasks[index]['id'],
                             );
                             _loadTasks();
                            }, icon: Icon(Icons.delete, color: Colors.red,),
                        ),
                      ),


                    );
                  }
                ),
            ),
          ],
        ),
      ),
    );
  }
  void _addTask() async{
   if(_taskController.text.isEmpty) return;

    await TodoDatabase.instance.insertTask(
      _taskController.text,
        false,
    );
    _taskController.clear();
    _loadTasks();
  }

  void _loadTasks() async{
    final data = await TodoDatabase.instance.getTask();

    setState(() {
      _tasks = data;
    });
  }
}