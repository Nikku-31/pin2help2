import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:pin2help2/screens/about_screen.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  // moved screens into the State as a field so we can use IndexedStack and preserve state
  final List<Widget> _screens = [
    // Content for the 'Home' tab
    Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Hello World'),
          const SizedBox(height: 16),
          // note: this closure will still call Navigator using the state's context
          // if you prefer, you can extract it to a separate function
          ElevatedButton.icon(
            onPressed: null, // use _openCombined() if you keep that method below
            icon: const Icon(Icons.map),
            label: const Text('Open Map & Report'),
          ),
        ],
      ),
    ),
    // Placeholder for the 'List' tab
    const ListScreen(),
    // Content for the 'About' tab, now using the real AboutScreen
    const AboutScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openCombined() {
    Navigator.of(context).pushNamed('/combined');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          // quick action to open combined screen (no import required)
          IconButton(
            tooltip: 'Open Map & Report',
            icon: const Icon(Icons.open_in_new),
            onPressed: _openCombined,
          ),
        ],
      ),

      // Use IndexedStack so each screen retains its state when switching tabs
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),

      bottomNavigationBar: BottomAppBar(
        // ensure visible/tappable area by giving explicit height
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavBarItem(CupertinoIcons.home, 'Home', 0),
              _buildNavBarItem(CupertinoIcons.list_bullet, 'List', 1),
              _buildNavBarItem(CupertinoIcons.person, 'About', 2),
            ],
          ),
        ),
      ),
    );
  }

  // Private helper so it can read _selectedIndex and call _openCombined()
  Widget _buildNavBarItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => _onItemTapped(index),
      onLongPress: () {
        // Long-press any nav item to open the combined screen quickly
        _openCombined();
      },
      borderRadius: BorderRadius.circular(30),
      child: Padding(
        // Increased vertical padding to improve touch target
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 6.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.black : Colors.grey,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Placeholder widgets to make the code runnable.
// You can replace these with your actual screen widgets.

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('List Screen'),
    );
  }
}
