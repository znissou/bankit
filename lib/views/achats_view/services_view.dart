import 'package:flutter/material.dart';
import 'widgets/section_header.dart';
import 'widgets/bill_payments_grid.dart';
import 'widgets/transfers_list.dart';
import 'widgets/financing_section.dart';
import 'widgets/additional_services_list.dart';

class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Services"),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: "Bill Payments"),
            const SizedBox(height: 16),
            const BillPaymentsGrid(),
            const SizedBox(height: 32),
            const SectionHeader(title: "Transfers"),
            const SizedBox(height: 16),
            const TransfersList(),
            const SizedBox(height: 32),
            const SectionHeader(title: "Financing & Products"),
            const SizedBox(height: 16),
            const FinancingSection(),
            const SizedBox(height: 32),
            const SectionHeader(title: "More Services"),
            const SizedBox(height: 16),
            const AdditionalServicesList(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
