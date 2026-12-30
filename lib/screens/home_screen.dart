import 'package:expense_tracker/screens/history_screen.dart';
import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'add_expense.dart';

class HomeScreen extends StatefulWidget {
  final List<Expense> expenses;

  const HomeScreen({
    super.key,
    required this.expenses,
  });
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
  String formatAmount(int amount){
    return amount.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
  }

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context){
    final today = DateTime.now();
    final todayExpenses = widget.expenses.where((expense){
      return expense.date.day == today.day &&
          expense.date.month == today.month &&
          expense.date.year == today.year;
    }).toList().reversed.toList();

    final now = DateTime.now();
    final monthExpense = widget.expenses.where((expense){
      return expense.date.month == now.month &&
        expense.date.year == now.year;
    }).toList();
    final monthName = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ][now.month -1];

    final totalSpent = monthExpense.fold(
      0,
          (sum, expense) => sum + expense.amount,
    );

    final foodTotal = monthExpense
        .where((expense) => expense.category == "Food")
        .fold(0, (sum, expense) => sum + expense.amount);

    final transportTotal = monthExpense
        .where((expense) => expense.category == "Transport")
        .fold(0, (sum, expense) => sum + expense.amount);

    final shoppingTotal = monthExpense
        .where((expense) => expense.category == "Shopping")
        .fold(0, (sum, expense) => sum + expense.amount);

    final billTotal = monthExpense
        .where((expense) => expense.category == "Bills")
        .fold(0, (sum, expense) => sum + expense.amount);

      return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: Text(
              "Expense Tracker",
            style: TextStyle(
              fontSize: 24,
            ),
          ),
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context)=> HistoryScreen(
                              expenses: widget.expenses,
                          ),
                      ),
                  );
                },
                icon: const Icon(Icons.history_rounded),
            )
          ],
        ),
        body: Padding(
            padding: EdgeInsets.only(top: 20, left: 20, right: 20),

          // Total Spent Card
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        "Total Spent this Month",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.surface,
                      fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                        "Rs. ${formatAmount(totalSpent)}",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.surface,
                      fontSize: 32,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                        "$monthName ${now.year}",
                    style: TextStyle(
                      color:Theme.of(context).colorScheme.surface,
                      fontSize: 16,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Category Container
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Category Overview",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                       Expanded(
                          child: Container(
                            padding: EdgeInsets.all(15),
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surface,
                              borderRadius: BorderRadius.circular(15),
                              ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                        Icons.fastfood_rounded,
                                        size: 20,
                                        color: Theme.of(context).colorScheme.secondary,
                                      ),
                                    SizedBox(width: 10),
                                    Text(
                                        "Food",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Center(
                                  child: Text(
                                    "Rs. ${formatAmount(foodTotal)}",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                       ),

                      SizedBox(width: 20),

                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(15),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.local_taxi_rounded,
                                    size: 20,
                                    color: Theme.of(context).colorScheme.secondary,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    "Transport",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Center(
                                child: Text(
                                  "Rs. ${formatAmount(transportTotal)}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(15),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                      Icons.receipt_long_outlined,
                                        size: 20,
                                        color: Theme.of(context).colorScheme.secondary,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                      "Bill",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Center(
                              child: Text(
                                "Rs. ${formatAmount(billTotal)}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(15),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                      Icons.shopping_cart_rounded,
                                        size: 20,
                                        color: Theme.of(context).colorScheme.secondary,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    "Shopping",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                  )
                                ],
                              ),
                              SizedBox(height: 8),
                              Center(
                                child: Text(
                                  "Rs. ${formatAmount(shoppingTotal)}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Recent Expenses

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                    "Recent Expenses",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.surface,
                  ),
                ),
              ),
              SizedBox(height: 15),
              // Cards
              Expanded(
                child: todayExpenses.isEmpty
                  ? Center(
                  child: Text(
                      "No expenses yet!",
                    style: TextStyle(
                      fontSize: 22,
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                )
                : ListView.builder(
                  itemCount: todayExpenses.length,
                  itemBuilder: (context, index){
                    final expense = todayExpenses[index];
                      return Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(15),
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.circular(15),
                        ),
                         child: Row(
                           children: [
                             Icon(
                               expense.category == "Food"
                                ? Icons.fastfood_rounded
                                  : expense.category == "Transport"
                                    ? Icons.local_taxi_rounded
                                      : expense.category == "Shopping"
                                        ? Icons.shopping_cart_rounded
                                          : expense.category == "Bills"
                                            ? Icons.receipt_long_rounded
                                              : Icons.category_rounded,
                               color: Theme.of(context).colorScheme.secondary,
                               size: 30,
                             ),
                             const SizedBox(width: 15),
                              Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    expense.title,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    expense.category,
                                    style: TextStyle(
                                      fontSize: 14
                                    ),
                                  ),
                                  SizedBox(height: 3),
                                  Text(
                                      "Today",
                                    style: const TextStyle(
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                             const Spacer(),
                             
                             Text(
                               "Rs. ${formatAmount(expense.amount)}",
                               style: const TextStyle(
                                 fontSize: 16,
                                 fontWeight: FontWeight.bold,
                               ),
                             ),
                             IconButton(
                                 onPressed: () async {
                                   final result = await Navigator.push(
                                     context,
                                     MaterialPageRoute(
                                       builder: (context) => AddExpenseScreen(
                                         expenses: widget.expenses,
                                         expenseToEdit: expense,
                                         ),
                                       ),
                                   );
                                   if(result == true){
                                     setState(() {});
                                   }
                                 },
                                 icon: Icon(Icons.edit_outlined),
                                 color: Theme.of(context).colorScheme.primary,
                             ),
                             IconButton(
                               onPressed: () async {
                                 final confirm = await showDialog<bool>(
                                   context: context,
                                   builder: (context) {
                                     return AlertDialog(
                                       title: const Text("Delete Expense"),
                                       content: const Text(
                                         "Are you sure you want to delete this expense?",
                                       ),
                                       actions: [
                                         TextButton(
                                           onPressed: () {
                                             Navigator.pop(context, false);
                                           },
                                           child: const Text("Cancel"),
                                         ),
                                         TextButton(
                                           onPressed: () {
                                             Navigator.pop(context, true);
                                           },
                                           child: const Text("Delete"),
                                         ),
                                       ],
                                     );
                                   },
                                 );

                                 if (confirm == true) {
                                   setState(() {
                                     widget.expenses.removeWhere(
                                         (item) => item.id == expense.id,
                                     );
                                   });
                                 }
                               },
                                 icon: const Icon(Icons.delete_outline_rounded),
                                 color: Theme.of(context).colorScheme.error,
                             ),
                           ],
                         ),
                      );
                    }
                ),
              ),
            ],
          ),
        ),

        // Floating button
        floatingActionButton: FloatingActionButton(
            onPressed: () async{
              final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>AddExpenseScreen(
                      expenses: widget.expenses,
                    ),
                  ),
              );
              if(result==true){
                setState(() {

                });
              }
            },
          child: Icon(Icons.add),
        ),
      );
  }
}