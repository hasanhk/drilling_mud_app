import 'package:flutter/material.dart';
import 'package:mobile_application/pages/unit_converter_page.dart';
// Updated import
import 'package:mobile_application/pages/mud_calculations_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Drilling Toolbox')),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Unit Converter Card
              _buildMenuCard(
                context,
                title: 'Unit Converter',
                icon: Icons.sync_alt,
                page: UnitConverterPage(),
              ),
              SizedBox(height: 15),

              // 2. Mud Drilling Calculations Card
              _buildMenuCard(
                context,
                title: 'Mud Calculations',
                icon: Icons.calculate_outlined,
                // Updated page to navigate to
                page: MudCalculationsPage(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Widget page,
  }) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        child: Container(
          height: 120,
          padding: EdgeInsets.all(20),
          alignment: Alignment.center,
          child: Row(
            children: [
              Icon(icon, size: 40, color: Colors.blue),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
