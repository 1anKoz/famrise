import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:flutter/material.dart';
import 'package:famrise/shared/core/models/menu_item.dart';

class CategoryMenu extends StatelessWidget {
  final String header;
  final List<MenuItem> actions;
  final MaterialColor primaryColor;
  final bool isLandscape;

  final double _baseCardHeight = 150.0;
  final double _baseCardWidth = 150.0;

  final double _baseHeaderFontSize = 20.0;
  final double _baseCardTitleFontSize = 16.0;

  const CategoryMenu({
    super.key,
    required this.header,
    required this.actions,
    required this.primaryColor,
    this.isLandscape = false,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double cardHeight = _calculateCardHeight(context);
        final double cardWidth = _calculateCardWidth(context);

        if (!isLandscape) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 15),
              _buildHeader(context),
              Expanded(
                child: _buildHorizontalScrollingList(
                    context, cardHeight, cardWidth),
              ),
            ],
          );
        } else {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildHeader(context),
              _buildVerticalScrollingList(context, cardHeight, cardWidth),
            ],
          );
        }
      },
    );
  }

  double _calculateCardHeight(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return _baseCardHeight * (0.8 + (screenHeight / 1500));
  }

  double _calculateCardWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseCardWidth * (0.8 + (screenWidth / 1500));
  }

  double _calculateHeaderFontSize(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return _baseHeaderFontSize * (0.9 + (screenWidth / 2500));
  }

  double _calculateCardTitleFontSize(BuildContext context, bool isPrimary) {
    final screenWidth = MediaQuery.of(context).size.width;
    final baseSize =
        isPrimary ? _baseCardTitleFontSize : _baseCardTitleFontSize - 2;
    return baseSize * (0.9 + (screenWidth / 2500));
  }

  Widget _buildHeader(BuildContext context) {
    final headerFontSize = _calculateHeaderFontSize(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
                fontSize: headerFontSize,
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

  Widget _buildHorizontalScrollingList(
      BuildContext context, double cardHeight, double cardWidth) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double totalContentWidth = (cardWidth + 20) * actions.length;
        bool needsScrolling = totalContentWidth > constraints.maxWidth;

        return SizedBox(
          height: cardHeight + 20,
          child: needsScrolling
              ? ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  separatorBuilder: (_, __) => const SizedBox(width: 20),
                  itemCount: actions.length,
                  itemBuilder: (context, index) => _buildCard(
                    context,
                    actions[index],
                    primaryColor,
                    width: cardWidth,
                    height: cardHeight,
                  ),
                )
              : Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: actions
                        .map((action) => _buildCard(
                              context,
                              action,
                              primaryColor,
                              width: cardWidth,
                              height: cardHeight,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 10),
                            ))
                        .toList(),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildVerticalScrollingList(
      BuildContext context, double cardHeight, double cardWidth) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double totalContentHeight = (cardHeight + 20) * actions.length;
        bool needsScrolling = totalContentHeight > constraints.maxHeight;

        if (needsScrolling) {
          return ListView.separated(
            shrinkWrap: true,
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 10),
            separatorBuilder: (_, __) => const SizedBox(height: 20),
            itemCount: actions.length,
            itemBuilder: (context, index) => Align(
              alignment: Alignment.center,
              child: _buildCard(
                context,
                actions[index],
                primaryColor,
                width: cardWidth,
                height: cardHeight,
              ),
            ),
          );
        } else {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: actions
                .map((action) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: _buildCard(
                        context,
                        action,
                        primaryColor,
                        width: cardWidth,
                        height: cardHeight,
                      ),
                    ))
                .toList(),
          );
        }
      },
    );
  }

  Widget _buildCard(
    BuildContext context,
    MenuItem action,
    MaterialColor color, {
    EdgeInsetsGeometry? margin,
    required double width,
    required double height,
  }) {
    final bool isPrimary = color == primaryColor;
    final double titleFontSize =
        _calculateCardTitleFontSize(context, isPrimary);

    return Container(
      margin: margin,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: action.onTap,
          splashColor: color[500]!.withValues(alpha: 0.3),
          highlightColor: color[500]!.withValues(alpha: 0.1),
          child: Ink(
            width: width,
            height: height,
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
                padding: EdgeInsets.symmetric(
                  vertical: 4.0 + (width / 150),
                  horizontal: 8.0 + (width / 150),
                ),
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
                    color: isPrimary
                        ? color[800]
                        : FamRiseColorPalette.blackGreySwatch[500],
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
