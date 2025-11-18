import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transfer_model.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/transaction_card.dart';
import 'otp_screen.dart';

class ConfirmationScreen extends StatelessWidget {
  final Transfer transfer;

  const ConfirmationScreen({
    Key? key,
    required this.transfer,
  }) : super(key: key);

  String _formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'IDR ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    final schedule = transfer.schedule;
    final requiresOTP = transfer.amount >= AppConstants.otpThreshold;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ringkasan'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Amount Display
                  Center(
                    child: Column(
                      children: [
                        const Text(
                          'NOMINAL',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _formatCurrency(transfer.amount),
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Transfer Details
                  const Text(
                    'Detail Transfer',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  InfoCard(
                    label: 'Bank Tujuan',
                    value: transfer.destinationBank.name,
                    icon: Icons.account_balance,
                  ),
                  const SizedBox(height: 12),
                  
                  InfoCard(
                    label: 'Nomor Rekening',
                    value: transfer.accountNumber,
                    icon: Icons.credit_card,
                  ),
                  const SizedBox(height: 12),
                  
                  InfoCard(
                    label: 'Nama Penerima',
                    value: transfer.accountName,
                    icon: Icons.person,
                  ),
                  
                  if (transfer.note != null) ...[
                    const SizedBox(height: 12),
                    InfoCard(
                      label: 'Pesan',
                      value: transfer.note!,
                      icon: Icons.note,
                    ),
                  ],
                  
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 24),
                  
                  // Schedule Details
                  if (schedule != null) ...[
                    const Text(
                      'Detail Jadwal',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    InfoCard(
                      label: 'Frekuensi',
                      value: schedule.getFrequencyDescription(),
                      icon: Icons.repeat,
                    ),
                    const SizedBox(height: 12),
                    
                    InfoCard(
                      label: 'Tanggal Mulai',
                      value: DateFormat('dd MMMM yyyy').format(schedule.startDate),
                      icon: Icons.calendar_today,
                    ),
                    
                    if (schedule.endDate != null) ...[
                      const SizedBox(height: 12),
                      InfoCard(
                        label: 'Tanggal Berakhir',
                        value: DateFormat('dd MMMM yyyy').format(schedule.endDate!),
                        icon: Icons.event,
                      ),
                    ],
                    
                    const SizedBox(height: 12),
                    
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.settings, color: AppColors.textSecondary, size: 20),
                              SizedBox(width: 12),
                              Text(
                                'Opsi Jadwal',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (schedule.skipWeekends)
                            const Padding(
                              padding: EdgeInsets.only(bottom: 4),
                              child: Text(
                                '• Lewati akhir pekan',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          if (schedule.skipHolidays)
                            const Text(
                              '• Lewati hari libur',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          if (!schedule.skipWeekends && !schedule.skipHolidays)
                            const Text(
                              'Tidak ada opsi khusus',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                  ],
                  
                  // Transfer Info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.info_outline, color: AppColors.textSecondary, size: 20),
                            SizedBox(width: 12),
                            Text(
                              'Informasi Transfer',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow('Jenis Transfer', 'BI-FAST'),
                        const SizedBox(height: 8),
                        _buildInfoRow('Total Nominal', _formatCurrency(transfer.amount)),
                        const SizedBox(height: 8),
                        _buildInfoRow('Biaya Admin', 'IDR 0'),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // OTP Warning
                  if (requiresOTP || schedule != null)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.warning.withOpacity(0.3)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.security, color: AppColors.warning, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              requiresOTP
                                  ? 'Transfer dengan nominal > ${_formatCurrency(AppConstants.otpThreshold)} memerlukan verifikasi OTP'
                                  : 'Pembuatan jadwal transfer memerlukan verifikasi OTP',
                              style: const TextStyle(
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
              text: 'Konfirmasi',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OtpScreen(transfer: transfer),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}