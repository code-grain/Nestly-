import 'dart:convert'; // Needed for jsonDecode() to turn raw response text into Maps/Lists.
import 'package:get/get.dart'; // GetX state management (.obs, GetxController, Get.snackbar).
import 'package:http/http.dart' as http; // Makes HTTP network requests to XAMPP/PHP.
import 'package:nestly/models/properties_model.dart';

// Extends GetxController so UI widgets can react automatically when data changes.
class PropertyController extends GetxController {
  // .obs makes these variables observable—whenever they change, Obx() rebuilds the UI.
  var propertyList = <PropertyModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  // 10.0.2.2 is the Android emulator's special IP alias for the host PC's 'localhost'.
  // (On a physical phone over Wi-Fi, replace 10.0.2.2 with the laptop's IPv4 address.)
  final String _apiUrl = "http://10.0.2.2/nestly/fetchproperties.php";

  // Async function because network calls take time and shouldn't freeze the UI thread.
  Future<void> getProperties() async {
    try {
      isLoading.value = true; // Show loading spinner before sending request.
      errorMessage.value = '';

      // Send POST request to our PHP script in XAMPP and wait for the response.
      final response = await http.post(Uri.parse(_apiUrl));

      // HTTP 200 means the server responded without a server/network error.
      if (response.statusCode == 200) {
        // Decode JSON string into a Dart Map, then extract the 'data' array.
        final decoded = jsonDecode(response.body);
        final List rawData = decoded['data'] ?? [];

        // Convert every raw JSON map into a typed PropertyModel object.
        final parsed = rawData
            .map((item) => PropertyModel.fromJson(item as Map<String, dynamic>))
            .toList();

        // clear() + assignAll() replaces old items so refreshing never creates duplicates.
        propertyList.clear();
        propertyList.assignAll(parsed);
      } else {
        errorMessage.value = 'Server error: ${response.statusCode}';
        Get.snackbar('Error', 'Server error while reading properties');
      }
    } catch (e) {
      // Catches connection failures (e.g., XAMPP Apache stopped or wrong IP).
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Failed to load properties');
    } finally {
      // Runs whether the request succeeded or failed so the spinner always stops.
      isLoading.value = false;
    }
  }
}
