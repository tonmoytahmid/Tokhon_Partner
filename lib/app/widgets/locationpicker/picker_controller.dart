import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LocationPickerController extends GetxController {
  Rx<LatLng> selectedLocation =
      LatLng(23.8103, 90.4125).obs; // Default location (Dhaka)
  RxString selectedAddress = "Fetching address...".obs; // Address in Bangla
  RxBool isLoading = false.obs;
  late GoogleMapController mapController;

  final String apiKey = "YOUR_GOOGLE_API_KEY"; // Replace with your API key.

  RxBool isFetchingAddress = false.obs; // Loading state for marker updates

  // Debounce for input searches
  RxString searchQuery = ''.obs;
  final int debounceMilliseconds = 500;
  Timer? _debounceTimer;

  @override
  void onClose() {
    _debounceTimer?.cancel();
    super.onClose();
  }

  // Animate marker and update location
  void animateToLocation(LatLng target) {
    mapController.animateCamera(CameraUpdate.newLatLng(target));
    selectedLocation.value = target;
    fetchAddressFromCoordinates(target);
  }

  // Fetch address in Bangla using Reverse Geocoding
  Future<void> fetchAddressFromCoordinates(LatLng coordinates) async {
    try {
      isFetchingAddress.value = true;
      final url = Uri.parse(
          'https://maps.googleapis.com/maps/api/geocode/json?latlng=${coordinates.latitude},${coordinates.longitude}&language=bn&key=$apiKey');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['results'].isNotEmpty) {
          selectedAddress.value = data['results'][0]['formatted_address'];
        } else {
          selectedAddress.value = "ঠিকানা পাওয়া যায়নি।";
        }
      } else {
        selectedAddress.value = "ঠিকানা আনতে সমস্যা হয়েছে।";
      }
    } catch (e) {
      selectedAddress.value = "একটি ত্রুটি ঘটেছে।";
    } finally {
      isFetchingAddress.value = false;
    }
  }

  // Debounced search logic
  void onSearchInput(String query) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer?.cancel();
    _debounceTimer = Timer(Duration(milliseconds: debounceMilliseconds), () {
      searchQuery.value = query;
    });
  }

  // Fetch place suggestions using Google Places API
  Future<List<Place>> fetchPlaceSuggestions(String search) async {
    try {
      if (search.isEmpty) return [];
      final url = Uri.parse(
          'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$search&language=bn&key=$apiKey');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['predictions'] as List)
            .map((item) => Place(
                  name: item['description'],
                  placeId: item['place_id'],
                  location: item['geometry']['location'],
                ))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  // Fetch coordinates using Google Geocoding API for place selection
  Future<LatLng?> getCoordinatesFromPlaceId(String placeId) async {
    try {
      final url = Uri.parse(
          'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$apiKey');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final location = data['result']['geometry']['location'];
        return LatLng(location['lat'], location['lng']);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<void> selectPlace(Place place) async {
    try {
      isLoading.value = true;
      final coordinates = await getCoordinatesFromPlaceId(place.placeId);
      if (coordinates != null) {
        animateToLocation(coordinates);
      }
    } finally {
      isLoading.value = false;
    }
  }
}

class Place {
  final String name;
  final LatLng location;
  final String placeId;

  Place({required this.name, required this.location, required this.placeId});
}
