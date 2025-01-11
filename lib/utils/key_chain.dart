
import 'package:flutter/foundation.dart';
import 'package:flutter_keychain/flutter_keychain.dart';

class Keychain {
  Future<bool> isPremium() async {
    return (await FlutterKeychain.get(key: "ISPREM")) == "true";
  }

  Future setPremium(bool premium) async {
    await FlutterKeychain.put(key: "ISPREM", value: premium.toString());
  }

  Future<int> getNumberOfFreeMessages() async {
    String? numberOfFreeMessages = await FlutterKeychain.get(key: "NUMFREE");
    if (numberOfFreeMessages == null) {
      return 5;
    }
    if (kDebugMode) {
      print("numberOfFreeMessages $numberOfFreeMessages");
    }
    return int.parse(numberOfFreeMessages);
  }

  decreaseNumberOfFreeMessages() async {
    int numberOfFreeMessages = await getNumberOfFreeMessages();
    if (kDebugMode) {
      print("numberOfFreeMessages  $numberOfFreeMessages");
    }
    await FlutterKeychain.put(
        key: "NUMFREE", value: (numberOfFreeMessages - 1).toString());
  }
}
