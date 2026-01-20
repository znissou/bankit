import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/models/transaction_model.dart';
import 'transaction_item.dart';

class TransactionsSection extends StatelessWidget {
  final List<TransactionModel> transactions;
  final bool showAll;
  final VoidCallback onToggleView;

  const TransactionsSection({
    super.key,
    required this.transactions,
    required this.showAll,
    required this.onToggleView,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recent Transactions",
                style: context.textStyles.headlineSmall,
              ),
              TextButton(
                onPressed: onToggleView,
                child: Text(
                  showAll ? "Show Less" : "View All",
                  style: TextStyle(
                    color: context.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 400),
            crossFadeState: showAll ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            firstChild: _buildRecentTransactionsList(),
            secondChild: _buildAllTransactionsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentTransactionsList() {
    return Column(
      children: transactions
          .take(3)
          .map(
            (transaction) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TransactionItem(transaction: transaction, isCompact: true),
            ),
          )
          .toList(),
    );
  }

  Widget _buildAllTransactionsList() {
    return Column(
      children: [
        ...transactions.map(
          (transaction) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TransactionItem(transaction: transaction, isCompact: false),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
