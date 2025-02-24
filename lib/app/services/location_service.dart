import 'package:location/location.dart';

import '../model/location_model.dart';

class LocationController {
  final Location _location = Location();

  bool _serviceEnabled = false;
  PermissionStatus _permissionGranted = PermissionStatus.denied;
  LocationData? _locationData;

  Future<void> initialize() async {
    _serviceEnabled = await _location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await _location.requestService();
      if (!_serviceEnabled) {
        return;
      }
    }

    _permissionGranted = await _location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await _location.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    _locationData = await _location.getLocation();
  }

  Future<LocationModel?> getLocation() async {
    if (_locationData == null) {
      await initialize();
    } else {
      _locationData = await _location.getLocation();
    }

    if (_locationData != null) {
      return LocationModel(
        latitude: _locationData!.latitude!,
        longitude: _locationData!.longitude!,
      );
    }
    return null;
  }

  Stream<LocationModel> getLocationStream() {
    return _location.onLocationChanged.map((locationData) {
      return LocationModel(
        latitude: locationData.latitude!,
        longitude: locationData.longitude!,
      );
    });
  }

  Future<void> enableBackgroundMode() async {
    await _location.enableBackgroundMode(enable: true);
  }
}
