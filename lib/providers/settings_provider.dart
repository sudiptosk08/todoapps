import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/network_device.dart';
import '../services/network_device_service.dart';

class SettingsProvider with ChangeNotifier {
  final NetworkDeviceService _deviceService = NetworkDeviceService();
  String _webUrl = 'https://www.google.com';
  NetworkDevice? _selectedDevice;
  List<NetworkDevice> _availableDevices = [];
  bool _isLoadingDevices = false;

  String get webUrl => _webUrl;
  NetworkDevice? get selectedDevice => _selectedDevice;
  List<NetworkDevice> get availableDevices => _availableDevices;
  bool get isLoadingDevices => _isLoadingDevices;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _webUrl = prefs.getString('web_url') ?? 'https://www.google.com';
    final deviceId = prefs.getString('selected_device_id');
    final deviceName = prefs.getString('selected_device_name');
    final deviceType = prefs.getString('selected_device_type');
    
    if (deviceId != null && deviceName != null && deviceType != null) {
      _selectedDevice = NetworkDevice(
        id: deviceId,
        name: deviceName,
        type: deviceType,
      );
    }
    
    notifyListeners();
  }

  Future<void> updateWebUrl(String url) async {
    _webUrl = url;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('web_url', url);
    notifyListeners();
  }

  Future<void> setSelectedDevice(NetworkDevice? device) async {
    _selectedDevice = device;
    final prefs = await SharedPreferences.getInstance();
    if (device != null) {
      await prefs.setString('selected_device_id', device.id);
      await prefs.setString('selected_device_name', device.name);
      await prefs.setString('selected_device_type', device.type);
    } else {
      await prefs.remove('selected_device_id');
      await prefs.remove('selected_device_name');
      await prefs.remove('selected_device_type');
    }
    notifyListeners();
  }

  Future<void> loadNetworkDevices() async {
    _isLoadingDevices = true;
    notifyListeners();

    try {
      _availableDevices = await _deviceService.getAllDevices();
      
      // Validate selected device - if it's no longer in the list, clear it
      if (_selectedDevice != null) {
        final deviceExists = _availableDevices.any(
          (device) => device.id == _selectedDevice!.id,
        );
        if (!deviceExists) {
          _selectedDevice = null;
          final prefs = await SharedPreferences.getInstance();
          await prefs.remove('selected_device_id');
          await prefs.remove('selected_device_name');
          await prefs.remove('selected_device_type');
        } else {
          // Update selected device reference to match the one in the list
          _selectedDevice = _availableDevices.firstWhere(
            (device) => device.id == _selectedDevice!.id,
          );
        }
      }
    } catch (e) {
      // Handle error silently or show a message
      _availableDevices = [];
    } finally {
      _isLoadingDevices = false;
      notifyListeners();
    }
  }
}

