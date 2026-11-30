/// The kinds of renewal or document reminder shown on the reminders screen.
enum ReminderType {
  fitnessCertificate,
  insurance,
  taxToken,
  ait,
  routePermit,
  drivingLicense,
  registrationRenewal,
}

/// Whether a reminder is already past due, expiring within 30 days, or upcoming.
enum ReminderStatus { overdue, dueSoon, upcoming }

/// Which reminders to show in the list: all groups or a single status group.
enum ReminderFilter { all, overdue, dueSoon, upcoming }

/// One renewal or expiry reminder for a vehicle or driver. Params: [id]: unique id. [type]: which document or renewal it tracks. [targetName]: vehicle or driver name shown below the title. [expiryDate]: the due or expiry date. [documentName]: optional custom label such as an insurer or policy name. [remindBeforeExpiry]: whether to notify 7 days before expiry. Defaults to true.
class Reminder {
  // How many days before expiry a reminder counts as "due soon".
  static const int dueSoonDays = 30;

  final String id;
  final ReminderType type;
  final String targetName;
  final DateTime expiryDate;
  final String? documentName;
  final bool remindBeforeExpiry;

  const Reminder({
    required this.id,
    required this.type,
    required this.targetName,
    required this.expiryDate,
    this.documentName,
    this.remindBeforeExpiry = true,
  });

  // The status on [now] (today by default).
  ReminderStatus statusOn([DateTime? now]) {
    final reference = now ?? DateTime.now();
    final today = DateTime(reference.year, reference.month, reference.day);
    final dueDay = DateTime(expiryDate.year, expiryDate.month, expiryDate.day);
    if (dueDay.isBefore(today)) return ReminderStatus.overdue;
    if (dueDay.difference(today).inDays <= dueSoonDays) {
      return ReminderStatus.dueSoon;
    }
    return ReminderStatus.upcoming;
  }

  factory Reminder.fromJson(Map<String, dynamic> json) => Reminder(
    id: json['id']?.toString() ?? '',
    type: ReminderType.values.firstWhere(
      (value) => value.name == json['type'],
      orElse: () => ReminderType.fitnessCertificate,
    ),
    targetName: json['target_name'] as String? ?? '',
    expiryDate:
        DateTime.tryParse(json['expiry_date'] as String? ?? '') ??
        DateTime.now(),
    documentName: json['document_name'] as String?,
    remindBeforeExpiry: json['remind_before_expiry'] as bool? ?? true,
  );
}
