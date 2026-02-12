import 'package:flutter/material.dart';

// Simple class to hold converter data
class ConverterItem {
  final String title;
  final Widget page;
  ConverterItem({required this.title, required this.page});
}

// -------------------------------------------------------------------
// --- MAIN MENU PAGE (WITH REORDERABLE LIST) ---
// -------------------------------------------------------------------
class UnitConverterPage extends StatefulWidget {
  const UnitConverterPage({super.key});

  @override
  State<UnitConverterPage> createState() => _UnitConverterPageState();
}

class _UnitConverterPageState extends State<UnitConverterPage> {
  final TextEditingController _searchController = TextEditingController();

  // Master list of converters. Add new converters here.
  List<ConverterItem> converters = [
    ConverterItem(
      title: 'Barrel ↔ Cubic Meter',
      page: BarrelCubicMeterPage(pageTitle: 'Barrel ↔ Cubic Meter'),
    ),
    ConverterItem(
      title: 'Meter ↔ Foot',
      page: MeterFootConverterPage(pageTitle: 'Meter ↔ Foot'),
    ),
    ConverterItem(
      title: 'SG ↔ PPG',
      page: SgPpgConverterPage(pageTitle: 'SG ↔ PPG'),
    ),
  ];

  String filter = '';

  @override
  Widget build(BuildContext context) {
    final bool isFiltering = filter.isNotEmpty;

    final List<ConverterItem> displayList = isFiltering
        ? converters
              .where(
                (c) => c.title.toLowerCase().contains(filter.toLowerCase()),
              )
              .toList()
        : converters;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search converters...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white70),
            fillColor: Colors.transparent,
          ),
          style: TextStyle(color: Colors.white),
          cursorColor: Colors.white,
          onChanged: (value) => setState(() => filter = value),
        ),
      ),
      body: isFiltering
          ? _buildStandardListView(displayList)
          : _buildReorderableListView(displayList),
    );
  }

  Widget _buildReorderableListView(List<ConverterItem> items) {
    return ReorderableListView.builder(
      padding: EdgeInsets.only(top: 10),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          key: ValueKey(item.title),
          child: ListTile(
            leading: Icon(Icons.swap_horiz_outlined, color: Colors.black87),
            title: Text(
              item.title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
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
      onReorder: (int oldIndex, int newIndex) {
        setState(() {
          if (oldIndex < newIndex) {
            newIndex -= 1;
          }
          final ConverterItem item = converters.removeAt(oldIndex);
          converters.insert(newIndex, item);
        });
      },
    );
  }

  Widget _buildStandardListView(List<ConverterItem> items) {
    return ListView.builder(
      padding: EdgeInsets.only(top: 10),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          child: ListTile(
            leading: Icon(Icons.swap_horiz_outlined, color: Colors.black87),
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

// -------------------------------------------------------------------
// --- CONVERTER 1: Barrel ↔ Cubic Meter ---
// -------------------------------------------------------------------
class BarrelCubicMeterPage extends StatefulWidget {
  final String pageTitle;
  const BarrelCubicMeterPage({super.key, required this.pageTitle});

  @override
  State<BarrelCubicMeterPage> createState() => _BarrelCubicMeterPageState();
}

class _BarrelCubicMeterPageState extends State<BarrelCubicMeterPage> {
  final TextEditingController _bblController = TextEditingController();
  final TextEditingController _m3Controller = TextEditingController();
  final double conversionFactor = 0.158987;

  void _onBblChanged(String value) {
    if (value.isEmpty) {
      _m3Controller.clear();
      return;
    }
    double bbl = double.tryParse(value) ?? 0;
    double m3 = bbl * conversionFactor;
    _m3Controller.text = m3.toStringAsFixed(4);
  }

  void _onM3Changed(String value) {
    if (value.isEmpty) {
      _bblController.clear();
      return;
    }
    double m3 = double.tryParse(value) ?? 0;
    double bbl = m3 / conversionFactor;
    _bblController.text = bbl.toStringAsFixed(4);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.pageTitle)),
      body: _buildConverterUI(
        controller1: _bblController,
        label1: 'Barrels (bbl)',
        onChanged1: _onBblChanged,
        controller2: _m3Controller,
        label2: 'Cubic Meters (m³)',
        onChanged2: _onM3Changed,
      ),
    );
  }
}

// -------------------------------------------------------------------
// --- CONVERTER 2: Meter ↔ Foot ---
// -------------------------------------------------------------------
class MeterFootConverterPage extends StatefulWidget {
  final String pageTitle;
  const MeterFootConverterPage({super.key, required this.pageTitle});

  @override
  State<MeterFootConverterPage> createState() => _MeterFootConverterPageState();
}

class _MeterFootConverterPageState extends State<MeterFootConverterPage> {
  final TextEditingController _meterController = TextEditingController();
  final TextEditingController _footController = TextEditingController();
  final double conversionFactor = 3.28084; // 1 meter = 3.28084 feet

  void _onMeterChanged(String value) {
    if (value.isEmpty) {
      _footController.clear();
      return;
    }
    double meter = double.tryParse(value) ?? 0;
    double foot = meter * conversionFactor;
    _footController.text = foot.toStringAsFixed(4);
  }

  void _onFootChanged(String value) {
    if (value.isEmpty) {
      _meterController.clear();
      return;
    }
    double foot = double.tryParse(value) ?? 0;
    double meter = foot / conversionFactor;
    _meterController.text = meter.toStringAsFixed(4);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.pageTitle)),
      body: _buildConverterUI(
        controller1: _meterController,
        label1: 'Meters (m)',
        onChanged1: _onMeterChanged,
        controller2: _footController,
        label2: 'Feet (ft)',
        onChanged2: _onFootChanged,
      ),
    );
  }
}

