import 'package:famrise/pages/home_page.dart';
import 'package:famrise/pages/articles/articles_page.dart';
import 'package:famrise/pages/advice/advice_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/models/custom_notification.dart';
import 'package:flutter/material.dart';

import '../../../pages/more_page.dart';

class BaseLayout extends StatefulWidget {
  const BaseLayout({super.key});

  @override
  BaseLayoutState createState() => BaseLayoutState();
}

class BaseLayoutState extends State<BaseLayout> {
  OverlayEntry? _overlayEntry;
  int _selectedNavBarIndex = 0;
  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  final double _baseTitleFontSize = 16.0;
  final double _baseMessageFontSize = 14.0;
  final double _baseNavLabelFontSize = 12.0;
  final double _baseEmptyNotificationFontSize = 14.0;

  double _calculateTitleFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseTitleFontSize * (0.9 + (screenWidth / 2500));
  }

  double _calculateMessageFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseMessageFontSize * (0.9 + (screenWidth / 2500));
  }

  double _calculateNavLabelFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseNavLabelFontSize * (0.9 + (screenWidth / 2500));
  }

  double _calculateEmptyNotificationFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseEmptyNotificationFontSize * (0.9 + (screenWidth / 2500));
  }

  List<CustomNotification> mockNotifications = [
    CustomNotification(
      title: 'New Message',
      message: 'You have a new message from John Doe.',
      timestamp: DateTime.now(),
      icon: Icons.message,
      mode: Mode.couple,
    ),
    CustomNotification(
      title: 'New Comment',
      message: 'Someone commented on your post.',
      timestamp: DateTime.now(),
      icon: Icons.comment,
      mode: Mode.family,
    ),
    CustomNotification(
      title: 'New Like',
      message: 'Your post was liked by Jane Smith.',
      timestamp: DateTime.now(),
      icon: Icons.thumb_up,
      mode: Mode.parent,
    ),
  ];

  final List<Widget> _pages = [
    HomePage(),
    AdvicePage(),
    ArticlesPage(),
    MorePage(),
  ];

  void _onItemTapped(int index) {
    if (index == _selectedNavBarIndex) {
      _navigatorKeys[index].currentState?.popUntil((route) => route.isFirst);
    }
    setState(() {
      _selectedNavBarIndex = index;
    });
  }

  void _showRightPanel(BuildContext context) {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _closeOverlayWithDelay() {
    Future.delayed(Duration(milliseconds: 300), () {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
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
            width: MediaQuery.of(context).size.width * 0.7,
            child: Material(
              shadowColor: Colors.transparent,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              elevation: 4.0,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.5,
                ),
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: _buildNotificationsList(mockNotifications),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildNotificationsList(List<CustomNotification> notifications) {
    if (notifications.isNotEmpty) {
      return List.generate(notifications.length, (index) {
        final item = notifications[index];
        final modeColor = item.mode.color;

        final titleFontSize = _calculateTitleFontSize(context);
        final messageFontSize = _calculateMessageFontSize(context);

        return Container(
          decoration: BoxDecoration(
            color: FamRiseColorPalette.white,
            border: Border(
              left: BorderSide(
                color: FamRiseColorPalette.blackGreySwatch[200]!,
                width: 2.0,
              ),
              top: index == 0
                  ? BorderSide(
                      color: FamRiseColorPalette.blackGreySwatch[200]!,
                      width: 1.0,
                    )
                  : BorderSide.none,
              bottom: index == notifications.length - 1
                  ? BorderSide(
                      color: FamRiseColorPalette.blackGreySwatch[200]!,
                      width: 2.0,
                    )
                  : BorderSide(
                      color: FamRiseColorPalette.blackGreySwatch[200]!,
                      width: 1.0),
            ),
            borderRadius: BorderRadius.only(
              topLeft: index == 0 ? Radius.circular(16) : Radius.zero,
              bottomLeft: index == notifications.length - 1
                  ? Radius.circular(16)
                  : Radius.zero,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.only(
              topLeft: index == 0 ? Radius.circular(16) : Radius.zero,
              bottomLeft: index == notifications.length - 1
                  ? Radius.circular(16)
                  : Radius.zero,
            ),
            child: InkWell(
              onTap: () {
                _closeOverlayWithDelay();
              },
              highlightColor: FamRiseColorPalette.blackGreySwatch[200],
              splashColor: FamRiseColorPalette.blackGreySwatch[100],
              borderRadius: BorderRadius.only(
                topLeft: index == 0 ? Radius.circular(14) : Radius.zero,
                bottomLeft: index == notifications.length - 1
                    ? Radius.circular(14)
                    : Radius.zero,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                child: Row(
                  children: [
                    Icon(
                      item.icon,
                      color: modeColor[500],
                      size: titleFontSize + 8,
                    ),
                    SizedBox(width: 16.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: TextStyle(
                              color: modeColor[700],
                              fontSize: titleFontSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (item.message.isNotEmpty)
                            Text(
                              item.message,
                              style: TextStyle(
                                color: FamRiseColorPalette.blackGreySwatch[700],
                                fontSize: messageFontSize,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      });
    } else {
      final emptyNotificationFontSize =
          _calculateEmptyNotificationFontSize(context);

      return [
        Container(
          decoration: BoxDecoration(
            color: FamRiseColorPalette.blackGreySwatch[100],
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "No notifications",
              style: TextStyle(
                color: FamRiseColorPalette.blackGreySwatch[500],
                fontSize: emptyNotificationFontSize,
              ),
            ),
          ),
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final navLabelFontSize = _calculateNavLabelFontSize(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;

        //TODO: ensure page returns to the home page if user currently is on the nested page by clicking the phone's back button
        final NavigatorState currentNavigator =
            _navigatorKeys[_selectedNavBarIndex].currentState ??
                Navigator.of(context);

        if (currentNavigator.canPop()) {
          currentNavigator.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          shape: Border(
            bottom: BorderSide(
              color: FamRiseColorPalette.blackGreySwatch[100]!,
              width: 1.0,
            ),
          ),
          backgroundColor: FamRiseColorPalette.white,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Text("FamRise"),
              const SizedBox(width: 12.0),
              Image.asset(
                'assets/images/logo.png',
                height: kToolbarHeight - 16,
                fit: BoxFit.fitHeight,
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0, bottom: 8.0),
              child: Stack(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.notifications_none,
                      size: 32,
                    ),
                    onPressed: () {
                      _showRightPanel(context);
                    },
                  ),
                  if (mockNotifications.isNotEmpty)
                    Positioned(
                      right: 10,
                      top: 10,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        body: IndexedStack(
          index: _selectedNavBarIndex,
          children: _pages,
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: FamRiseColorPalette.blackGreySwatch[800],
            border: Border(
              top: BorderSide(
                color: FamRiseColorPalette.blackGreySwatch[100]!,
                width: 1.0,
              ),
            ),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: FamRiseColorPalette.white,
            selectedItemColor: FamRiseColorPalette.blackGreySwatch[800],
            unselectedItemColor: FamRiseColorPalette.blackGreySwatch[200],
            currentIndex: _selectedNavBarIndex,
            onTap: _onItemTapped,
            selectedFontSize: navLabelFontSize,
            unselectedFontSize: navLabelFontSize * 0.9,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home, size: navLabelFontSize + 12),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.tips_and_updates_outlined,
                    size: navLabelFontSize + 12),
                label: 'Advice',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.newspaper, size: navLabelFontSize + 12),
                label: 'Articles',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.more_horiz, size: navLabelFontSize + 12),
                label: 'More',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
