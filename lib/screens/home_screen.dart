import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';
import '../widgets/transaction_card.dart';
import 'transfer_type_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OCTO'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card with Balance
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withOpacity(0.85),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                boxShadow: AppColors.elevatedShadow,
              ),
              padding: EdgeInsets.all(Spacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selamat siang, NONII',
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: Spacing.md),
                  Container(
                    padding: EdgeInsets.all(Spacing.md),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'E-Wallet',
                          style: TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: Spacing.xs),
                        const Text(
                          'OCTO Pay (••••3433)',
                          style: TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: Spacing.sm),
                        Row(
                          children: [
                            const Icon(
                              Icons.remove_red_eye_outlined,
                              color: AppColors.textWhite,
                              size: 16,
                            ),
                            SizedBox(width: Spacing.xs),
                            const Text(
                              'IDR •••',
                              style: TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.white.withOpacity(0.2),
                                padding: EdgeInsets.symmetric(
                                  horizontal: Spacing.md,
                                  vertical: 6,
                                ),
                              ),
                              child: const Text(
                                'Isi Ulang',
                                style: TextStyle(
                                  color: AppColors.textWhite,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: Spacing.lg),
            
            // Transaction Menu
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Transaksi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: Spacing.md),
                  
                  // Quick Actions Grid - IMPROVED!
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: Spacing.md,
                    crossAxisSpacing: Spacing.sm,
                    childAspectRatio: 0.85, // ← FIX: Adjust ratio
                    children: [
                      _buildQuickAction(
                        context,
                        icon: Icons.send,
                        label: 'Transfer',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TransferTypeScreen(),
                            ),
                          );
                        },
                      ),
                      _buildQuickAction(
                        context,
                        icon: Icons.receipt_long,
                        label: 'Tagihan',
                        onTap: () {},
                      ),
                      _buildQuickAction(
                        context,
                        icon: Icons.swap_horiz,
                        label: 'Terjadwal',
                        onTap: () {},
                      ),
                      _buildQuickAction(
                        context,
                        icon: Icons.clear,
                        label: 'Poin Xtra',
                        onTap: () {},
                      ),
                      _buildQuickAction(
                        context,
                        icon: Icons.history,
                        label: 'Terakhir',
                        onTap: () {},
                      ),
                      _buildQuickAction(
                        context,
                        icon: Icons.card_giftcard,
                        label: 'Voucher',
                        onTap: () {},
                      ),
                      _buildQuickAction(
                        context,
                        icon: Icons.redeem,
                        label: 'Cicilan',
                        onTap: () {},
                      ),
                      _buildQuickAction(
                        context,
                        icon: Icons.flash_on,
                        label: 'BI FAST',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TransferTypeScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  
                  SizedBox(height: Spacing.lg),
                  
                  // Featured Card - IMPROVED!
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      boxShadow: AppColors.cardShadow,
                    ),
                    child: TransactionCard(
                      icon: Icons.schedule,
                      title: 'Transfer Terjadwal BI-FAST',
                      subtitle: 'Atur transfer otomatis sesuai kebutuhan',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TransferTypeScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  
                  SizedBox(height: Spacing.lg),
                  
                  const Text(
                    'Berita & Promosi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: Spacing.md),
                  
                  // Promo Banner - IMPROVED!
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primary.withOpacity(0.1),
                          AppColors.primary.withOpacity(0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.border),
                      boxShadow: AppColors.softShadow,
                    ),
                    child: const Center(
                      child: Text(
                        'Promo Banner',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: Spacing.lg),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min, // ← FIX: Prevent overflow
        children: [
          Container(
            width: 52, // ← FIX: Smaller size
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppRadius.md),
              boxShadow: AppColors.softShadow,
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 24, // ← FIX: Smaller icon
            ),
          ),
          SizedBox(height: Spacing.sm),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10, // ← FIX: Smaller font
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}