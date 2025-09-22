import 'package:flutter/material.dart';
import 'dart:math';

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidget();
}

class _MyWidget extends State<MyWidget> {
  double emi = 0;
  double pri = 0;
  double rate = 0;
  double time = 0;
  final TextEditingController loancontroller = TextEditingController();
  final TextEditingController intrestcontroller = TextEditingController();
  final TextEditingController timecontroller = TextEditingController();
  void cal() {
    double p = double.tryParse(loancontroller.text) ?? 0;
    double r = double.tryParse(intrestcontroller.text) ?? 0;
    r = r / 12 / 100;
    double t = double.tryParse(timecontroller.text) ?? 0;
    setState(() {
      if (r == 0) {
        emi = p / t; // Simple division if no interest
      } else {
        emi = (p * r * pow(1 + r, t)) / (pow(1 + r, t) - 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 9, 9, 9),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 42, 39, 39),
        title: const Text(
          "EMI Calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "EMI: ${emi.toStringAsFixed(2)}₹",
              style: TextStyle(
                color: Color.fromARGB(255, 251, 250, 250),
                fontSize: 45,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: SizedBox(
                width: 600,
                height: 40,
                child: TextField(
                  controller: loancontroller,
                  decoration: InputDecoration(
                    hintText: "enter the loan amount(in rupees)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(19),
                    ),
                    prefixIcon: Icon(Icons.money),
                    filled: true,
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: SizedBox(
                width: 600,
                height: 40,
                child: TextField(
                  controller: intrestcontroller,
                  decoration: InputDecoration(
                    hintText: "enter the intrest rate(in %)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(19),
                    ),
                    prefixIcon: Icon(Icons.percent),
                    filled: true,
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: SizedBox(
                width: 600,
                height: 40,
                child: TextField(
                  controller: timecontroller,
                  decoration: InputDecoration(
                    hintText: "enter the time period(in months)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(19),
                    ),
                    prefixIcon: Icon(Icons.access_time),
                    filled: true,
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: SizedBox(
                width: 300,
                child: ElevatedButton(
                  onPressed: cal,
                  child: Text("Calculate EMI"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
