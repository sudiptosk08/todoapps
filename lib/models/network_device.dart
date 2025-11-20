class NetworkDevice {
  final String id;
  final String name;
  final String type; // 'wifi' or 'bluetooth'
  final String? address;

  NetworkDevice({
    required this.id,
    required this.name,
    required this.type,
    this.address,
  });

  @override
  String toString() => name;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NetworkDevice && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

