import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/bank_model.dart';
import '../models/transfer_model.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import 'confirmation_screen.dart';

class ScheduleConfigScreen extends StatefulWidget {
  final Bank bank;
  final String accountNumber;
  final String accountName;
  final double amount;
  final String? note;

  const ScheduleConfigScreen({
    Key? key,
    required this.bank,
    required this.accountNumber,
    required this.accountName,
    required this.amount,
    this.note,
  }) : super(key: key);

  @override
  State<ScheduleConfigScreen> createState() => _ScheduleConfigScreenState();
}

class _ScheduleConfigScreenState extends State<ScheduleConfigScreen> {
  String _selectedFrequency = 'Harian';
  DateTime _startDate = DateTime.now();
  DateTime? _endDate;
  int? _selectedDayOfWeek;
  int? _selectedDayOfMonth;
  bool _skipHolidays = false;
  bool _skipWeekends = false;

  Future<void> _selectStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _startDate = picked;
      });
    }
  }

  Future<void> _selectEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? _startDate.add(const Duration(days: 30)),
      firstDate: _startDate,
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _endDate = picked;
      });
    }
  }

  void _proceed() {
    // Validate based on frequency
    if (_selectedFrequency == 'Mingguan' && _selectedDayOfWeek == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih hari untuk transfer mingguan'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    if (_selectedFrequency == 'Bulanan' && _selectedDayOfMonth == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih tanggal untuk transfer bulanan'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final schedule = TransferSchedule(
      frequency: _selectedFrequency,
      startDate: _startDate,
      endDate: _endDate,
      dayOfWeek: _selectedDayOfWeek,
      dayOfMonth: _selectedDayOfMonth,
      skipHolidays: _skipHolidays,
      skipWeekends: _skipWeekends,
    );

    final transfer = Transfer(
      destinationBank: widget.bank,
      accountNumber: widget.accountNumber,
      accountName: widget.accountName,
      amount: widget.amount,
      note: widget.note,
      schedule: schedule,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmationScreen(transfer: transfer),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atur Jadwal Transfer'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Frequency Selection
                  const Text(
                    'Frekuensi Transfer',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...AppConstants.frequencies.map((freq) {
                    return RadioListTile<String>(
                      value: freq,
                      groupValue: _selectedFrequency,
                      onChanged: (value) {
                        setState(() {
                          _selectedFrequency = value!;
                          _selectedDayOfWeek = null;
                          _selectedDayOfMonth = null;
                        });
                      },
                      title: Text(freq),
                      activeColor: AppColors.primary,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    );
                  }).toList(),
                  
                  const SizedBox(height: 24),
                  
                  // Day Selection based on frequency
                  if (_selectedFrequency == 'Mingguan') ...[
                    const Text(
                      'Pilih Hari',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(7, (index) {
                        final dayIndex = index + 1;
                        final isSelected = _selectedDayOfWeek == dayIndex;
                        return ChoiceChip(
                          label: Text(AppConstants.daysOfWeek[index]),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedDayOfWeek = selected ? dayIndex : null;
                            });
                          },
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? AppColors.textWhite : AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  if (_selectedFrequency == 'Bulanan') ...[
                    const Text(
                      'Pilih Tanggal',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(31, (index) {
                        final day = index + 1;
                        final isSelected = _selectedDayOfMonth == day;
                        return ChoiceChip(
                          label: Text(day.toString()),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedDayOfMonth = selected ? day : null;
                            });
                          },
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? AppColors.textWhite : AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  // Start Date
                  const Text(
                    'Tanggal Mulai',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: _selectStartDate,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.inputBackground,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today, color: AppColors.primary),
                          const SizedBox(width: 12),
                          Text(
                            DateFormat('dd MMMM yyyy').format(_startDate),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const Spacer(),
                          const Icon(Icons.edit, color: AppColors.textSecondary, size: 20),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // End Date (Optional)
                  const Text(
                    'Tanggal Berakhir (Opsional)',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: _selectEndDate,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.inputBackground,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today, color: AppColors.primary),
                          const SizedBox(width: 12),
                          Text(
                            _endDate != null
                                ? DateFormat('dd MMMM yyyy').format(_endDate!)
                                : 'Pilih tanggal berakhir',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _endDate != null
                                  ? AppColors.textPrimary
                                  : AppColors.textSecondary,
                            ),
                          ),
                          const Spacer(),
                          if (_endDate != null)
                            IconButton(
                              icon: const Icon(Icons.clear, size: 20),
                              onPressed: () {
                                setState(() => _endDate = null);
                              },
                            )
                          else
                            const Icon(Icons.edit, color: AppColors.textSecondary, size: 20),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Options
                  const Text(
                    'Opsi Jadwal',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  SwitchListTile(
                    value: _skipWeekends,
                    onChanged: (value) {
                      setState(() => _skipWeekends = value);
                    },
                    title: const Text('Lewati Akhir Pekan'),
                    subtitle: const Text('Transfer tidak dilakukan di Sabtu-Minggu'),
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                  ),
                  
                  SwitchListTile(
                    value: _skipHolidays,
                    onChanged: (value) {
                      setState(() => _skipHolidays = value);
                    },
                    title: const Text('Lewati Hari Libur'),
                    subtitle: const Text('Transfer tidak dilakukan di hari libur nasional'),
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.info.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.info.withOpacity(0.3)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Icon(Icons.info_outline, color: AppColors.info, size: 20),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Transfer akan diproses otomatis sesuai jadwal yang ditentukan. Anda akan menerima notifikasi sebelum eksekusi.',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textPrimary,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: AppColors.cardBackground,
              border: Border(
                top: BorderSide(color: AppColors.border),
              ),
            ),
            child: CustomButton(
              text: 'Lanjut',
              onPressed: _proceed,
            ),
          ),
        ],
      ),
    );
  }
}