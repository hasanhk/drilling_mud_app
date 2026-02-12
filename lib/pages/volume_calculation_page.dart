import 'package:flutter/material.dart';

class VolumeCalculationPage extends StatefulWidget {
  final String pageTitle;
  const VolumeCalculationPage({super.key, required this.pageTitle});

  @override
  State<VolumeCalculationPage> createState() => _VolumeCalculationPageState();
}

class _VolumeCalculationPageState extends State<VolumeCalculationPage> {
  final TextEditingController idController = TextEditingController();
  final TextEditingController mdController = TextEditingController();

  // State variables for both units
  double resultBbl = 0;
  double resultM3 = 0;

  void calculateVolume() {
    double id = double.tryParse(idController.text) ?? 0;
    double md = double.tryParse(mdController.text) ?? 0;

    // Conversion factor: 1 bbl = 0.158987 m³
    const double bblToM3Factor = 0.158987;

    if (id > 0 && md > 0) {
      // Formula: Vol = (ID^2 / 1029.4) * MD
      double volPerFoot = (id * id) / 1029.4;
      double totalBbl = volPerFoot * md;

      setState(() {
        resultBbl = totalBbl;
        resultM3 = totalBbl * bblToM3Factor; // Convert and store m3
      });
    } else {
      setState(() {
        resultBbl = 0;
        resultM3 = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.pageTitle)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "Formula: ID² (in) / 1029.4 * MD (ft)",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 20),

            TextField(
              controller: idController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Internal Diameter (ID) - inches',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),

            TextField(
              controller: mdController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Measured Depth (MD) - feet',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: calculateVolume,
                child: Text('Calculate Volume', style: TextStyle(fontSize: 18)),
              ),
            ),
            SizedBox(height: 30),

            // New result card displaying both units
            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  Text(
                    "Total Volume",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // BBL Result
                      _buildResultUnit(
                        "Barrels (bbl)",
                        resultBbl.toStringAsFixed(3),
                      ),

                      // Vertical Divider
                      SizedBox(
                        height: 50,
                        child: VerticalDivider(
                          color: Colors.grey.shade400,
                          thickness: 1,
                        ),
                      ),

                      // Cubic Meter Result
                      _buildResultUnit(
                        "Cubic Meters (m³)",
                        resultM3.toStringAsFixed(3),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for displaying a single result unit
  Widget _buildResultUnit(String label, String value) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.black54)),
        SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}
