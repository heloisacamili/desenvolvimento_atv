import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/login/model/Login_model.dart';

class LoginModel extends ChangeNotifier {
  String name = '';
  UserModel? saved;

  String get savedName => saved?.name ?? '';

  void updateInputName(String value) {
    name = value;
    notifyListeners();
  }

  void saveName() {
    saved = UserModel(name: name);
    notifyListeners();
  }
}
