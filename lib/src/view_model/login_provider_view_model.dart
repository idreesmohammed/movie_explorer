import 'package:flutter/material.dart';
import 'package:movie_explorer/core/storage_repo.dart';
import 'package:movie_explorer/src/view/custom_widgets/custom_snackbar.dart';

class LoginProviderViewModel extends ChangeNotifier {
  final TextEditingController userId = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool isPassVisible = true;
  void isVisible() {
    isPassVisible = !isPassVisible;
    notifyListeners();
  }

  bool validateFields(BuildContext context) {
    if (userId.text.isEmpty || password.text.isEmpty) {
      CustomSnackbar.showAddedToFavorites(context, isLoginPage: true);
      return false;
    }
    StorageRepo.setUser(userId.text);
    notifyListeners();
    return true;
  }

  void clearFields() {
    userId.clear();
    password.clear();
  }
}
