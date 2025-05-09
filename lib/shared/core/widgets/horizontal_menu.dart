import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:flutter/material.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette_old.dart';
import 'package:famrise/shared/core/models/menu_item.dart';

class HorizontalMenu extends StatelessWidget {
  final String header;
  final List<MenuItem> actions;
  final MaterialColor primaryColor;

  final double cardHeight = 150;
  final double cardWidth = 150;

  const HorizontalMenu({
    super.key,
    required this.header,
    required this.actions,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double totalWidth =
            actions.length * cardWidth + (actions.length - 1) * 20 + 40;
        bool isScrollable = totalWidth > constraints.maxWidth;

        return Column(
          children: [
            const SizedBox(height: 30),
            _buildHeader(),
            SizedBox(
              height: cardHeight,
              width: double.infinity,
              child: _buildCardList(isScrollable),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: primaryColor[400],
              thickness: 2.0,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              header,
              style: TextStyle(
                color: primaryColor[400],
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Divider(
              color: primaryColor[400],
              thickness: 2.0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardList(bool isScrollable) {
    return Builder(builder: (context) {
      if (isScrollable) {
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          separatorBuilder: (_, __) => const SizedBox(width: 20),
          itemCount: actions.length,
          itemBuilder: (context, index) =>
              _buildCard(context, actions[index], primaryColor),
        );
      } else {
        return Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: actions
                .map((action) => _buildCard(
                    context, action, FamRiseColorPaletteOld.orangeSwatch,
                    margin: const EdgeInsets.symmetric(horizontal: 10)))
                .toList(),
          ),
        );
      }
    });
  }

  Widget _buildCard(BuildContext context, MenuItem action, MaterialColor color,
      {EdgeInsetsGeometry? margin}) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: action.onTap,
        splashColor: color[500]!.withValues(alpha: 0.3),
        highlightColor: color[500]!.withValues(alpha: 0.1),
        child: Ink(
          width: cardWidth,
          height: cardHeight,
          decoration: BoxDecoration(
            border: Border.all(
              color: color[400]!,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: NetworkImage(action.coverUrl),
              fit: BoxFit.cover,
            ),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
              decoration: BoxDecoration(
                color: FamRiseColorPalette.blackGreySwatch[100]!
                    .withValues(alpha: 0.8),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(14),
                  bottomRight: Radius.circular(14),
                ),
              ),
              child: Text(
                action.name,
                style: TextStyle(
                  color: color == primaryColor
                      ? color[800]
                      : FamRiseColorPaletteOld.tealSwatch[500],
                  fontSize: color == primaryColor ? 16.0 : 14.0,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
