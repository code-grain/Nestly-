import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


class loginController extends GetxController {
  final store=GetStorage();
  var username = ''.obs;
  var password = ''.obs;
  void saveUsername(String value) {
    username.value = value;
    store.write('username', value);
  }

  String readUsername() {
    return store.read('username') ?? ''; // the ?? '' ensures that if the value is null, it returns an empty string instead of null
  }

  String readPassword() {
    return store.read('password') ?? ''; // the ?? '' ensures that if the value is null, it returns an empty string instead of null
  }

  void savePassword(String value) {
    password.value = value;
    store.write('password', value);
  }
}
