import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mock_data/mock_data.dart';

import '../routes/route_param.dart';
import '../routes/routes.dart';
import '../common/alert_dialog.dart';
import '../model/todo.dart';
import '../model/todo_list.dart';
import 'todo_item.dart';

class TodoList extends StatefulWidget {
  TodoList({Key? key}) : super(key: key);

  @override
  _TodoListState createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  late TodoListModel _todoList;

  List<Todo> _genTodoList(int length) {
    var ps = [
      Priority.Unspecific,
      Priority.Low,
      Priority.Medium,
      Priority.High,
    ];
    return List.generate(length, (index) {
      var date = mockDate(DateTime(2025, 1, 1));
      var startTime = date.add(Duration(hours: mockInteger(1, 9)));
      var endTime = startTime.add(Duration(hours: mockInteger(1, 9)));
      return Todo(
        title: "${mockName()} - ${mockString()}",
        priority: ps[mockInteger(0, ps.length - 1)],
        desc: mockString(),
        date: date,
        startTime: TimeOfDay.fromDateTime(startTime),
        endTime: TimeOfDay.fromDateTime(endTime),
        isFinished: mockBool(),
        isStar: mockBool(),
      );
    });
  }

  bool mockBool() {
    return mockInteger(0, 1) > 0;
  }

  @override
  void initState() {
    super.initState();
    _todoList = TodoListModel(_genTodoList(100));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('清单')),
      body: Container(
        padding: EdgeInsets.all(10.w),
        child: ListView.builder(
          itemBuilder: (context, index) {
            var todo = _todoList.list[index];
            return TodoItem(
              todo: todo,
              onTap: (Todo todo) async {
                await Navigator.pushNamed(
                  context,
                  TODO_EDIT,
                  arguments: {'todo': todo, 'open_type': TodoOpenType.PREVIEW},
                );

                setState(() {
                  _todoList.update(todo);
                });
              },
              onLongPress: (todo) {
                showDialog(
                  context: context,
                  builder: (context) {
                    return MyAlertDialog(
                      title: '删除',
                      content: '确定删除${todo.title}吗？',
                      onConfirm: () {
                        setState(() {
                          _todoList.remove(todo.id);
                        });
                      },
                    );
                  },
                );
              },
              onStar: (todo) {
                setState(() {
                  todo.isStar = !todo.isStar;
                  _todoList.update(todo);
                });
              },
              onFinished: (todo) {
                setState(() {
                  todo.isFinished = !todo.isFinished;
                  _todoList.update(todo);
                });
              },
            );
          },
          itemCount: _todoList.length,
        ),
      ),
    );
  }
}
