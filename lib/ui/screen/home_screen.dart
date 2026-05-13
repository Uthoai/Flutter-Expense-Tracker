import 'package:flutter/material.dart';
import 'package:expense_tracker/models/transaction_model.dart';
import '../../local_db/transaction_database.dart';
import '../../utils/app_colors.dart';
import '../../utils/asset_path.dart';
import '../../utils/constants.dart';
import '../widgets/transaction_item_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreen();
  }
}

class _HomeScreen extends State<HomeScreen> {
  var income = 0.0;
  var expense = 0.0;
  var due = 0.0;
  var loan = 0.0;
  var balance = 0.0;

  final List<_TabItem> tabs = [
    _TabItem(
      type: TransactionType.expense,
      title: "Expense",
      icon: Icons.trending_up,
    ),
    _TabItem(
      type: TransactionType.income,
      title: "Income",
      icon: Icons.trending_down,
    ),
    _TabItem(type: TransactionType.due, title: "Due", icon: Icons.access_time),
    _TabItem(
      type: TransactionType.loan,
      title: "Loan",
      icon: Icons.account_balance_wallet_outlined,
    ),
  ];

  List<TransactionModel> transactionsList = [];
  List<String> categoryItemList = [];


  Future<void> refreshTransactions() async {
    transactionsList = await TransactionDatabase.getAllTransactions();

    income = 0;
    expense = 0;
    due = 0;
    loan = 0;

    for (var item in transactionsList) {
      switch (item.category) {
        case "Income":
          income += item.amount;
          break;

        case "Expense":
          expense += item.amount;
          break;

        case "Due":
          due += item.amount;
          break;

        case "Loan":
          loan += item.amount;
          break;
      }
    }

    balance = income - expense - loan + due;

    setState(() {});
  }

  Future<void> insertTransaction(TransactionModel transactionModel) async {
    await TransactionDatabase.insertTransaction(transactionModel);
    refreshTransactions();
  }

  Future<void> deleteTransaction(int id) async {
    await TransactionDatabase.deleteTransaction(id);
    refreshTransactions();
  }

