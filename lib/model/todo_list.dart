import 'todo.dart';

class TodoListModel {
  final List<Todo> _todoList;

  TodoListModel(this._todoList) {
    _sort();
  }

  int get length => _todoList.length;

  List get list => List.unmodifiable(_todoList);

  void add(Todo todo) {
    _todoList.add(todo);
    _sort();
  }

  void remove(String id) {
    _todoList.removeWhere((todo) => todo.id == id);
  }

  void update(Todo todo) {
    var index = _todoList.indexWhere((element) => element.id == todo.id);
    if (index != -1) {
      _todoList[index] = todo;
      _sort();
    }
  }

  Todo? find(String id) {
    var index = _todoList.indexWhere((element) => element.id == id);
    if (index != -1) {
      return _todoList[index];
    }
    return null;
  }

  /// 排序规则：
  /// 1.未完成的Todo需要排在已完成的Todo之前
  /// 2.标星的Todo需要排在未标星的Todo之前
  /// 3.高优先级的Todo在低优先级的Todo之前
  /// 4.日期较早的Todo排在日期较晚的Todo之前
  /// 5.结束日期较早的Todo排在结束日期较晚的Todo之前
  void _sort() {
    _todoList.sort((Todo a, Todo b) {
      if (!a.isFinished && b.isFinished) {
        return -1;
      }
      if (a.isFinished && !b.isFinished) {
        return 1;
      }
      if (a.isStar && !b.isStar) {
        return -1;
      }
      if (!a.isStar && b.isStar) {
        return 1;
      }
      if (a.priority.isHigher(b.priority)) {
        return -1;
      }
      if (b.priority.isHigher(a.priority)) {
        return 1;
      }
      int dateCompareResult = b.date!.compareTo(a.date!);
      if (dateCompareResult != 0) {
        return dateCompareResult;
      }
      return a.endTime.hour - b.endTime.hour;
    });
  }
}
