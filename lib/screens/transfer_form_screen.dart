import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/bank_model.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';
import '../widgets/input_field.dart';
import '../widgets/custom_button.dart';
import 'schedule_config_screen.dart';

class TransferFormScreen extends StatefulWidget {
  final Bank selectedBank;

  const TransferFormScreen({
    Key? key,
    required this.selectedBank,
  }) : super(key: key);

  @override
  State<TransferFormScreen> createState() => _TransferFormScreenState();
}

class _TransferFormScreenState extends State<TransferFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _accountNumberController = TextEditingController();
  final _accountNameController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  
  bool _isScheduled = false;
  bool _isLoadingAccountName = false;

  void _simulateAccountNameCheck() async {
    if (_accountNumberController.text.length >= 10) {
      setState(() => _isLoadingAccountName = true);
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      setState(() {
        _accountNameController.text = 'NONI (Nomor Rekening)';
        _isLoadingAccountName = false;
      });
    }
  }

  String? _validateAccountNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nomor rekening tidak boleh kosong';
    }
    if (value.length < 10) {
      return 'Nomor rekening minimal 10 digit';
    }
    return null;
  }

  String? _validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nominal tidak boleh kosong';
    }
    
    final amount = double.tryParse(value.replaceAll('.', '').replaceAll(',', ''));
    if (amount == null) {
      return 'Nominal tidak valid';
    }
    
    if (amount < AppConstants.minTransferAmount) {
      return 'Nominal minimal ${_formatCurrency(AppConstants.minTransferAmount)}';
    }
    
    if (amount > AppConstants.maxTransferAmount) {
      return 'Nominal maksimal ${_formatCurrency(AppConstants.maxTransferAmount)}';
    }
    
    return null;
  }

  String _formatCurrency(double amount) {
    return 'IDR ${amount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )}';
  }

  void _onAmountChanged(String value) {
    final cleanValue = value.replaceAll('.', '');
    if (cleanValue.isEmpty) return;
    
    final amount = int.tryParse(cleanValue);
    if (amount != null) {
      final formatted = amount.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (Match m) => '${m[1]}.',
      );
      
      _amountController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  void _proceed() {
    if (_formKey.currentState!.validate()) {
      if (_accountNameController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Mohon tunggu validasi nomor rekening'),
            backgroundColor: AppColors.warning,
          ),
        );
        return;
      }

      final amount = double.parse(
        _amountController.text.replaceAll('.', '').replaceAll(',', ''),
      );

      if (_isScheduled) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ScheduleConfigScreen(
              bank: widget.selectedBank,
              accountNumber: _accountNumberController.text,
              accountName: _accountNameController.text,
              amount: amount,
              note: _noteController.text.isEmpty ? null : _noteController.text,
            ),
          ),
        );
      } else {
        // Go to confirmation for one-time transfer
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('One-time transfer flow (to be implemented)'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bank Lain (Rupiah)'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Selected Bank
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.account_balance,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Nama Bank',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.selectedBank.name,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.favorite_border),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Account Number
                    InputField(
                      label: 'Rekening Penerima',
                      hint: 'Ketik atau pilih nomor rekening',
                      controller: _accountNumberController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(16),
                      ],
                      validator: _validateAccountNumber,
                      onChanged: (value) {
                        if (value.length >= 10) {
                          _simulateAccountNameCheck();
                        } else {
                          setState(() {
                            _accountNameController.clear();
                          });
                        }
                      },
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Account Name (Auto-filled)
                    InputField(
                      label: 'Nama Rekening',
                      controller: _accountNameController,
                      readOnly: true,
                      suffixIcon: _isLoadingAccountName
                          ? const Padding(
                              padding: EdgeInsets.all(12),
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : null,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Amount
                    InputField(
                      label: 'Nominal Transfer',
                      hint: 'Masukkan nominal',
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      prefixIcon: const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'IDR',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      validator: _validateAmount,
                      onChanged: _onAmountChanged,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Note
                    InputField(
                      label: 'Pesan (opsional)',
                      hint: 'Masukkan pesan',
                      controller: _noteController,
                      maxLength: 100,
                      maxLines: 3,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Schedule Toggle
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.schedule,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Jadwalkan Transfer',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Transfer otomatis sesuai jadwal',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: _isScheduled,
                            onChanged: (value) {
                              setState(() => _isScheduled = value);
                            },
                            activeColor: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Info Box
                    if (_isScheduled)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.info.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.info.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Icon(
                              Icons.info_outline,
                              color: AppColors.info,
                              size: 20,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Transfer terjadwal akan diproses otomatis sesuai jadwal yang Anda tentukan. OTP diperlukan saat pembuatan jadwal.',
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
      ),
    );
  }

  @override
  void dispose() {
    _accountNumberController.dispose();
    _accountNameController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }
}