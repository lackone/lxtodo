import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../routes/routes.dart';

class Login extends StatefulWidget {
  Login({Key? key}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final FocusNode _usernameFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _canLogin = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _usernameFocusNode.dispose();
    _passwordFocusNode.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _checkLogin(_) {
    var isValid =
        _usernameController.text.length >= 6 &&
        _passwordController.text.length >= 6;

    setState(() {
      _canLogin = isValid;
    });
  }

  void _login() {
    if (_canLogin) {
      // 登录逻辑
      Navigator.pushReplacementNamed(context, TODO_ENTRY);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _usernameFocusNode.unfocus(); // 用户名框失去焦点
        _passwordFocusNode.unfocus(); // 密码框失去焦点
        FocusManager.instance.primaryFocus?.unfocus(); // 收起键盘
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: ScreenUtil().screenHeight),
              child: Column(
                children: [
                  Expanded(
                    child: FractionallySizedBox(
                      widthFactor: 0.4,
                      heightFactor: 0.4,
                      child: Image.asset('assets/images/mark.png'),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        children: [
                          TextField(
                            controller: _usernameController,
                            decoration: InputDecoration(
                              labelText: '用户名',
                              hintText: '请输入用户名,大于等于6位',
                            ),
                            focusNode: _usernameFocusNode,
                            textInputAction: TextInputAction.next,
                            onChanged: _checkLogin,
                          ),
                          TextField(
                            controller: _passwordController,
                            decoration: InputDecoration(
                              labelText: '密码',
                              hintText: '请输入密码,大于等于6位',
                            ),
                            obscureText: true,
                            focusNode: _passwordFocusNode,
                            textInputAction: TextInputAction.next,
                            onChanged: _checkLogin,
                          ),
                          SizedBox(height: 20.h),
                          TextButton(
                            style: TextButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(0.r),
                              ),
                              minimumSize: Size(double.infinity, 48.h),
                              backgroundColor: Color.fromRGBO(69, 202, 181, 1),
                              disabledBackgroundColor: Color.fromRGBO(
                                69,
                                202,
                                181,
                                0.5,
                              ),
                            ),
                            onPressed: _canLogin ? _login : null,
                            child: Text(
                              "登录",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, REGISTER);
                            },
                            child: Text(
                              "没有账号？立即注册",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.grey[800],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
