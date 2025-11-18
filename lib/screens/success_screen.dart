import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transfer_model.dart';
import '../utils/colors.dart';
import '../widgets/custom_button.dart';
import 'home_screen.dart';

class SuccessScreen extends StatelessWidget {
  final Transfer transfer;

  const SuccessScreen({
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

  String _generateTransactionId() {
    final now = DateTime.now();
    return 'MB131${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final transactionId = _generateTransactionId();
    final transactionTime = DateFormat('dd/MM/yyyy HH:mm:ss').format(DateTime.now());
    final schedule = transfer.schedule;

    return WillPopScope(
      onWillPop: () async {
        // Prevent back button, force use bottom buttons
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('Transaction Information'),
          actions: [
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    
                    // Success Icon
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        size: 60,
                        color: AppColors.success,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    const Text(
                      'Sukses!',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.success,
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    Text(
                      schedule != null
                          ? 'Transaksi Anda telah berhasil dijadwalkan'
                          : 'Transaksi Transfer ke NONI sejumlah ${_formatCurrency(transfer.amount)} berhasil',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Transaction Details Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          // OCTO Logo placeholder
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'OCTO',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textWhite,
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: 24),
                          
                          const Text(
                            'NOMINAL',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          
                          const SizedBox(height: 8),
                          
                          Text(
                            _formatCurrency(transfer.amount),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          
                          const SizedBox(height: 24),
                          const Divider(),
                          const SizedBox(height: 16),
                          
                          _buildDetailRow('Transfer ke:', transfer.accountName),
                          const SizedBox(height: 12),
                          _buildDetailRow('${transfer.destinationBank.name}:', transfer.accountNumber),
                          
                          if (schedule != null) ...[
                            const SizedBox(height: 12),
                            _buildDetailRow('Jenis Transfer:', 'BI-FAST (Terjadwal)'),
                            const SizedBox(height: 12),
                            _buildDetailRow('Frekuensi:', schedule.getFrequencyDescription()),
                          ] else ...[
                            const SizedBox(height: 12),
                            _buildDetailRow('Jenis Transfer:', 'BI-FAST'),
                          ],
                          
                          const SizedBox(height: 12),
                          _buildDetailRow('Waktu Transaksi:', transactionTime),
                          const SizedBox(height: 12),
                          _buildDetailRow('ID Transaksi:', transactionId),
                          const SizedBox(height: 12),
                          _buildDetailRow('Transfer dari:', 'NONI'),
                          const SizedBox(height: 12),
                          _buildDetailRow('Nomor Referensi:', 'M00900461365 ↗'),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Notification banner
                    if (schedule != null)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.info.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.info.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.notifications_active, color: AppColors.info, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Notifikasi Aktif',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Anda akan menerima notifikasi sebelum eksekusi transfer (H-${schedule.frequency == 'Harian' ? '1' : schedule.frequency == 'Mingguan' ? '1' : '3'})',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            
            // Bottom Actions
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.cardBackground,
                border: Border(
                  top: BorderSide(color: AppColors.border),
                ),
              ),
              child: Column(
                children: [
                  CustomButton(
                    text: 'Transfer Baru',
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                        (route) => false,
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    text: 'Detail ↗',
                    isOutlined: true,
                    onPressed: () {
                      // Show detail dialog or navigate to detail screen
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}