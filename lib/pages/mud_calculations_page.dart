import 'package:flutter/material.dart';
import 'package:mobile_application/pages/barite_weight_up_page.dart';
import 'package:mobile_application/pages/volume_calculation_page.dart';

// A simple class to hold our calculation data together
class CalculationItem {
  final String title;
  final Widget page;

  CalculationItem({required this.title, required this.page});
}

class MudCalculationsPage extends StatefulWidget {
  const MudCalculationsPage({super.key});

  @override
  State<MudCalculationsPage> createState() => _MudCalculationsPageState();
}

class _MudCalculationsPageState extends State<MudCalculationsPage> {
  final TextEditingController _searchController = TextEditingController();

  // The master list of calculations. The order of this list will change.
  List<CalculationItem> calculations = [
    CalculationItem(
      title: 'Barite Weight Up',
      page: BariteWeightUpPage(pageTitle: 'Barite Weight Up'),
    ),
    CalculationItem(
      title: 'Volume Calculation',
      page: VolumeCalculationPage(pageTitle: 'Volume Calculation'),
    ),
  ];

  String filter = '';

  @override
  Widget build(BuildContext context) {
    // Determine if the search filter is active
    final bool isFiltering = filter.isNotEmpty;

    // The list to be displayed (either the full list or the filtered one)
    final List<CalculationItem> displayList = isFiltering
        ? calculations
              .where(
                (item) =>
                    item.title.toLowerCase().contains(filter.toLowerCase()),
              )
              .toList()
        : calculations;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search calculations...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white70),
            fillColor: Colors.transparent,
          ),
          style: TextStyle(color: Colors.white),
          cursorColor: Colors.white,
          onChanged: (value) => setState(() => filter = value),
        ),
      ),
      // If filtering, show a standard ListView. Otherwise, show the ReorderableListView.
      body: isFiltering
          ? _buildStandardListView(displayList)
          : _buildReorderableListView(displayList),
    );
  }

  // The new ReorderableListView
  Widget _buildReorderableListView(List<CalculationItem> items) {
    return ReorderableListView.builder(
      padding: EdgeInsets.only(top: 10),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        // Each item MUST have a unique Key.
        return Card(
          key: ValueKey(item.title),
          child: ListTile(
            leading: Icon(Icons.functions, color: Colors.black87),
            title: Text(
              item.title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            // A drag handle for better UX
            trailing: Icon(Icons.drag_handle, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => item.page),
              );
            },
          ),
        );
      },
      // This function is called when an item is dropped into a new position.
      onReorder: (int oldIndex, int newIndex) {
        setState(() {
          // This logic correctly handles moving items up or down in the list.
          if (oldIndex < newIndex) {
            newIndex -= 1;
          }
          final CalculationItem item = calculations.removeAt(oldIndex);
          calculations.insert(newIndex, item);
        });
      },
    );
  }

  // The regular ListView to be shown during searching.
  Widget _buildStandardListView(List<CalculationItem> items) {
    return ListView.builder(
      padding: EdgeInsets.only(top: 10),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          child: ListTile(
            leading: Icon(Icons.functions, color: Colors.black87),
            title: Text(
              item.title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => item.page),
              );
            },
          ),
        );
      },
    );
  }
}
