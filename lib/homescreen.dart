import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController targetController = TextEditingController();
  TextEditingController startingController = TextEditingController();

  String savingPerWeek = 'RM 50';
  final List<String> savingOptions = ['RM 50', 'RM 100', 'RM 150', 'RM 200'];

  int weeksNeeded = 0;
  FocusNode targetFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Extra Plans!', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 49, 200, 23),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/Assignment_Logo.png', scale: 3),

              Container(
                padding: EdgeInsets.all(16.0),
                margin: EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(8.0),
                  color: const Color.fromARGB(255, 121, 237, 100),
                ),
                width: 350,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Target Amount input
                    Row(
                      children: [
                        SizedBox(width: 110, child: Text('Target Amount (RM)')),
                        SizedBox(
                          width: 200,
                          child: TextField(
                            keyboardType: TextInputType.number,
                            focusNode: targetFocusNode,
                            controller: targetController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'e.g., 1000',
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    // Saving Per Week Dropdown
                    Row(
                      children: [
                        SizedBox(width: 110, child: Text('Saving Per Week')),
                        DropdownButton<String>(
                          value: savingPerWeek,
                          items: savingOptions.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              savingPerWeek = newValue!;
                            });
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    // Starting Balance input
                    Row(
                      children: [
                        SizedBox(width: 110, child: Text('Starting Balance (RM)')),
                        SizedBox(
                          width: 200,
                          child: TextField(
                            keyboardType: TextInputType.number,
                            controller: startingController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'e.g., 200',
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    // Buttons row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: calculateWeeks,
                          child: Text('Calculate'),
                        ),
                        ElevatedButton(
                          onPressed: resetForm,
                          child: Text('Reset'),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[300]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Container(
                padding: EdgeInsets.all(16.0),
                margin: EdgeInsets.symmetric(horizontal: 16.0),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color.fromARGB(255, 0, 0, 0)),
                  borderRadius: BorderRadius.circular(8.0),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                width: 350,
                child: Center(
                  child: Text(
                    'Weeks Needed: $weeksNeeded',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 4, 156, 22)),
                  ),
                ),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void calculateWeeks() {
    final String targetInput = targetController.text;
    final String startingInput = startingController.text;

    double? targetAmount = double.tryParse(targetInput);
    double? startingAmount = double.tryParse(startingInput);
    double? savingAmount = double.tryParse(savingPerWeek.replaceAll('RM ', ''));

    if (targetInput.isEmpty || startingInput.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: Colors.red,
        ),
      );
      setState(() {
        weeksNeeded = 0;
      });
      return;
    }

    if (targetAmount == null || savingAmount == null || startingAmount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid numbers (e.g., 1000 or 200)'),
          backgroundColor: Colors.red,
        ),
      );
      setState(() {
        weeksNeeded = 0;
      });
      return;
    }

    if (savingAmount <= 0 || targetAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Numbers must be greater than zero'),
          backgroundColor: Colors.red,
        ),
      );
      setState(() {
        weeksNeeded = 0;
      });
      return;
    }

    double diff = targetAmount - startingAmount;
    if (diff <= 0) {
      weeksNeeded = 0;
    } else {
      weeksNeeded = (diff / savingAmount).ceil();
    }

    setState(() {});
  }

  void resetForm() {
    setState(() {
      targetController.clear();
      startingController.clear();
      savingPerWeek = savingOptions[0];
      weeksNeeded = 0;
      FocusScope.of(context).requestFocus(targetFocusNode);
    });
  }
}
