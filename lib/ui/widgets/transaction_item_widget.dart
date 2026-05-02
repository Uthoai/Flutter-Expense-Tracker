import 'package:flutter/material.dart';
import 'package:expense_tracker/models/transaction_model.dart';


class TransactionItemWidget extends StatelessWidget {
  final TransactionModel transactionModel;

  const TransactionItemWidget({super.key, required this.transactionModel});

  @override
  Widget build(BuildContext context) {
    var selectedType = "Expense";
    selectedType = transactionModel.category;

    Color categoryColor, categoryColorBG;
    var icon;
    categoryColor = Colors.white;
    categoryColorBG = Colors.white;
    icon = Icons.trending_up;

    switch (selectedType) {
      case "Expense":
        categoryColor = const Color(0xCCE7000B);
        categoryColorBG = const Color(0xCCFFE2E2);
        icon = Icons.trending_up;
        break;
      case "Income":
        categoryColor = const Color(0xCC009966);
        categoryColorBG = const Color(0xCCD0FAE5);
        icon = Icons.trending_down;
        break;
      case "Due":
        categoryColor = const Color(0xCCE17100);
        categoryColorBG = const Color(0xCCFEF3C6);
        icon = Icons.access_time;
        break;
      case "Loan":
        categoryColor = const Color(0xCC4F39F6);
        categoryColorBG = const Color(0xCCE0E7FF);
        icon = Icons.account_balance_wallet_outlined;
        break;
    }


    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Transaction Icon
                Container(
                  width: 48,
                  height: 48,
                  padding: const EdgeInsets.only(right: 0.02),
                  decoration: ShapeDecoration(
                    color: categoryColorBG,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: categoryColor,
                    size: 24,
                  ),
                ),

                SizedBox(width: 12.0),

                // Category Item, Type..
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transactionModel.categoryItem,
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF101828)
                      ),
                    ),

                    Row(
                      children: [
                        Container(
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            color: categoryColorBG,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                            ),
                            child: Text(
                              transactionModel.category.toString().toUpperCase(),
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.bold,
                                color: categoryColor,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 8.0),

                        Text(
                          '${transactionModel.date} ${transactionModel.time}',
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6A7282)
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            // Amount
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              child: Center(
                child: Text(
                  "\$${transactionModel.amount.toString()}",
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: categoryColor,
                  ),
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
