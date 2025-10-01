import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:tetwithchat/models/location.dart';

class LocationViewModel extends ChangeNotifier {
  List<Location> _locations = [];
  bool _isLoading = false;

  List<Location> get locations => _locations;
  bool get isLoading => _isLoading;

  // Fetch data from the API using Dio
  Future<void> fetchLocations() async {
    _isLoading = true;
    notifyListeners();

    try {
      final dio = Dio();
      final response = await dio.get('http://192.168.1.105:3000/locations');
      
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        _locations = data.map((item) => Location.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load locations');
      }
    } catch (e) {
      throw Exception('Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add a new location
  Future<void> addLocation(Location location) async {
    final dio = Dio();
    try {
      final response = await dio.post(
        'http://192.168.1.105:3000/locations',
        data: location.toJson(),
      );

      if (response.statusCode == 201) {
        _locations.add(Location.fromJson(response.data));
        notifyListeners();
      } else {
        throw Exception('Failed to add location');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Update a location
  Future<void> updateLocation(Location location) async {
    final dio = Dio();
    try {
      final response = await dio.put(
        'http://192.168.1.105:3000/locations/${location.id}',
        data: location.toJson(),
      );

      if (response.statusCode == 200) {
        final index = _locations.indexWhere((loc) => loc.id == location.id);
        if (index != -1) {
          _locations[index] = Location.fromJson(response.data);
          notifyListeners();
        }
      } else {
        throw Exception('Failed to update location');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Delete a location
  Future<void> deleteLocation(int id) async {
    final dio = Dio();
    try {
      final response = await dio.delete(
        'http://192.168.1.105:3000/locations/$id',
      );

      if (response.statusCode == 200) {
        _locations.removeWhere((loc) => loc.id == id);
        notifyListeners();
      } else {
        throw Exception('Failed to delete location');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
