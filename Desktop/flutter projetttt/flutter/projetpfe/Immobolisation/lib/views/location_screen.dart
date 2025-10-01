import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tetwithchat/models/location.dart';
import 'package:tetwithchat/viewmodels/locationViewModel.dart';

class LocationScreen extends StatefulWidget {
  @override
  _LocationScreenState createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    context.read<LocationViewModel>().fetchLocations();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Location Screen'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search locations...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase();
                });
              },
            ),
          ),
        ),
      ),
      body: Consumer<LocationViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.isLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (viewModel.locations.isEmpty) {
            return Center(child: Text('No locations found'));
          } else {
            final filteredLocations = viewModel.locations.where((location) {
              return location.name.toLowerCase().contains(searchQuery);
            }).toList();

            return ListView.builder(
              itemCount: filteredLocations.length,
              itemBuilder: (context, index) {
                final location = filteredLocations[index];
                return ListTile(
                  title: Text(location.name),
                  subtitle: Text(location.description ?? 'No description'),
                  leading: SizedBox(
                    width: 50,
                    height: 50,
                    child: location.imageUrl != null
                        ? Image.network(
                            location.imageUrl!,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset('assets/placeholder.jpg');
                            },
                          )
                        : Image.asset('assets/placeholder.jpg'), // Image par défaut
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Do you want to delete this location?'),
                          action: SnackBarAction(
                            label: 'Yes',
                            onPressed: () async {
                              await viewModel.deleteLocation(location.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Location deleted')),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  onTap: () {
                    final TextEditingController nameController =
                        TextEditingController(text: location.name);
                    final TextEditingController descriptionController =
                        TextEditingController(text: location.description);

                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Edit Location'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: nameController,
                              decoration: InputDecoration(labelText: 'Name'),
                            ),
                            TextField(
                              controller: descriptionController,
                              decoration:
                                  InputDecoration(labelText: 'Description'),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              final updatedLocation = Location(
                                id: location.id,
                                name: nameController.text,
                                description: descriptionController.text,
                                imageUrl: location.imageUrl,
                              );
                              viewModel.updateLocation(updatedLocation);
                              Navigator.of(context).pop();
                            },
                            child: Text('Save'),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          TextEditingController nameController = TextEditingController();
          TextEditingController descriptionController = TextEditingController();

          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Add New Location'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(labelText: 'Name'),
                  ),
                  TextField(
                    controller: descriptionController,
                    decoration: InputDecoration(labelText: 'Description'),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Fermer la boîte de dialogue
                  },
                  child: Text('Cancel'),
                ),
                TextButton(
                  onPressed: () async {
                    if (nameController.text.isNotEmpty) {
                      final newLocation = Location(
                        id: 0, // ID temporaire
                        name: nameController.text,
                        description: descriptionController.text,
                        imageUrl: null, // Aucune image fournie
                      );

                      await context
                          .read<LocationViewModel>()
                          .addLocation(newLocation);
                      Navigator.of(context).pop(); // Fermer la boîte de dialogue
                    }
                  },
                  child: Text('Add'),
                ),
              ],
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
