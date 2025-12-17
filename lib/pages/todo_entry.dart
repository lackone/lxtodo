import 'package:flutter/material.dart';
import '../common/keepalive.dart';
import '../config/colors.dart';
import '../model/todo.dart';
import '../routes/route_param.dart';
import 'about.dart';
import 'calendar.dart';
import 'reporter.dart';
import 'todo_edit.dart';
import 'todo_list.dart';

class TodoEntry extends StatefulWidget {
  TodoEntry({Key? key}) : super(key: key);

  @override
  _TodoEntryState createState() => _TodoEntryState();
}

class _TodoEntryState extends State<TodoEntry> {
  int _currentIndex = 0;
  final GlobalKey _todoListKey = GlobalKey();
  late final List<Widget> _pages;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    // 初始化底部导航栏索引
    _currentIndex = 0;
    _pages = [
      TodoList(key: _todoListKey),
      Calendar(),
      TodoEdit(arguments: {'open_type': TodoOpenType.ADD}, onAdded: _onAdded),
      Reporter(),
      About(),
    ];
  }

  void _onAdded(Todo todo) {
    setState(() {
      _switchToIndex(0);
    });
  }

  // 构建底部导航栏项
  BottomNavigationBarItem _buildBottomNavBarItem(
    String imagePath, {
    double size = 24,
    bool singleImage = false,
  }) {
    if (singleImage) {
      return BottomNavigationBarItem(
        icon: Image(width: size, height: size, image: AssetImage(imagePath)),
        label: '',
      );
    }
    return BottomNavigationBarItem(
      icon: ImageIcon(
        AssetImage(imagePath),
        size: size,
        color: inactiveTabIconColor,
      ),
      activeIcon: ImageIcon(
        AssetImage(imagePath),
        size: size,
        color: activeTabIconColor,
      ),
      label: '',
    );
  }

  // 切换页面的方法
  void _switchToIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: _pages.map((Widget page) {
          return Keepalive(child: page);
        }).toList(),
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          _switchToIndex(index);
        },
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        items: [
          _buildBottomNavBarItem('assets/images/lists.png'),
          _buildBottomNavBarItem('assets/images/calendar.png'),
          _buildBottomNavBarItem(
            'assets/images/add.png',
            size: 50,
            singleImage: true,
          ),
          _buildBottomNavBarItem('assets/images/report.png'),
          _buildBottomNavBarItem('assets/images/about.png'),
        ],
      ),
    );
  }
}
