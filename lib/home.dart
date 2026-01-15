import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/logic/addTodo_cubit.dart';
import 'package:todo/logic/add_todo_model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TODO'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: controller,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.pink, width: 2),
                ),
                hint: Text(
                  "Enter Your Task",
                  style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
                ),
                label: Text("Task", style: TextStyle(color: Colors.pink)),
                suffixIcon: IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () => {
                    context.read<AddtodoCubit>().addtodo(
                      controller.text.trim(),
                    ),
                  },
                ),
                focusColor: Colors.blue,
                fillColor: Colors.blue,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 30),

            Expanded(
              child: BlocBuilder<AddtodoCubit, List<AddTodoModel>>(
                builder: (context, todos) {
                  return ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: () {
                            context.read<AddtodoCubit>().removeTodo(index);
                          },
                        ),
                        title: Text(todos[index].name),
                        subtitle: Text(todos[index].now.toString()),
                        
                      );
                    },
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
