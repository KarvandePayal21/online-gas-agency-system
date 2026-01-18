import 'package:flutter/material.dart';

void main() => runApp(MyApp()); // Entry point

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'इतर खर्च',
      theme: ThemeData(
        primarySwatch: Colors.brown,
      ),
      home: OtherExpensesScreen(), // Your custom screen
    );
  }
}

class OtherExpensesScreen extends StatefulWidget {
  @override
  _OtherExpensesScreenState createState() => _OtherExpensesScreenState();
}

class _OtherExpensesScreenState extends State<OtherExpensesScreen> {
  final TextEditingController monthController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  List<Map<String, String>> expenses = [];

  void addExpense() {
    if (descController.text.isNotEmpty && amountController.text.isNotEmpty) {
      setState(() {
        expenses.add({
          'desc': descController.text,
          'amount': amountController.text,
        });
        descController.clear();
        amountController.clear();
      });
    }
  }

  void removeExpense(int index) {
    setState(() {
      expenses.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.black),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.close, color: Colors.black),
          ),
        ],
        title: Text(
          'इतर खर्च',
          style: TextStyle(
            color: Colors.brown[900],
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              controller: monthController,
              decoration: InputDecoration(
                hintText: 'बचत महिना : MM/YYYY',
                filled: true,
                fillColor: Colors.grey[300],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(10),
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: Text(
                'इतर खर्च संबंधित माहिती टाका',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(height: 10),
            Table(
              border: TableBorder.all(),
              children: [
                TableRow(
                  children: [
                    tableCellTitle('इतर खर्च वर्णन'),
                    tableCellTitle('खर्च रक्कम'),
                  ],
                ),
                TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: TextField(
                        controller: descController,
                        decoration: InputDecoration.collapsed(hintText: ''),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: TextField(
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration.collapsed(hintText: ''),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: addExpense,
              child: Text('इतर खर्च जमा करा'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown[800],
                padding: EdgeInsets.symmetric(vertical: 15),
                textStyle: TextStyle(fontSize: 18),
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(10),
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: Text(
                'या महिन्यातील सर्व इतर खर्च',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(height: 10),
            Table(
              border: TableBorder.all(),
              columnWidths: {
                0: FixedColumnWidth(30),
                1: FlexColumnWidth(),
                2: FixedColumnWidth(80),
                3: FixedColumnWidth(40),
              },
              children: [
                TableRow(
                  children: [
                    tableCellTitle('#'),
                    tableCellTitle('इतर खर्च वर्णन'),
                    tableCellTitle('खर्च रक्कम'),
                    tableCellTitle('X'),
                  ],
                ),
                for (int i = 0; i < expenses.length; i++)
                  TableRow(
                    children: [
                      tableCell((i + 1).toString()),
                      tableCell(expenses[i]['desc'] ?? ''),
                      tableCell(expenses[i]['amount'] ?? ''),
                      IconButton(
                        icon: Icon(Icons.close, color: Colors.red),
                        onPressed: () => removeExpense(i),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget tableCellTitle(String text) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget tableCell(String text) {
    return Padding(padding: EdgeInsets.all(8.0), child: Text(text));
  }
} make my theme like above ex add hower like above
