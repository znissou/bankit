import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/models/transaction_model.dart';
import 'widgets/credit_cards_section.dart';
import 'widgets/transactions_section.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool _showAllTransactions = false;

  final List<TransactionModel> transactions = [
    TransactionModel(
      id: 'tx_123',
      type: TransactionType.payment,
      amount: 45.80,
      description: 'Carrefour Market',
      dateTime: 'Today, 14:30',
      category: 'Grocery',
      icon: Icons.shopping_cart_outlined,
    ),
    TransactionModel(
      id: 'tx_124',
      type: TransactionType.payment,
      amount: 120.50,
      description: 'Electric Bill',
      dateTime: 'Yesterday, 09:15',
      category: 'Utilities',
      icon: Icons.lightbulb_outline,
    ),
    TransactionModel(
      id: 'tx_125',
      type: TransactionType.deposit,
      amount: 2500.00,
      description: 'Salary Deposit',
      dateTime: 'Jan 15, 08:00',
      category: 'Income',
      icon: Icons.attach_money,
    ),
    TransactionModel(
      id: 'tx_126',
      type: TransactionType.payment,
      amount: 15.99,
      description: 'Netflix',
      dateTime: 'Jan 14, 20:00',
      category: 'Subscription',
      icon: Icons.movie_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total Balance",
                      style: context.textStyles.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "\$12,450.00",
                      style: context.textStyles.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
                height: _showAllTransactions ? 0 : 400,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _showAllTransactions ? 0.0 : 1.0,
                  child: _showAllTransactions
                      ? const SizedBox.shrink()
                      : const CreditCardsSection(),
                ),
              ),
              TransactionsSection(
                transactions: transactions,
                showAll: _showAllTransactions,
                onToggleView: () => setState(
                  () => _showAllTransactions = !_showAllTransactions,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
