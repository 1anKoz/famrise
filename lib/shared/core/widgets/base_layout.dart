import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:flutter/material.dart';

class BaseLayout extends StatefulWidget {
  final Widget body;

  const BaseLayout({super.key, required this.body});

  @override
  _BaseLayoutState createState() => _BaseLayoutState();
}

class _BaseLayoutState extends State<BaseLayout> {
  int _selectedNavBarIndex = 0;
  OverlayEntry? _overlayEntry;

  void _onItemTapped(int index) {
    setState(() {
      _selectedNavBarIndex = index;
    });
    // Handle navigation to different pages here
  }

  void _showRightPanel(BuildContext context) {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              _overlayEntry?.remove();
              _overlayEntry = null;
            },
            child: Container(
              color: Colors.transparent,
            ),
          ),
          Positioned(
            top: kToolbarHeight + MediaQuery.of(context).padding.top,
            right: 0,
            width: MediaQuery.of(context).size.width * 0.5,
            child: Material(
              shadowColor: Colors.transparent,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              elevation: 4.0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(24.0),
            bottomRight: Radius.circular(24.0),
          ),
        ),
        backgroundColor: FamRiseColorPalette.orangeSwatch[400],
        title: Text("FamRise"),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none),
            onPressed: () => _showRightPanel(context),
          ),
        ],
      ),
      body: Container(
        color: FamRiseColorPalette.orangeSwatch[100],
        child: Padding(
          padding: const EdgeInsets.only(
            left: 8.0,
            right: 8.0,
          ),
          child: widget.body,
        ),
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          highlightColor: FamRiseColorPalette.tealSwatch[400],
          splashColor: FamRiseColorPalette.tealSwatch[400],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: FamRiseColorPalette.tealSwatch[500],
          selectedItemColor: FamRiseColorPalette.orangeSwatch[400],
          unselectedItemColor: FamRiseColorPalette.tealSwatch[200],
          currentIndex: _selectedNavBarIndex,
          onTap: _onItemTapped,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.tips_and_updates),
              label: 'Tips',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.newspaper),
              label: 'Articles',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.more_horiz),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
