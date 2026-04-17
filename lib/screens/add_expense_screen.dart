import 'package:flutter/material.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  String type = "OUT";
  String category = "Food";

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  final categories = ["Food", "Transport", "Shopping", "Bills", "Job", "Other"];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: Semantics(header: true, child: Text("Add Expense")),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Center(
              child: Container(
                width: constraints.maxWidth > 600 ? 450 : size.width * 0.92,
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 10),
                  ],
                ),
                child: FocusTraversalGroup(
                  policy: OrderedTraversalPolicy(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // HEADER
                      Semantics(
                        header: true,
                        child: Text(
                          "New Transaction",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Add your income or expense details",
                        style: TextStyle(
                          color: Colors.black54,
                        ), // better contrast
                      ),

                      const SizedBox(height: 20),

                      // TITLE FIELD
                      Semantics(
                        label: "Enter transaction title",
                        textField: true,
                        child: TextField(
                          controller: titleController,
                          decoration: InputDecoration(
                            labelText: "Title",
                            prefixIcon: const Icon(Icons.title),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // AMOUNT FIELD
                      Semantics(
                        label: "Enter transaction amount",
                        textField: true,
                        child: TextField(
                          controller: amountController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: "Amount",
                            prefixIcon: const Icon(Icons.attach_money),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // TYPE SELECTION
                      Semantics(
                        label: "Select transaction type",
                        child: Text(
                          "Transaction Type",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Expanded(
                            child: Semantics(
                              label: "Select Income",
                              button: true,
                              selected: type == "IN",
                              child: SizedBox(
                                height: 48,
                                child: ChoiceChip(
                                  label: const Text("INCOME"),
                                  selected: type == "IN",
                                  selectedColor: Colors.green,
                                  onSelected: (_) {
                                    setState(() => type = "IN");
                                  },
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Semantics(
                              label: "Select Expense",
                              button: true,
                              selected: type == "OUT",
                              child: SizedBox(
                                height: 48,
                                child: ChoiceChip(
                                  label: const Text("EXPENSE"),
                                  selected: type == "OUT",
                                  selectedColor: Colors.red,
                                  onSelected: (_) {
                                    setState(() => type = "OUT");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // CATEGORY DROPDOWN
                      Semantics(
                        label: "Select category",
                        child: Text(
                          "Category",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Semantics(
                        label: "Category dropdown",
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black26),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: DropdownButton<String>(
                            value: category,
                            isExpanded: true,
                            underline: const SizedBox(),
                            items: categories.map((c) {
                              return DropdownMenuItem(value: c, child: Text(c));
                            }).toList(),
                            onChanged: (value) {
                              setState(() => category = value!);
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // SAVE BUTTON
                      Semantics(
                        label: "Save transaction",
                        button: true,
                        child: SizedBox(
                          height: 50, // touch friendly
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("Save Transaction"),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
