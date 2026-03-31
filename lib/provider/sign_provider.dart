import 'package:charities_profile/widgets/elegant_toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

class SignProvider extends ChangeNotifier {
  final userName = TextEditingController();
  final password = TextEditingController();

  String _selectedLanguage = 'ar';
  String get selectedLanguage => _selectedLanguage;

  bool passwordVisible = false;
  bool passwordIsEmpty = true;

  // late IO.Socket socket;

  void togglePasswordVisibility() {
    passwordVisible = !passwordVisible;
    notifyListeners();
  }

  void togglePasswordIsEmpty(bool value) {
    passwordIsEmpty = value;
    notifyListeners();
  }

  void setSelectedLanguage(String language) {
    _selectedLanguage = language;
    notifyListeners();
  }

  void resetLoginData() {
    userName.clear();
    password.clear();
    passwordIsEmpty = true;
    passwordVisible = false;
    notifyListeners();
  }

  Future<String> loginUser() async {
    try {
      final response = await Dio().post(
        // '$url/login',
        'https://api.aonk.app/login',
        data: {'username': userName.text, 'password': password.text},
      );

      final responseData = response.data as Map<String, dynamic>;

      responseData.forEach((key, value) {
        GetStorage().write(key, value);
      });

      // _initSocket();

      return GetStorage().read('message');
    } on DioException catch (e) {
      if (e.response != null) {
        return e.response?.data['error'];
      } else {
        return 'There is something wrong';
      }
    }
  }

  // _initSocket() {
  //   socket = IO.io(
  //     'http://127.0.0.1:5000',
  //     IO.OptionBuilder().setTransports(['websocket']).enableForceNew().build(),
  //   );
  //   socket.onConnect((_) {
  //     log('connected to socket');
  //   });

  //   socket.onAny((event, data) {
  //     log('event: $event');
  //     log('data: $data');
  //   });

  //   socket.on('login_success', (data) {
  //     log(data);
  //   });

  //   socket.connect();
  // }

  Future<void> handleLogin(BuildContext context) async {
    final user = userName.text.trim();
    final pass = password.text.trim();
    if (user.isEmpty) {
      if (context.mounted) {
        showElegantToast(context, 'يرجى إدخال اسم المستخدم');
      }
      return;
    }
    if (pass.isEmpty) {
      if (context.mounted) {
        showElegantToast(context, 'يرجى إدخال كلمة المرور');
      }
      return;
    }
    await loginUser().then((value) {
      if (context.mounted) {
        if (value == 'Login successful') {
          final permissions =
              GetStorage().read('permissions') as Map<String, dynamic>;
          if (permissions.isEmpty) {
            showElegantToast(context, "You don't have permission");
          } else {
            context.go('/pages');
            resetLoginData();
          }
        } else {
          showElegantToast(context, value.toString());
        }
      }
    });
  }

  // void logout(BuildContext context) {
  //   GetStorage().erase();
  //   Provider.of<HomeProvider>(context, listen: false).currentPage = 0;
  //   Provider.of<HomeProvider>(context, listen: false).sidebarItems.clear();
  //   // context.go('/');
  //   window.location.href = '/';

  //   notifyListeners();
  // }
}
