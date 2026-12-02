import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nestly/controllers/properties_controller.dart';
import 'package:nestly/views/property_detail.dart';

// StatelessWidget because the UI doesn't manage local setState()—
// GetX (.obs + Obx) handles redrawing automatically when API data arrives.
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // Get.put() creates PropertyController once and stores it in GetX memory
  // so this screen can call getProperties() and read propertyList / isLoading.
  final PropertyController propertyController = Get.put(PropertyController());

  @override
  Widget build(BuildContext context) {
    // Fires the HTTP request to XAMPP/PHP as soon as this screen builds.
    propertyController.getProperties();

    // Scaffold = basic page shell (gives us the top AppBar + main body area).
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nestly - Athi River Rentals'),
        actions: [
          // Refresh button to re-fetch the latest listings from MySQL on demand.
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => propertyController.getProperties(),
          ),
        ],
      ),

      // Obx = reactive listener. Any .obs variable read inside here (isLoading,
      // propertyList) automatically triggers a UI rebuild when its value changes.
      body: Obx(() {
        // State 1: Still waiting for PHP/MySQL response -> show loading spinner.
        if (propertyController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // State 2: Query finished, but zero approved listings came back -> empty state.
        if (propertyController.propertyList.isEmpty) {
          return const Center(child: Text('No approved properties found'));
        }

        // State 3: Data loaded -> ListView.builder only renders rows currently
        // visible on screen (efficient for long lists instead of building all at once).
        return ListView.builder(
          itemCount: propertyController.propertyList.length,
          itemBuilder: (context, index) {
            // Grab the single PropertyModel object for this row.
            final item = propertyController.propertyList[index];

            // Padding adds breathing room around each property card row.
            return Padding(
              padding: const EdgeInsets.all(8.0),
              // Row arranges children horizontally: [Image] [Details Column] [View Button].
              child: Row(
                children: [
                  // Image.network loads the file from htdocs/nestly/propertyimages/
                  // using 10.0.2.2 (the emulator's alias IP for your PC's localhost).
                  Image.network(
                    'http://10.0.2.2/nestly/propertyimages/${item.image}',
                    width: 100,
                    height: 80,
                    fit: BoxFit.cover,
                    // errorBuilder prevents crashes and shows a home icon if an image file is missing.
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(width: 100, height: 80, child: Icon(Icons.home)),
                  ),
                  const SizedBox(width: 12),

                  // Expanded forces this text column to take the remaining middle width
                  // so long titles/locations wrap cleanly instead of overflowing off-screen.
                  Expanded(
                    // Column stacks text widgets vertically (title on top, details below).
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item.title}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('${item.category} • ${item.location}'),
                        Text('KES ${item.price} • ${item.bedrooms} bed'),
                      ],
                    ),
                  ),

                  // MaterialButton navigates to PropertyDetailScreen and passes the
                  // tapped PropertyModel ('item') so the next page displays its full info.
                  MaterialButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PropertyDetailScreen(property: item),
                        ),
                      );
                    },
                    color: Colors.teal,
                    textColor: Colors.white,
                    child: const Text('View'),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
