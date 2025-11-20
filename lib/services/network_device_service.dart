import 'dart:async';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../models/network_device.dart';

class NetworkDeviceService {
  Future<List<NetworkDevice>> getBluetoothDevices() async {
    try {
      List<NetworkDevice> devices = [];
      
      // Check if Bluetooth is available
      if (await FlutterBluePlus.isSupported == false) {
        return devices;
      }

      // Start scanning
      await FlutterBluePlus.startScan(timeout: const Duration(seconds: 4));
      
      // Listen to scan results
      StreamSubscription<List<ScanResult>>? subscription;
      
      subscription = FlutterBluePlus.scanResults.listen((results) {
        // Use a map to ensure unique devices by ID
        final deviceMap = <String, NetworkDevice>{};
        for (var result in results) {
          final deviceId = result.device.remoteId.toString();
          if (!deviceMap.containsKey(deviceId)) {
            deviceMap[deviceId] = NetworkDevice(
              id: deviceId,
              name: result.device.platformName.isNotEmpty
                  ? result.device.platformName
                  : 'Unknown Device ${deviceId.substring(0, 4)}',
              type: 'bluetooth',
              address: deviceId,
            );
          }
        }
        devices = deviceMap.values.toList();
      });

      // Wait for scan to complete
      await Future.delayed(const Duration(seconds: 4));
      await FlutterBluePlus.stopScan();
      await subscription.cancel();

      return devices;
    } catch (e) {
      // Return mock Bluetooth devices for demonstration
      return [
        NetworkDevice(
          id: 'bt-1',
          name: 'Bluetooth Printer 1',
          type: 'bluetooth',
          address: '00:11:22:33:44:55',
        ),
        NetworkDevice(
          id: 'bt-2',
          name: 'Bluetooth Printer 2',
          type: 'bluetooth',
          address: '00:11:22:33:44:56',
        ),
      ];
    }
  }

  Future<List<NetworkDevice>> getWifiDevices() async {
    try {
      // Note: WiFi scanning requires special permissions and may not work on all devices
      // For production, you may need to use platform-specific implementations
      // or connect to known WiFi printers via IP address
      
      // Return mock WiFi devices for demonstration
      // In production, replace this with actual WiFi device scanning
      return [
        NetworkDevice(
          id: 'wifi-1',
          name: 'WiFi Printer 1',
          type: 'wifi',
          address: '192.168.1.100',
        ),
        NetworkDevice(
          id: 'wifi-2',
          name: 'WiFi Printer 2',
          type: 'wifi',
          address: '192.168.1.101',
        ),
        NetworkDevice(
          id: 'wifi-3',
          name: 'Network Printer',
          type: 'wifi',
          address: '192.168.1.102',
        ),
      ];
    } catch (e) {
      // Return mock devices for demonstration if WiFi access fails
      return [
        NetworkDevice(
          id: 'wifi-1',
          name: 'WiFi Printer 1',
          type: 'wifi',
          address: '192.168.1.100',
        ),
        NetworkDevice(
          id: 'wifi-2',
          name: 'WiFi Printer 2',
          type: 'wifi',
          address: '192.168.1.101',
        ),
      ];
    }
  }

  Future<List<NetworkDevice>> getAllDevices() async {
    final bluetoothDevices = await getBluetoothDevices();
    final wifiDevices = await getWifiDevices();
    
    // Combine devices and remove duplicates based on ID
    final allDevices = <String, NetworkDevice>{};
    
    for (var device in bluetoothDevices) {
      allDevices[device.id] = device;
    }
    
    for (var device in wifiDevices) {
      allDevices[device.id] = device;
    }
    
    return allDevices.values.toList();
  }
}

