import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/colors.dart';
import 'package:bankit/models/atm_model.dart';

class LocationDetailsSection extends StatelessWidget {
  final AtmModel location;
  final VoidCallback onClose;
  final bool isDark;

  const LocationDetailsSection({
    super.key,
    required this.location,
    required this.onClose,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: context.cardColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.overlayLight(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      location.name,
                      style: context.textStyles.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      location.type == LocationType.bankBranch
                          ? "Bank Branch"
                          : "ATM 24/7",
                      style: TextStyle(
                        color: context.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: onClose,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const Divider(height: 30),
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 20,
                  color: context.textStyles.bodyMedium?.color,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    location.address,
                    style: context.textStyles.bodyMedium,
                    maxLines: 2,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: location.isOpen
                        ? (isDark
                              ? AppColors.successDarkModeLight
                              : AppColors.successLight)
                        : (isDark
                              ? AppColors.errorDarkModeLight
                              : AppColors.errorLight),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    location.isOpen ? "Open" : "Closed",
                    style: TextStyle(
                      color: location.isOpen
                          ? (isDark
                                ? AppColors.successDarkMode
                                : AppColors.success)
                          : (isDark
                                ? AppColors.errorDarkMode
                                : AppColors.error),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.directions),
                label: const Text("Get Directions"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
