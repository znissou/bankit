import 'package:latlong2/latlong.dart';

enum LocationType { atm, bankBranch }

class AtmModel {
  final String id;
  final String name;
  final String address;
  final LatLng position;
  final LocationType type;
  final bool isOpen;
  final String distance;
  final List<String> services; // e.g., "Withdraw", "Deposit", "24/7"

  const AtmModel({
    required this.id,
    required this.name,
    required this.address,
    required this.position,
    required this.type,
    required this.isOpen,
    required this.distance,
    required this.services,
  });
}
