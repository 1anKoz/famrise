import 'package:famrise/pages/home/couple/couple_conversations_page.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette_old.dart';
import 'package:famrise/shared/core/models/menu_action.dart';
import 'package:famrise/shared/core/widgets/horizontal_menu.dart';
import 'package:famrise/shared/core/widgets/not_implemented.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Container(
          color: FamRiseColorPalette.blackGreySwatch[50],
          //TODO: Add some animations and/or shadows to the tabbar buttons so that it will switch more smoothly
          child: Padding(
            padding: const EdgeInsets.only(
              top: 8.0,
              bottom: 8.0,
            ),
            child: _CustomTabBar(tabController: _tabController),
          )),
      Expanded(
        child: _CustomTabBarView(tabController: _tabController),
      ),
    ]);
  }
}

class _CustomTabBarView extends StatelessWidget {
  const _CustomTabBarView({
    required TabController tabController,
  }) : _tabController = tabController;

  final TabController _tabController;

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: _tabController,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Container(
            color: FamRiseColorPalette.blackGreySwatch[50],
            child: Column(children: [
              HorizontalMenu(
                header: "Couple",
                actions: [
                  MenuItem(
                    name: 'Conversations',
                    coverUrl:
                        'https://img.freepik.com/free-vector/fast-date-couple-love_80328-57.jpg?t=st=1746457148~exp=1746460748~hmac=f18313afe92b9b63cd55f22f8df3c9c195162a1e5bb32c900c4ef17d57467852&w=1060',
                    targetPage: CoupleConversationsPage(),
                  ),
                  MenuItem(
                    name: 'Self-care',
                    coverUrl:
                        'https://img.freepik.com/free-vector/hand-drawn-toxic-relationship-illustration_23-2150790185.jpg?t=st=1746457282~exp=1746460882~hmac=1b3b26112602b8f1b0e784009147cbf50f64e7184f36a68b79d375560547ca5c&w=740',
                    targetPage: NotImplemented(),
                  ),
                  MenuItem(
                    name: 'Growth',
                    coverUrl:
                        'https://img.freepik.com/free-vector/happy-valentine-flat-illustration-design-set_23-2149242637.jpg?t=st=1746457382~exp=1746460982~hmac=fc72c960c1433191fd45d2d882d4090c0f83762467a58ef570db3a6a27990b74&w=740',
                    targetPage: NotImplemented(),
                  ),
                ],
                primaryColor: FamRiseColorPalette.primaryRedSwatch,
              ),
              HorizontalMenu(
                header: "Family",
                actions: [
                  MenuItem(
                    name: 'Conversations',
                    coverUrl:
                        'https://img.freepik.com/premium-vector/family-conversation-isolated-cartoon-vector-illustration_107173-34826.jpg?w=740',
                    targetPage: NotImplemented(),
                  ),
                  MenuItem(
                    name: 'Activities',
                    coverUrl:
                        'https://img.freepik.com/free-vector/hand-drawn-family-moments-illustration_23-2150220315.jpg?t=st=1746457596~exp=1746461196~hmac=187f86d4dba955fb4ce2b1bd246bcd9eefb3ace9dd0b25e87b7c6521b3a3c2be&w=1060',
                    targetPage: NotImplemented(),
                  ),
                  MenuItem(
                    name: 'Growth',
                    coverUrl:
                        'https://imgs.search.brave.com/6m3xgQN3DlbdTGDHkHgGvbXk5QyaqyaVM6NfkR1Crj0/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzA3LzQxLzcxLzkz/LzM2MF9GXzc0MTcx/OTM5NF9DOUJQM1li/aVhTSjdXc3BTREx0/S2RZeFpLS1dsZjBK/ei5qcGc',
                    targetPage: NotImplemented(),
                  ),
                ],
                primaryColor: FamRiseColorPalette.darkBrownSwatch,
              ),
              HorizontalMenu(
                header: "Parent",
                actions: [
                  MenuItem(
                    name: 'Talks',
                    coverUrl:
                        'https://img.freepik.com/free-vector/child-therapy-concept-illustration_114360-21382.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
                    targetPage: NotImplemented(),
                  ),
                  MenuItem(
                    name: 'Upbringing',
                    coverUrl:
                        'https://imgs.search.brave.com/6m3xgQN3DlbdTGDHkHgGvbXk5QyaqyaVM6NfkR1Crj0/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzA3LzQxLzcxLzkz/LzM2MF9GXzc0MTcx/OTM5NF9DOUJQM1li/aVhTSjdXc3BTREx0/S2RZeFpLS1dsZjBK/ei5qcGc',
                    targetPage: NotImplemented(),
                  ),
                  MenuItem(
                    name: 'Guidance',
                    coverUrl:
                        'https://imgs.search.brave.com/6m3xgQN3DlbdTGDHkHgGvbXk5QyaqyaVM6NfkR1Crj0/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzA3LzQxLzcxLzkz/LzM2MF9GXzc0MTcx/OTM5NF9DOUJQM1li/aVhTSjdXc3BTREx0/S2RZeFpLS1dsZjBK/ei5qcGc',
                    targetPage: NotImplemented(),
                  ),
                  MenuItem(
                    name: 'Growth',
                    coverUrl:
                        'https://imgs.search.brave.com/6m3xgQN3DlbdTGDHkHgGvbXk5QyaqyaVM6NfkR1Crj0/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzA3LzQxLzcxLzkz/LzM2MF9GXzc0MTcx/OTM5NF9DOUJQM1li/aVhTSjdXc3BTREx0/S2RZeFpLS1dsZjBK/ei5qcGc',
                    targetPage: NotImplemented(),
                  ),
                ],
                primaryColor: FamRiseColorPalette.mintGreenSwatch,
              ),
            ])),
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
          Expanded(
            child: GestureDetector(
              onTap: () => _tabController.animateTo(0),
              child: Container(
                decoration: BoxDecoration(
                  color: _tabController.index == 0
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
                      "Menu",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: _tabController.index == 0
                              ? FamRiseColorPalette.white
                              : FamRiseColorPalette.black),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: GestureDetector(
              onTap: () => _tabController.animateTo(1),
              child: Container(
                decoration: BoxDecoration(
                  color: _tabController.index == 1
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
                      "Dashboard",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: _tabController.index == 1
                            ? FamRiseColorPalette.white
                            : FamRiseColorPalette.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
