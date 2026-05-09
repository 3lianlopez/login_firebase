import 'package:flutter/material.dart';
import 'package:login_firebase/home/widgets/summary_cards/savings_card.dart';
import 'package:login_firebase/home/widgets/summary_cards/monthly_expense_card.dart';
import 'package:login_firebase/home/widgets/summary_cards/last_invoice_card.dart';

/// Fila con las 3 tarjetas de resumen.
class SummaryCardsRow extends StatelessWidget {
  const SummaryCardsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: SavingsCard()),
        SizedBox(width: 10),
        Expanded(child: MonthlyExpenseCard()),
        SizedBox(width: 10),
        Expanded(child: LastInvoiceCard()),
      ],
    );
  }
}
