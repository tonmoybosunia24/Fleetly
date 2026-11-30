/// A vehicle of the user's fleet. Params: [id]: unique id. [name]: display name, e.g. Toyota Corolla. [photo]: photo of the vehicle (an [ImagePath] asset while the data is mocked).
class Vehicle {
  final String id;
  final String name;
  final String photo;

  const Vehicle({required this.id, required this.name, required this.photo});

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    id: json['id']?.toString() ?? '',
    name: json['name'] as String? ?? '',
    photo: json['photo'] as String? ?? '',
  );
}
