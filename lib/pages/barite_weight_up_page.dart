import 'package:flutter/material.dart';

class BariteWeightUpPage extends StatefulWidget {
  final String pageTitle;
  const BariteWeightUpPage({super.key, required this.pageTitle});

  @override
  State<BariteWeightUpPage> createState() => _BariteWeightUpPageState();
}

class _BariteWeightUpPageState extends State<BariteWeightUpPage> {
  final TextEditingController initialWeightController = TextEditingController();
  final TextEditingController desiredWeightController = TextEditingController();
  final TextEditingController volumeController = TextEditingController();

  double metricTonsRequired = 0;

  void calculateBarite() {
    double initW = double.tryParse(initialWeightController.text) ?? 0;
    double finalW = double.tryParse(desiredWeightController.text) ?? 0;
    double vol = double.tryParse(volumeController.text) ?? 0;

    if (finalW <= initW || vol <= 0) {
      setState(() => metricTonsRequired = 0);
      return;
    }

    // --- CORRECTED CALCULATION LOGIC ---
    
    // 1. Calculate the number of sacks required PER 100 BBL
    double numerator = 1470 * (finalW - initW);
    double denominator = 35 - finalW;

    if (denominator <= 0) { 
        setState(() => metricTonsRequired = 0);
        return;
    }
    
    double sacksPer100bbl = numerator / denominator;

    // 2. Find the total sacks by scaling with the actual volume
    // This is the critical correction: dividing volume by 100
    double totalSacks = sacksPer100bbl * (vol / 100.0);

    // 3. Convert total sacks to metric tons
    // 1 sack ≈ 100 lbs; 1 lb ≈ 0.000453592 metric tons
    double tons = totalSacks * 100 * 0.000453592;

    setState(() {
      metricTonsRequired = tons;
    });
  }

  @override
  Widget build(BuildContext context) {
    const String subOne = '\u2081';
    const String subTwo = '\u2082';

    return Scaffold(
      appBar: AppBar(title: Text(widget.pageTitle)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Updated Formula display
            Text(
              "Formula for Sacks/100bbl:",
              style: TextStyle(fontSize: 14, color: Colors.grey[700], fontWeight: FontWeight.bold),
            ),
            Text(
              "[1470 * (W$subTwo - W$subOne)] / (35 - W$subTwo)",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey[600], fontStyle: FontStyle.italic),
            ),
            SizedBox(height: 20),
            TextField(
              controller: initialWeightController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Initial Weight (ppg)', border: OutlineInputBorder()),
            ),
            SizedBox(height: 15),
            TextField(
              controller: desiredWeightController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Desired Weight (ppg)', border: OutlineInputBorder()),
            ),
            SizedBox(height: 15),
            TextField(
              controller: volumeController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Current Volume (bbl)', border: OutlineInputBorder()),
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: calculateBarite,
                child: Text('Calculate', style: TextStyle(fontSize: 18)),
              ),
            ),
            SizedBox(height: 30),
            _buildResultBox("Required Barite", "${metricTonsRequired.toStringAsFixed(3)} Tons"),
          ],
        ),
      ),
    );
  }

  Widget _buildResultBox(String label, String value) {
    return Container(
      padding: EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: 16, color: Colors.grey[800])),
          SizedBox(height: 5),
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue)),
        ],
      ),
    );
  }
}