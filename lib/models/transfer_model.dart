import 'bank_model.dart';

class Transfer {
  final String? id;
  final Bank destinationBank;
  final String accountNumber;
  final String accountName;
  final double amount;
  final String? note;
  final TransferSchedule? schedule;
  final DateTime createdAt;
  final String status;

  Transfer({
    this.id,
    required this.destinationBank,
    required this.accountNumber,
    required this.accountName,
    required this.amount,
    this.note,
    this.schedule,
    DateTime? createdAt,
    this.status = 'PENDING',
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'destinationBank': destinationBank.toJson(),
      'accountNumber': accountNumber,
      'accountName': accountName,
      'amount': amount,
      'note': note,
      'schedule': schedule?.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'status': status,
    };
  }
}

class TransferSchedule {
  final String frequency; // 'Harian', 'Mingguan', 'Bulanan'
  final DateTime startDate;
  final DateTime? endDate;
  final int? dayOfWeek; // 1-7 for weekly (1=Monday)
  final int? dayOfMonth; // 1-31 for monthly
  final bool skipHolidays;
  final bool skipWeekends;

  TransferSchedule({
    required this.frequency,
    required this.startDate,
    this.endDate,
    this.dayOfWeek,
    this.dayOfMonth,
    this.skipHolidays = false,
    this.skipWeekends = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'frequency': frequency,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'dayOfWeek': dayOfWeek,
      'dayOfMonth': dayOfMonth,
      'skipHolidays': skipHolidays,
      'skipWeekends': skipWeekends,
    };
  }

  String getFrequencyDescription() {
    switch (frequency) {
      case 'Harian':
        return 'Setiap hari';
      case 'Mingguan':
        final days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
        return 'Setiap ${days[dayOfWeek! - 1]}';
      case 'Bulanan':
        return 'Setiap tanggal $dayOfMonth';
      default:
        return frequency;
    }
  }
}