// -------------------------------------------------------------------
// --- CONVERTER 3: SG ↔ PPG ---
// -------------------------------------------------------------------
class SgPpgConverterPage extends StatefulWidget {
  final String pageTitle;
  const SgPpgConverterPage({super.key, required this.pageTitle});

  @override
  State<SgPpgConverterPage> createState() => _SgPpgConverterPageState();
}

class _SgPpgConverterPageState extends State<SgPpgConverterPage> {
  final TextEditingController _sgController = TextEditingController();
  final TextEditingController _ppgController = TextEditingController();
  final double conversionFactor = 8.33; // 1 SG ≈ 8.33 PPG

  void _onSgChanged(String value) {
    if (value.isEmpty) {
      _ppgController.clear();
      return;
    }
    double sg = double.tryParse(value) ?? 0;
    double ppg = sg * conversionFactor;
    _ppgController.text = ppg.toStringAsFixed(3);
  }

  void _onPpgChanged(String value) {
    if (value.isEmpty) {
      _sgController.clear();
      return;
    }
    double ppg = double.tryParse(value) ?? 0;
    double sg = ppg / conversionFactor;
    _sgController.text = sg.toStringAsFixed(3);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.pageTitle)),
      body: _buildConverterUI(
        controller1: _sgController,
        label1: 'Specific Gravity (SG)',
        onChanged1: _onSgChanged,
        controller2: _ppgController,
        label2: 'Pounds per Gallon (ppg)',
        onChanged2: _onPpgChanged,
      ),
    );
  }
}

// -------------------------------------------------------------------
// --- SHARED UI FOR ALL CONVERTER PAGES ---
// -------------------------------------------------------------------
Widget _buildConverterUI({
  required TextEditingController controller1,
  required String label1,
  required Function(String) onChanged1,
  required TextEditingController controller2,
  required String label2,
  required Function(String) onChanged2,
}) {
  return Padding(
    padding: EdgeInsets.all(20),
    child: Column(
      children: [
        SizedBox(height: 20),
        TextField(
          controller: controller1,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: label1,
            border: OutlineInputBorder(),
          ),
          onChanged: onChanged1,
        ),
        SizedBox(height: 20),
        Icon(Icons.swap_vert, size: 30, color: Colors.blue),
        SizedBox(height: 20),
        TextField(
          controller: controller2,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: label2,
            border: OutlineInputBorder(),
          ),
          onChanged: onChanged2,
        ),
      ],
    ),
  );
}
