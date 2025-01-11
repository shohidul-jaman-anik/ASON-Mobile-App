import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ModelController extends GetxController {

  final SharedPreferences sharedPreferences;
  var selectedModel = 'Llama 3.1 8B'.obs;

  ModelController({required this.sharedPreferences}); // Observable for the selected model

   @override
  void onInit() {
    super.onInit();
    _loadSelectedModel(); // Load selected model on initialization
  }

  void updateModel(String model) {
    selectedModel.value = model; // Update the selected model
    _saveSelectedModel(model); 
    update();
    // Save the selected model to SharedPreferences
  }

  // Method to save the selected model to SharedPreferences
  Future<void> _saveSelectedModel(String model) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedModel', model);
  }

  // Method to load the selected model from SharedPreferences
  Future<void> _loadSelectedModel() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? model = prefs.getString('selectedModel');
    if (model != null) {
      selectedModel.value = model;
      update();
       // Update the observable if a value exists
    }
  }
}
