import 'package:famrise/pages/couple/couple_conversations_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/models/menu_item.dart';
import 'package:famrise/shared/core/widgets/horizontal_menu.dart';
import 'package:famrise/shared/core/widgets/not_implemented.dart';
import 'package:flutter/material.dart';

//TODO: Create a decks page for each category
//TODO: Create a page for cards in the deck
//TODO: Add the same layout in the family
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

  void _goBack() {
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
                    icon: Icon(Icons.arrow_back),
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
            child: _CustomTabBar(tabController: _tabController),
          ),
        ),
        Expanded(
          child: _CustomTabBarView(
            tabController: _tabController,
            onNavigate: _navigateToPage,
          ),
        ),
      ],
    );
  }

// TODO: Try to use real buttons instead of GestureDetector
  Widget _buildActionButton({
    required String label,
    required Icon icon,
    required VoidCallback onTap,
    MaterialColor? color,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: FamRiseColorPalette.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: color?[500] ?? FamRiseColorPalette.blackGreySwatch[600]!,
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: IconTheme(
                    data: IconThemeData(
                        color: color?[500] ??
                            FamRiseColorPalette.blackGreySwatch[600]!),
                    child: icon,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    label,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: color?[500] ??
                            FamRiseColorPalette.blackGreySwatch[600]!),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomTabBarView extends StatelessWidget {
  const _CustomTabBarView({
    required this.tabController,
    required this.onNavigate,
  });

  final TabController tabController;
  final Function(Widget, {MaterialColor? color}) onNavigate;

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Container(
          color: FamRiseColorPalette.blackGreySwatch[50],
          child: Column(
            children: [
              HorizontalMenu(
                header: "Couple",
                actions: [
                  MenuItem(
                    name: 'Conversations',
                    coverUrl:
                        'https://img.freepik.com/free-vector/fast-date-couple-love_80328-57.jpg?t=st=1746457148~exp=1746460748~hmac=f18313afe92b9b63cd55f22f8df3c9c195162a1e5bb32c900c4ef17d57467852&w=1060',
                    targetPage: CoupleConversationsPage(),
                    onTap: () => onNavigate(CoupleConversationsPage(),
                        color: Mode.couple.color),
                  ),
                  MenuItem(
                    name: 'Self-care',
                    coverUrl:
                        'https://img.freepik.com/free-vector/hand-drawn-toxic-relationship-illustration_23-2150790185.jpg?t=st=1746457282~exp=1746460882~hmac=1b3b26112602b8f1b0e784009147cbf50f64e7184f36a68b79d375560547ca5c&w=740',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(NotImplemented()),
                  ),
                  MenuItem(
                    name: 'Growth',
                    coverUrl:
                        'https://img.freepik.com/free-vector/happy-valentine-flat-illustration-design-set_23-2149242637.jpg?t=st=1746457382~exp=1746460982~hmac=fc72c960c1433191fd45d2d882d4090c0f83762467a58ef570db3a6a27990b74&w=740',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(
                      NotImplemented(),
                    ),
                  ),
                ],
                primaryColor: Mode.couple.color,
              ),
              HorizontalMenu(
                header: "Family",
                actions: [
                  MenuItem(
                    name: 'Conversations',
                    coverUrl:
                        'https://img.freepik.com/premium-vector/family-conversation-isolated-cartoon-vector-illustration_107173-34826.jpg?w=740',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(NotImplemented()),
                  ),
                  MenuItem(
                    name: 'Activities',
                    coverUrl:
                        'https://img.freepik.com/free-vector/hand-drawn-family-moments-illustration_23-2150220315.jpg?t=st=1746457596~exp=1746461196~hmac=187f86d4dba955fb4ce2b1bd246bcd9eefb3ace9dd0b25e87b7c6521b3a3c2be&w=1060',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(NotImplemented()),
                  ),
                  MenuItem(
                    name: 'Growth',
                    coverUrl:
                        'https://imgs.search.brave.com/6m3xgQN3DlbdTGDHkHgGvbXk5QyaqyaVM6NfkR1Crj0/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzA3LzQxLzcxLzkz/LzM2MF9GXzc0MTcx/OTM5NF9DOUJQM1li/aVhTSjdXc3BTREx0/S2RZeFpLS1dsZjBK/ei5qcGc',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(NotImplemented()),
                  ),
                ],
                primaryColor: Mode.family.color,
              ),
              HorizontalMenu(
                header: "Parent",
                actions: [
                  MenuItem(
                    name: 'Talks',
                    coverUrl:
                        'https://img.freepik.com/free-vector/asian-family-concept-illustration_114360-12099.jpg?t=st=1746640286~exp=1746643886~hmac=684cd45aac03092bcc9fdba7bb974922d3a74f383855123afff0c63da6279999&w=740',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(NotImplemented()),
                  ),
                  MenuItem(
                    name: 'Upbringing',
                    coverUrl:
                        'https://img.freepik.com/premium-vector/family-hikes-mountains-morning_701961-8958.jpg?w=996',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(NotImplemented()),
                  ),
                  MenuItem(
                    name: 'Guidance',
                    coverUrl:
                        'https://img.freepik.com/free-vector/unmarried-parents-abstract-concept-vector-illustration-unmarried-couple-fighting-partners-living-together-single-pregnant-woman-divorce-separation-unwed-mother-abstract-metaphor_335657-1381.jpg?t=st=1746640289~exp=1746643889~hmac=a9a689cb9fd71c2347f7ae5b14b05ca05677044f563f7f7b75839ebb021e3c89&w=740',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(NotImplemented()),
                  ),
                  MenuItem(
                    name: 'Growth',
                    coverUrl:
                        'https://img.freepik.com/free-vector/unmarried-parents-abstract-concept-vector-illustration-unmarried-couple-fighting-partners-living-together-single-pregnant-woman-divorce-separation-unwed-mother-abstract-metaphor_335657-1381.jpg?t=st=1746640289~exp=1746643889~hmac=a9a689cb9fd71c2347f7ae5b14b05ca05677044f563f7f7b75839ebb021e3c89&w=740',
                    targetPage: NotImplemented(),
                    onTap: () => onNavigate(NotImplemented()),
                  ),
                ],
                primaryColor: Mode.parent.color,
              ),
            ],
          ),
        ),
        Center(child: Text("Content for Dashboard")),
      ],
    );
  }
}

class _CustomTabBar extends StatelessWidget {
  const _CustomTabBar({
    required TabController tabController,
  }) : _tabController = tabController;

  final TabController _tabController;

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
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected
                ? FamRiseColorPalette.blackGreySwatch[600]
                : FamRiseColorPalette.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: FamRiseColorPalette.blackGreySwatch[600]!,
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? FamRiseColorPalette.white
                      : FamRiseColorPalette.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
