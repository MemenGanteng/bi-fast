class Bank {
  final String id;
  final String name;
  final String code;
  final String? logoUrl;

  Bank({
    required this.id,
    required this.name,
    required this.code,
    this.logoUrl,
  });

  factory Bank.fromJson(Map<String, dynamic> json) {
    return Bank(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      logoUrl: json['logoUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'logoUrl': logoUrl,
    };
  }
}

// Sample banks data
class BankData {
  static List<Bank> getBanks() {
    return [
      Bank(id: '1', name: 'Bank Central Asia', code: 'BCA'),
      Bank(id: '2', name: 'Bank Mandiri', code: 'MANDIRI'),
      Bank(id: '3', name: 'Bank Rakyat Indonesia', code: 'BRI'),
      Bank(id: '4', name: 'Bank Negara Indonesia', code: 'BNI'),
      Bank(id: '5', name: 'Bank CIMB Niaga', code: 'CIMB'),
      Bank(id: '6', name: 'Bank Danamon', code: 'DANAMON'),
      Bank(id: '7', name: 'Bank Permata', code: 'PERMATA'),
      Bank(id: '8', name: 'Bank OCBC', code: 'OCBC'),
      Bank(id: '9', name: 'Maybank', code: 'MAYBANK'),
      Bank(id: '10', name: 'Bank Mega', code: 'MEGA'),
      Bank(id: '11', name: 'SeaBank', code: 'SEABANK'),
      Bank(id: '12', name: 'Bank Jago', code: 'JAGO'),
    ];
  }
}
