import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'credit_card.dart';

class CreditCardsSection extends StatelessWidget {
  const CreditCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "My Wallet",
                  style: context.textStyles.headlineSmall,
                ),
                Icon(
                  Icons.more_horiz,
                  color: context.textStyles.bodyMedium?.color,
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 330,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 10),
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 25.0),
                  );
                }
                return CreditCard(index: index);
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(width: index == 0 ? 20 : 16);
              },
            ),
          ),
        ],
      ),
    );
  }
}
