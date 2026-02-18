import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:pin2help2/screens/list_page.dart';
import 'package:pin2help2/screens/profile_screen.dart';
import 'package:pin2help2/widget/map_page.dart';
import 'package:pin2help2/widget/report_section.dart';

const primaryColor = Color(0xffec4b4b);

class MapReportCombinedScreen extends StatefulWidget {
  const MapReportCombinedScreen({Key? key}) : super(key: key);

  @override
  State<MapReportCombinedScreen> createState() => _MapReportCombinedScreenState();
}

class _MapReportCombinedScreenState extends State<MapReportCombinedScreen> {
  int _selectedIndex = 0;

  LatLng? _sharedSelectedLocation;

  void _onLocationSelected(LatLng pos) {
    setState(() {
      _sharedSelectedLocation = pos;
    });
  }

  void _onNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showHelp(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Information'),
        content: const Text('Select a location on the map to autofill the report.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
          return false;
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: _selectedIndex == 0
            ? AppBar(
          automaticallyImplyLeading:false,
          backgroundColor: primaryColor,
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
          title:  Text('Pin2Help',
            style: GoogleFonts.poppins(
              color: Colors.white,
            ),),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () => _showHelp(context),
            ),
          ],
        )
            : null, // Hide AppBar for About/List tabs if they have their own

        body: _selectedIndex == 0
            ? Column(
          children: [
            //TOP: GOOGLE MAP
            Expanded(
              flex: 1,
              child: MapPage(

              ),
            ),

            const Divider(height: 1),
            // BOTTOM: REPORT FORM
            Expanded(
              flex: 1,
              child: ReportSection(
                selectedLocation: _sharedSelectedLocation,
              ),
            ),
          ],
        )
            : _selectedIndex == 1
            ? const ListPage()
            : const ProfileScreen(),

        bottomNavigationBar: BottomAppBar(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(CupertinoIcons.home, 'Home', 0),
              _buildNavItem(CupertinoIcons.list_bullet, 'List', 1),
              _buildNavItem(CupertinoIcons.info, 'Profile', 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int idx) {
    final isSelected = _selectedIndex == idx;
    return InkWell(
      onTap: () => _onNavTap(idx),
      borderRadius: BorderRadius.circular(30),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? primaryColor : Colors.grey),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: isSelected ?
            primaryColor : Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}