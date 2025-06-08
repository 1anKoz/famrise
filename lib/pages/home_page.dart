import 'package:famrise/pages/couple/conversations/couple_conversations_page.dart';
import 'package:famrise/pages/couple/self_care/self_care_page.dart';
import 'package:famrise/pages/family/conversations/family_conversations_page.dart';
import 'package:famrise/pages/family/leisure/leisure_page.dart';
import 'package:famrise/pages/parent/talks/talks_page.dart';
import 'package:famrise/pages/parent/upbringing/upbringing_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/models/menu_item.dart';
import 'package:famrise/shared/core/widgets/category_menu.dart';
import 'package:famrise/shared/core/widgets/not_implemented.dart';
import 'package:flutter/material.dart';

//TODO: Remove deprecations
//TODO: Try to imlpement coming back to home page using Navigator.pop() instead of setState and with home icon click

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Widget? _currentPage;
  MaterialColor? _currentPageColor;

  final double _baseButtonLabelFontSize = 16.0;
  final double _baseTabLabelFontSize = 16.0;
  final double _baseDashboardTextFontSize = 18.0;

  double _calculateButtonLabelFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseButtonLabelFontSize * (0.9 + (screenWidth / 2500));
  }

  double _calculateTabLabelFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseTabLabelFontSize * (0.9 + (screenWidth / 2500));
  }

  double _calculateDashboardTextFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseDashboardTextFontSize * (0.9 + (screenWidth / 2500));
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _navigateToPage(Widget page, {MaterialColor? color}) {
    setState(() {
      _currentPage = page;
      _currentPageColor = color;
    });
  }

  void _goBack() async {
    await Future.delayed(const Duration(milliseconds: 150));
    setState(() {
      _currentPage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentPage != null) {
      return Column(
        children: [
          Container(
            color: FamRiseColorPalette.blackGreySwatch[50],
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionButton(
                    label: "Back",
                    icon: Icon(Icons.arrow_back_rounded),
                    onTap: _goBack,
                    color: _currentPageColor,
                  ),
                  SizedBox(width: 8),
                  _buildActionButton(
                    label: "Random",
                    icon: Icon(Icons.shuffle),
                    onTap: () {},
                    color: _currentPageColor,
                  ),
                  SizedBox(width: 8),
                  _buildActionButton(
                    label: "Rules",
                    icon: Icon(Icons.info_outline),
                    onTap: () {},
                    color: _currentPageColor,
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: _currentPage!),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          color: FamRiseColorPalette.blackGreySwatch[50],
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
            child: _CustomTabBar(
              tabController: _tabController,
              tabLabelFontSize: _calculateTabLabelFontSize(context),
            ),
          ),
        ),
        Expanded(
          child: _CustomTabBarView(
            tabController: _tabController,
            onNavigate: _navigateToPage,
            dashboardTextFontSize: _calculateDashboardTextFontSize(context),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String label,
    required Icon icon,
    required VoidCallback onTap,
    MaterialColor? color,
  }) {
    final buttonColor =
        color?[500] ?? FamRiseColorPalette.blackGreySwatch[600]!;
    final labelFontSize = _calculateButtonLabelFontSize(context);
    final iconSize = labelFontSize + 4;

    return Expanded(
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          overlayColor: buttonColor.withValues(alpha: 0.6),
          backgroundColor: FamRiseColorPalette.white,
          side: BorderSide(
            color: buttonColor,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: IconTheme(
                data: IconThemeData(
                  color: buttonColor,
                  size: iconSize,
                ),
                child: icon,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: labelFontSize,
                  fontWeight: FontWeight.bold,
                  color: buttonColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomTabBarView extends StatelessWidget {
  const _CustomTabBarView({
    required this.tabController,
    required this.onNavigate,
    required this.dashboardTextFontSize,
  });

  final TabController tabController;
  final Function(Widget, {MaterialColor? color}) onNavigate;
  final double dashboardTextFontSize;

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      physics: NeverScrollableScrollPhysics(),
      children: [
        MainMenuWidget(onNavigate: onNavigate),
        Center(
          child: Text(
            "Content for Dashboard",
            style: TextStyle(
              fontSize: dashboardTextFontSize,
              color: FamRiseColorPalette.blackGreySwatch[700],
            ),
          ),
        ),
      ],
    );
  }
}

class MainMenuWidget extends StatelessWidget {
  const MainMenuWidget({
    super.key,
    required this.onNavigate,
  });

  final Function(Widget p1, {MaterialColor? color}) onNavigate;

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Container(
      color: FamRiseColorPalette.blackGreySwatch[50],
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (!isLandscape) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: (MediaQuery.of(context).size.height -
                            kToolbarHeight -
                            200) /
                        3,
                    child: CategoryMenu(
                      header: "Couple",
                      actions: _coupleActions(),
                      primaryColor: Mode.couple.color,
                    ),
                  ),
                  SizedBox(
                    height: (MediaQuery.of(context).size.height -
                            kToolbarHeight -
                            200) /
                        3,
                    child: CategoryMenu(
                      header: "Family",
                      actions: _familyActions(),
                      primaryColor: Mode.family.color,
                    ),
                  ),
                  SizedBox(
                    height: (MediaQuery.of(context).size.height -
                            kToolbarHeight -
                            200) /
                        3,
                    child: CategoryMenu(
                      header: "Parent",
                      actions: _parentActions(),
                      primaryColor: Mode.parent.color,
                    ),
                  ),
                ],
              ),
            );
          } else {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: SingleChildScrollView(
                    child: CategoryMenu(
                      header: "Couple",
                      actions: _coupleActions(),
                      primaryColor: Mode.couple.color,
                      isLandscape: true,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: SingleChildScrollView(
                    child: CategoryMenu(
                      header: "Family",
                      actions: _familyActions(),
                      primaryColor: Mode.family.color,
                      isLandscape: true,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: SingleChildScrollView(
                    child: CategoryMenu(
                      header: "Parent",
                      actions: _parentActions(),
                      primaryColor: Mode.parent.color,
                      isLandscape: true,
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  List<MenuItem> _coupleActions() {
    return [
      MenuItem(
        name: 'Conversations',
        coverUrl:
            'https://img.freepik.com/free-vector/fast-date-couple-love_80328-57.jpg?t=st=1746457148~exp=1746460748~hmac=f18313afe92b9b63cd55f22f8df3c9c195162a1e5bb32c900c4ef17d57467852&w=1060',
        onTap: () async {
          await Future.delayed(const Duration(milliseconds: 150));
          onNavigate(CoupleConversationsPage(), color: Mode.couple.color);
        },
      ),
      MenuItem(
        name: 'Self-care',
        coverUrl:
            'https://img.freepik.com/free-vector/hand-drawn-toxic-relationship-illustration_23-2150790185.jpg?t=st=1746457282~exp=1746460882~hmac=1b3b26112602b8f1b0e784009147cbf50f64e7184f36a68b79d375560547ca5c&w=740',
        onTap: () async {
          await Future.delayed(const Duration(milliseconds: 150));
          onNavigate(SelfCarePage(), color: Mode.couple.color);
        },
      ),
      MenuItem(
          name: 'Growth',
          coverUrl:
              'https://img.freepik.com/free-vector/happy-valentine-flat-illustration-design-set_23-2149242637.jpg?t=st=1746457382~exp=1746460982~hmac=fc72c960c1433191fd45d2d882d4090c0f83762467a58ef570db3a6a27990b74&w=740',
          onTap: () async {
            await Future.delayed(const Duration(milliseconds: 150));
            onNavigate(NotImplemented());
          }),
    ];
  }

  List<MenuItem> _familyActions() {
    return [
      MenuItem(
          name: 'Conversations',
          coverUrl:
              'https://img.freepik.com/premium-vector/family-conversation-isolated-cartoon-vector-illustration_107173-34826.jpg?w=740',
          onTap: () async {
            await Future.delayed(const Duration(milliseconds: 150));
            onNavigate(FamilyConversationsPage(), color: Mode.family.color);
          }),
      MenuItem(
          name: 'Leisure',
          coverUrl:
              'https://img.freepik.com/free-vector/hand-drawn-family-moments-illustration_23-2150220315.jpg?t=st=1746457596~exp=1746461196~hmac=187f86d4dba955fb4ce2b1bd246bcd9eefb3ace9dd0b25e87b7c6521b3a3c2be&w=1060',
          onTap: () async {
            await Future.delayed(const Duration(milliseconds: 150));
            onNavigate(LeisurePage(), color: Mode.family.color);
          }),
      MenuItem(
        name: 'Growth',
        coverUrl:
            'https://imgs.search.brave.com/6m3xgQN3DlbdTGDHkHgGvbXk5QyaqyaVM6NfkR1Crj0/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzA3LzQxLzcxLzkz/LzM2MF9GXzc0MTcx/OTM5NF9DOUJQM1li/aVhTSjdXc3BTREx0/S2RZeFpLS1dsZjBK/ei5qcGc',
        onTap: () => onNavigate(NotImplemented()),
      ),
    ];
  }

  List<MenuItem> _parentActions() {
    return [
      MenuItem(
          name: 'Talks',
          coverUrl:
              'https://img.freepik.com/free-vector/asian-family-concept-illustration_114360-12099.jpg?t=st=1746640286~exp=1746643886~hmac=684cd45aac03092bcc9fdba7bb974922d3a74f383855123afff0c63da6279999&w=740',
          onTap: () async {
            await Future.delayed(const Duration(milliseconds: 150));
            onNavigate(TalksPage(), color: Mode.parent.color);
          }),
      MenuItem(
        name: 'Upbringing',
        coverUrl:
            'https://img.freepik.com/premium-vector/family-hikes-mountains-morning_701961-8958.jpg?w=996',
        onTap: () => onNavigate(UpbringingPage(), color: Mode.parent.color),
      ),
      MenuItem(
        name: 'Growth',
        coverUrl:
            'https://img.freepik.com/free-vector/decision-making-abstract-concept_335657-3039.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
        onTap: () => onNavigate(NotImplemented()),
      ),
    ];
  }
}

class _CustomTabBar extends StatelessWidget {
  const _CustomTabBar({
    required TabController tabController,
    required this.tabLabelFontSize,
  }) : _tabController = tabController;

  final TabController _tabController;
  final double tabLabelFontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          _buildTabButton(
            label: "Menu",
            isSelected: _tabController.index == 0,
            onTap: () => _tabController.animateTo(0),
          ),
          const SizedBox(width: 16.0),
          _buildTabButton(
            label: "Dashboard",
            isSelected: _tabController.index == 1,
            onTap: () => _tabController.animateTo(1),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          backgroundColor: isSelected
              ? FamRiseColorPalette.blackGreySwatch[600]
              : FamRiseColorPalette.white,
          foregroundColor: isSelected
              ? FamRiseColorPalette.white
              : FamRiseColorPalette.blackGreySwatch[600],
          side: BorderSide(
            color: FamRiseColorPalette.blackGreySwatch[600]!,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: tabLabelFontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
