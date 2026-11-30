/// The kinds of paper a vehicle must keep valid.
enum VehicleDocumentType { fitnessCertificate, insurance, taxToken }

/// Whether a document is still valid, about to expire, or already expired.
enum VehicleDocumentStatus { valid, expiresSoon, expired }

/// A vehicle paper with an expiry date, shown as a reminder. Params: [type]: which paper it is. [vehicleId]: the vehicle it belongs to. [expiryDate]: the last day it is valid.
class VehicleDocument {
  // How many days before expiry a document counts as "expires soon".
  static const int expiresSoonDays = 30;

  final VehicleDocumentType type;
  final String vehicleId;
  final DateTime expiryDate;

  const VehicleDocument({
    required this.type,
    required this.vehicleId,
    required this.expiryDate,
  });

  // The status on [now] (today by default).
  VehicleDocumentStatus statusOn([DateTime? now]) {
    final today = now ?? DateTime.now();
    if (expiryDate.isBefore(today)) return VehicleDocumentStatus.expired;
    if (expiryDate.difference(today).inDays <= expiresSoonDays) {
      return VehicleDocumentStatus.expiresSoon;
    }
    return VehicleDocumentStatus.valid;
  }

  factory VehicleDocument.fromJson(Map<String, dynamic> json) =>
      VehicleDocument(
        type: VehicleDocumentType.values.firstWhere(
          (type) => type.name == json['type'],
          orElse: () => VehicleDocumentType.fitnessCertificate,
        ),
        vehicleId: json['vehicle_id']?.toString() ?? '',
        expiryDate:
            DateTime.tryParse(json['expiry_date'] as String? ?? '') ??
            DateTime.now(),
      );
}
