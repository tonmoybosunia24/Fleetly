/// A vehicle of the user's fleet. Params: [id]: unique id. [name]: display name, e.g. Toyota Corolla. [photo]: photo of the vehicle (an [ImagePath] asset while the data is mocked). [plateNumber]: registration plate shown in vehicle pickers, e.g. DHK-METRO-KA-11-2233.
class Vehicle {
  final String id;
  final String name;
  final String photo;
  final String? plateNumber;

  const Vehicle({
    required this.id,
    required this.name,
    required this.photo,
    this.plateNumber,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    id: json['id']?.toString() ?? '',
    name: json['name'] as String? ?? '',
    photo: json['photo'] as String? ?? '',
    plateNumber: json['plate_number'] as String?,
  );
}
