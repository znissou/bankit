import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:bankit/colors.dart';
import 'package:bankit/extensions.dart';
import 'package:google_fonts/google_fonts.dart';

class CreditCard extends StatefulWidget {
  final int index;
  const CreditCard({super.key, required this.index});

  @override
  State<CreditCard> createState() => _CreditCardState();
}

class _CreditCardState extends State<CreditCard> {
  bool isFrozen = false;

  @override
  Widget build(BuildContext context) {
    final bool isPrimary = widget.index == 1;
    final gradientColors = isPrimary
        ? [AppColors.cardGradientIndigoStart, AppColors.cardGradientIndigoEnd]
        : [AppColors.cardGradientDarkStart, AppColors.cardGradientDarkEnd];

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 1.0, end: isFrozen ? 0.98 : 1.0),
            duration: const Duration(milliseconds: 300),
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: Container(
              width: 340,
              height: 215,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: gradientColors,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: gradientColors.last.withOpacity(0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    Positioned(
                      right: -50,
                      top: -50,
                      child: CircleAvatar(
                        radius: 100,
                        backgroundColor: AppColors.overlayDark(0.05),
                      ),
                    ),
                    Positioned(
                      left: -20,
                      bottom: -80,
                      child: CircleAvatar(
                        radius: 80,
                        backgroundColor: AppColors.overlayDark(0.05),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isPrimary ? 'Platinum Debit' : 'Virtual Card',
                                style: TextStyle(
                                  color: AppColors.overlayDark(0.7),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              Row(
                                children: [
                                  _buildStatusBadge(),
                                  if (!isFrozen) ...[
                                    const SizedBox(width: 12),
                                    Icon(
                                      Icons.wifi,
                                      color: AppColors.overlayDark(0.7),
                                      size: 24,
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 45,
                                height: 35,
                                margin: const EdgeInsets.only(bottom: 15),
                                decoration: BoxDecoration(
                                  color: AppColors.chipBackground,
                                  borderRadius: BorderRadius.circular(6),
                                  gradient: const LinearGradient(
                                    colors: [
                                      AppColors.chipGradientStart,
                                      AppColors.chipGradientEnd,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Icon(
                                  Icons.memory,
                                  color: AppColors.overlayLight(0.2),
                                  size: 24,
                                ),
                              ),
                              Text(
                                '4578 •••• •••• 9632',
                                style: GoogleFonts.sourceCodePro(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                  shadows: const [
                                    Shadow(
                                      color: Color(0x1F000000),
                                      offset: Offset(0, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildLabelColumn('CARD HOLDER', 'JOHN DOE'),
                              _buildLabelColumn('EXPIRES', '09/28'),
                              const SizedBox(
                                height: 30,
                                child: Icon(
                                  Icons.credit_card,
                                  color: Colors.white,
                                  size: 36,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (isFrozen)
                      Positioned.fill(
                        child: _buildFreezeEffect(),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 340,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  icon: isFrozen ? Icons.lock_open_rounded : Icons.ac_unit,
                  label: isFrozen ? "Unfreeze" : "Freeze",
                  onTap: () => setState(() => isFrozen = !isFrozen),
                ),
                _buildActionButton(
                  icon: Icons.credit_card_outlined,
                  label: "Details",
                  onTap: () {},
                ),
                _buildActionButton(
                  icon: Icons.settings_outlined,
                  label: "Settings",
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isFrozen ? AppColors.info.withOpacity(0.2) : AppColors.success.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isFrozen ? Icons.ac_unit : Icons.check_circle,
            color: isFrozen ? AppColors.info : AppColors.success,
            size: 12,
          ),
          const SizedBox(width: 4),
          Text(
            isFrozen ? "Frozen" : "Active",
            style: TextStyle(
              color: isFrozen ? AppColors.info : AppColors.success,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabelColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.overlayDark(0.6),
            fontSize: 9,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildFreezeEffect() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.info.withOpacity(0.15),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.info.withOpacity(0.3),
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final isDark = context.isDark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkElevated : AppColors.lightElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