  @override
  void initState() {
    super.initState();
    refreshTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expense Tracker"), centerTitle: true),
      body: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0029BC), Color(0xFF0B71E4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Net Balance",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    Text(
                      "+\$$balance",
                      style: TextStyle(fontSize: 40, color: Colors.white),
                    ),
                    // income, expense summery
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.white, width: 1),
                              color: Color(0x1AFFFFFF),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.trending_up,
                                        color: Color(0xCCFFFFFF),
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "Income",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Color(0xCCFFFFFF),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "\$$income",
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.white, width: 1),
                              color: Color(0x1AFFFFFF),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.trending_down,
                                        color: Color(0xCCFFFFFF),
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "Expense",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Color(0xCCFFFFFF),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "\$$expense",
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),
                    // Due, Loan summery
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.white, width: 1),
                              color: Color(0x1AFFFFFF),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.access_time_outlined,
                                        color: Color(0xCCFFFFFF),
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "Due",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Color(0xCCFFFFFF),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "\$$due",
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.white, width: 1),
                              color: Color(0x1AFFFFFF),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.local_atm,
                                        color: Color(0xCCFFFFFF),
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "Loan",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Color(0xCCFFFFFF),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "\$$loan",
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Text(
                "Recent Transactions",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: transactionsList.length,
                itemBuilder: (context, index) {
                  final transaction = transactionsList[index];

                  return Dismissible(
                    key: Key(transaction.id.toString()),

                    // 2. The background shows when swiping (usually red for delete)
                    direction: DismissDirection.endToStart, // Only right-to-left
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Icon(Icons.delete, color: Colors.white,),
                    ),

                    // 3. Logic to handle the deletion
                    onDismissed: (direction) {
                      // Remove from the list (Local State)
                      setState(() {
                        transactionsList.removeAt(index);
                      });

                      // Delete from Database (Asynchronous)
                      deleteTransaction(transaction.id!);

                      // Optional: Show a snackbar
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${transaction.categoryItem} deleted")),
                      );
                    },

                    child: TransactionItemWidget(
                      transactionModel: transaction,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF0029BC),
        onPressed: () {
          bottomSheet(context);
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // BottomSheet Section
  TransactionType selectedType = TransactionType.expense;
  TextEditingController amountTextEditing = TextEditingController();
  TextEditingController descriptionTextEditing = TextEditingController();

  var selectedCategory;
  var selectedCategoryItem;
  var amount = 0.0;
  var description = '';

  void bottomSheet(BuildContext context) {

    categoryItemList = expenseTypeList;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModeState) {

            Color gradientColor1, gradientColor2, categoryColor;
            var icon;

            switch (selectedType) {
              case TransactionType.expense:
                gradientColor1 = AppColors.gradientColorRed1;
                gradientColor2 = AppColors.gradientColorRed2;
                categoryColor = const Color(0xCCE7000B);
                icon = Icons.trending_up;
                categoryItemList = expenseTypeList;
                selectedCategory = "Expense";
                break;
              case TransactionType.income:
                gradientColor1 = AppColors.gradientColorGreen1;
                gradientColor2 = AppColors.gradientColorGreen2;
                categoryColor = const Color(0xFF009966);
                icon = Icons.trending_down;
                categoryItemList = incomeTypeList;
                selectedCategory = "Income";
                break;
              case TransactionType.due:
                gradientColor1 = AppColors.gradientColorOrange1;
                gradientColor2 = AppColors.gradientColorOrange2;
                categoryColor = const Color(0xFFE17100);
                icon = Icons.access_time;
                categoryItemList = dueTypeList;
                selectedCategory = "Due";
                break;
              case TransactionType.loan:
                gradientColor1 = AppColors.gradientColorLavender1;
                gradientColor2 = AppColors.gradientColorLavender2;
                categoryColor = const Color(0xFF4F39F6);
                icon = Icons.account_balance_wallet_outlined;
                categoryItemList = loanTypeList;
                selectedCategory = "Loan";
                break;
              default:
                gradientColor1 = Colors.blue;
                gradientColor2 = Colors.blueAccent;
                categoryColor = Colors.white;
            }

            return Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(14),
                          topRight: Radius.circular(14),
                        ),
                        gradient: LinearGradient(
                          colors: [gradientColor1, gradientColor2],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: ShapeDecoration(
                                    color: Colors.white.withOpacity(0.20),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: Icon(
                                    icon,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Add Transaction',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      'Record your expense',
                                      style: TextStyle(
                                        color: Color(0xCCFFFEFE),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Select Category Type
                            Container(
                              decoration: ShapeDecoration(
                                color: Colors.white.withOpacity(0.20),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Row(
                                  children: tabs.map((tab) {
                                    final bool isSelected =
                                        selectedType == tab.type;
                                    return Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          // 3. Update selection and trigger the local rebuild
                                          setModeState(() {
                                            selectedType = tab.type;
                                            selectedCategoryItem = null;
                                          });
                                        },
                                        child: AnimatedContainer(
                                          duration: const Duration(
                                            milliseconds: 250,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? Colors.white
                                                : Colors.transparent,
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                tab.icon,
                                                color: isSelected
                                                    ? Colors.black87
                                                    : Colors.white,
                                              ),
                                              Text(
                                                tab.title,
                                                style: TextStyle(
                                                  color: isSelected
                                                      ? Colors.black87
                                                      : Colors.white,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // text label amount
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 0, 8),
                      child: Text(
                        "Amount *",
                        style: TextStyle(
                          color: AppColors.textTitle,
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    //Amount Text Field
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: TextFormField(
                        controller: amountTextEditing,
                        autofocus: false,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,

                        maxLength: 10,
                        maxLines: 1,
                        minLines: 1,

                        style: const TextStyle(
                          fontSize: 24.0,
                          color: AppColors.fieldText,
                        ),

                        decoration: InputDecoration(
                          // Labels and Hints
                          labelText: "amountTextEditing",
                          labelStyle: const TextStyle(color: Colors.grey),

                          // Icons
                          prefixIcon: const Icon(Icons.attach_money),

                          // Background & Fill
                          filled: true,
                          fillColor: Color(0xFFF9FAFB),

                          // Border States
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0xFFE5E7EB),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFFE5E7EB),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),

                        onChanged: (value) => {amount = double.parse(value)},
                        onFieldSubmitted: (value) => {},
                      ),
                    ),

                    // text label category
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AssetPath.categoryItem,
                            semanticsLabel: 'categoryItem',
                            width: 20,
                            height: 20,
                          ),
                          SizedBox(width: 8.0),
                          Text(
                            "Category *",
                            style: TextStyle(
                              color: AppColors.textTitle,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 8.0),
                    // list category items
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: categoryItemList.asMap().entries.map((entry) {
                          final index = entry.key;
                          final item = entry.value;
                          final bool isItemSelected =
                              selectedCategoryItem == item;

                          return GestureDetector(
                            onTap: () {
                              setModeState(() {
                                selectedCategoryItem = item;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              decoration: ShapeDecoration(
                                color: isItemSelected
                                    ? categoryColor
                                    : AppColors.bg,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(16),
                                  ),
                                ),
                              ),
                              child: Text(
                                item,
                                style: TextStyle(
                                  fontSize: 14.0,
                                  color: isItemSelected
                                      ? Colors.white
                                      : AppColors.subText,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    // text label description
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 0, 12),
                      child: Text(
                        'Description (Optional)',
                        style: TextStyle(
                          color: AppColors.textTitle,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          height: 1.43,
                        ),
                      ),
                    ),

                    // Text Field description
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: TextFormField(
                        controller: descriptionTextEditing,
                        autofocus: false,
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.text,
                        maxLines: 3,
                        minLines: 1,
                        style: const TextStyle(
                          fontSize: 18.0,
                          color: AppColors.fieldText,
                        ),

                        decoration: InputDecoration(
                          hintText: "Add notes about this transaction...",

                          filled: true,
                          fillColor: Color(0xFFF9FAFB),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0xFFE5E7EB),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0xFFE5E7EB),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),

                        onChanged: (value) => {description = value},
                        onFieldSubmitted: (value) => {},
                      ),
                    ),

                    // Summary
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(14),
                          ),
                          gradient: LinearGradient(
                            colors: [gradientColor1, gradientColor2],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                //crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(icon, color: Colors.white, size: 24),
                                  SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Summary',
                                        style: TextStyle(
                                          color: Color(0xCCFFFFFF),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          height: 1.43,
                                        ),
                                      ),

                                      Text(
                                        selectedCategory,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Text(
                                    '\$$amount',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w400,
                                      height: 1.20,
                                    ),
                                  ),
                                ],
                              ),

                              Text(
                                description,
                                style: TextStyle(
                                  color: Color(0xCCFFFFFF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  height: 1.43,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // button save and cancel
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFF3F4F6),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(
                                    color: Color(0xFF364153),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(width: 8.0),

                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  handleSave();
                                  Navigator.pop(context);
                                },
                                icon: Icon(Icons.save, color: Color(0xFF99A1AF)),
                                label: Text(
                                  "Save",
                                  style: TextStyle(
                                    color: Color(0xFF99A1AF),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFF3F4F6),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void handleSave() {
    String currentDate = "";
    String currentTime = "";

    DateTime now = DateTime.now();
    // Format: 2026-05-13
    currentDate = DateFormat('yyyy-MM-dd').format(now);
    // Format: 05:45 PM
    currentTime = DateFormat('hh:mm a').format(now);

    if (amountTextEditing.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter an amount"),
        ),
      );
      return;
    }
    else if (selectedCategoryItem == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select a category"),
        ),
      );
      return;
    }
    else {
      TransactionModel transactionModel = TransactionModel(
        category: selectedCategory,
        categoryItem: selectedCategoryItem,
        amount: amount,
        description: description,
        date: currentDate,
        time: currentTime,
      );

      insertTransaction(transactionModel);
    }

  }
}


class _TabItem {
  final TransactionType type;
  final String title;
  final IconData icon;

  _TabItem({required this.type, required this.title, required this.icon});
}
