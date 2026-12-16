class BranchModel {
  final String name;
  final String address;
  final String workingHours;
  final String distance;
  final String status; 
  final bool isQuiet;

  const BranchModel({
    required this.name,
    required this.address,
    required this.workingHours,
    required this.distance,
    required this.status,
    required this.isQuiet,
  });
}

final List<BranchModel> branchesList = [
  const BranchModel(
    name: 'Downtown Flagship',
    address: '24 Kasr El Nil Street,\nDowntown',
    workingHours: '07:00 AM - 11:00 PM',
    distance: '0.5 km',
    status: 'Open • Quiet',
    isQuiet: true,
  ),
  const BranchModel(
    name: 'Zamalek Roastery',
    address: '18 Brazil Street, Zamalek',
    workingHours: '07:30 AM - 12:00 AM',
    distance: '1.8 km',
    status: 'Open • Busy',
    isQuiet: false,
  ),
  const BranchModel(
    name: 'New Cairo Lounge',
    address: 'Road 90, 5th Settlement',
    workingHours: '08:00 AM - 01:00 AM',
    distance: '14.2 km',
    status: 'Open • Quiet',
    isQuiet: true,
  ),
];