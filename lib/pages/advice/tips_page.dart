import 'package:card_swiper/card_swiper.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/tip.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/tip_service.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class TipsPage extends StatefulWidget {
  final Mode mode;

  const TipsPage({
    super.key,
    required this.mode,
  });

  @override
  State<TipsPage> createState() => _TipsPageState();
}

class _TipsPageState extends State<TipsPage> {
  final SwiperController _swiperController = SwiperController();
  final TipService _tipService = TipService();
  final List<Tip> _tips = [];
  int _currentIndex = 0;
  bool _isLoadingMore = false;

  // Base font sizes for responsive scaling
  final double _baseTitleFontSize = 20.0;
  final double _baseContentFontSize = 18.0;
  final double _baseFooterFontSize = 14.0;
  final double _baseButtonLabelFontSize = 16.0;

  @override
  void initState() {
    super.initState();
    _loadInitialTips();
  }

  @override
  void dispose() {
    _swiperController.dispose();
    super.dispose();
  }

  void _loadInitialTips() {
    setState(() {
      _tips.add(_tipService.getRandomTip());
      _tips.add(_tipService.getRandomTip());
    });
  }

  Future<void> _loadMoreTips() async {
    if (_isLoadingMore) return;

    setState(() {
      _isLoadingMore = true;
    });

    //TODO: Remove this delay in production
    await Future.delayed(const Duration(milliseconds: 300));

    setState(() {
      _tips.add(_tipService.getRandomTip());
      _isLoadingMore = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Determine orientation
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Calculate responsive scale factor
    final scaleFactor = 0.9 + (screenWidth / 2500);

    // Calculate card dimensions based on screen size and orientation
    final cardWidth = isLandscape
        ? screenWidth * 0.45 // Less width in landscape
        : screenWidth * 0.85; // Most of the width in portrait

    final cardHeight = isLandscape
        ? screenHeight * 0.75 // Most of the height in landscape
        : screenHeight * 0.65; // Less height in portrait for buttons

    // Calculate responsive font sizes
    final titleFontSize = _baseTitleFontSize * scaleFactor;
    final contentFontSize = _baseContentFontSize * scaleFactor;
    final footerFontSize = _baseFooterFontSize * scaleFactor;
    final buttonLabelFontSize = _baseButtonLabelFontSize * scaleFactor;

    // Calculate responsive spacing
    final horizontalSpacing = 16.0 * scaleFactor;
    final verticalSpacing = 16.0 * scaleFactor;

    return SecondaryLayout(
      title: "Tips",
      mode: widget.mode,
      child: Container(
        color: FamRiseColorPalette.blackGreySwatch[50],
        child: isLandscape
            ? _buildLandscapeLayout(
                cardWidth,
                cardHeight,
                titleFontSize,
                contentFontSize,
                footerFontSize,
                buttonLabelFontSize,
                horizontalSpacing,
                verticalSpacing,
              )
            : _buildPortraitLayout(
                cardWidth,
                cardHeight,
                titleFontSize,
                contentFontSize,
                footerFontSize,
                buttonLabelFontSize,
                horizontalSpacing,
                verticalSpacing,
              ),
      ),
    );
  }

  // Layout for portrait orientation
  Widget _buildPortraitLayout(
    double cardWidth,
    double cardHeight,
    double titleFontSize,
    double contentFontSize,
    double footerFontSize,
    double buttonLabelFontSize,
    double horizontalSpacing,
    double verticalSpacing,
  ) {
    return Column(
      children: [
        SizedBox(height: verticalSpacing * 1.5),
        Expanded(
          child: Swiper(
            controller: _swiperController,
            axisDirection: AxisDirection.right,
            loop: false,
            itemBuilder: (BuildContext context, int index) {
              if (index < _tips.length) {
                return _buildTipCard(
                  _tips[index],
                  index + 1,
                  titleFontSize,
                  contentFontSize,
                  footerFontSize,
                );
              } else {
                return _buildLoadingCard(contentFontSize);
              }
            },
            itemCount: _tips.length + 1,
            itemWidth: cardWidth,
            itemHeight: cardHeight,
            layout: SwiperLayout.STACK,
            index: _currentIndex,
            viewportFraction: 0.9,
            scale: 0.95, // Adjust to make cards closer together
            onIndexChanged: (int index) {
              setState(() {
                _currentIndex = index;
              });

              if (index == _tips.length - 1) {
                _loadMoreTips();
              }
            },
          ),
        ),
        SizedBox(height: verticalSpacing),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalSpacing,
            vertical: verticalSpacing,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: _buildNavigationButton(
                  onPressed: _currentIndex > 0
                      ? () {
                          _swiperController.previous();
                        }
                      : null,
                  label: "Previous",
                  icon: Icons.arrow_back_rounded,
                  isPrimary: false,
                  fontSize: buttonLabelFontSize,
                  isDisabled: _currentIndex <= 0,
                ),
              ),
              SizedBox(width: horizontalSpacing),
              Expanded(
                child: _buildNavigationButton(
                  onPressed: () {
                    _swiperController.next();
                  },
                  label: "Next",
                  icon: Icons.arrow_forward_rounded,
                  isPrimary: true,
                  fontSize: buttonLabelFontSize,
                  isDisabled: false,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Layout for landscape orientation
  Widget _buildLandscapeLayout(
    double cardWidth,
    double cardHeight,
    double titleFontSize,
    double contentFontSize,
    double footerFontSize,
    double buttonLabelFontSize,
    double horizontalSpacing,
    double verticalSpacing,
  ) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Swiper(
            controller: _swiperController,
            axisDirection: AxisDirection.right,
            loop: false,
            itemBuilder: (BuildContext context, int index) {
              if (index < _tips.length) {
                return _buildTipCard(
                  _tips[index],
                  index + 1,
                  titleFontSize,
                  contentFontSize,
                  footerFontSize,
                );
              } else {
                return _buildLoadingCard(contentFontSize);
              }
            },
            itemCount: _tips.length + 1,
            itemWidth: cardWidth,
            itemHeight: cardHeight,
            layout: SwiperLayout.STACK,
            index: _currentIndex,
            viewportFraction: 0.9,
            scale: 0.95, // Adjust to make cards closer together
            onIndexChanged: (int index) {
              setState(() {
                _currentIndex = index;
              });

              if (index == _tips.length - 1) {
                _loadMoreTips();
              }
            },
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalSpacing),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildNavigationButton(
                  onPressed: _currentIndex > 0
                      ? () {
                          _swiperController.previous();
                        }
                      : null,
                  label: "Previous",
                  icon: Icons.arrow_back_rounded,
                  isPrimary: false,
                  fontSize: buttonLabelFontSize,
                  isDisabled: _currentIndex <= 0,
                ),
                SizedBox(height: verticalSpacing),
                _buildNavigationButton(
                  onPressed: () {
                    _swiperController.next();
                  },
                  label: "Next",
                  icon: Icons.arrow_forward_rounded,
                  isPrimary: true,
                  fontSize: buttonLabelFontSize,
                  isDisabled: false,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Reusable navigation button
  Widget _buildNavigationButton({
    required VoidCallback? onPressed,
    required String label,
    required IconData icon,
    required bool isPrimary,
    required double fontSize,
    required bool isDisabled,
  }) {
    final Color buttonColor =
        isPrimary ? widget.mode.color[500]! : FamRiseColorPalette.white;

    final Color textIconColor =
        isPrimary ? FamRiseColorPalette.white : widget.mode.color[500]!;

    final Color disabledBgColor = FamRiseColorPalette.blackGreySwatch[100]!;
    final Color disabledFgColor = FamRiseColorPalette.blackGreySwatch[400]!;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isDisabled ? disabledBgColor : buttonColor,
        foregroundColor: isDisabled ? disabledFgColor : textIconColor,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        side: BorderSide(
          color: isDisabled
              ? FamRiseColorPalette.blackGreySwatch[300]!
              : widget.mode.color[500]!,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        disabledBackgroundColor: disabledBgColor,
        disabledForegroundColor: disabledFgColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!isPrimary)
            Icon(
              icon,
              size: fontSize + 2,
              color: isDisabled ? disabledFgColor : textIconColor,
            ),
          if (!isPrimary) const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
              color: isDisabled ? disabledFgColor : textIconColor,
            ),
          ),
          if (isPrimary) const SizedBox(width: 8),
          if (isPrimary)
            Icon(
              icon,
              size: fontSize + 2,
              color: isDisabled ? disabledFgColor : textIconColor,
            ),
        ],
      ),
    );
  }

  Widget _buildTipCard(
    Tip tip,
    int index,
    double titleFontSize,
    double contentFontSize,
    double footerFontSize,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: widget.mode.color[500]!,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.mode.color[300]!.withValues(alpha: 0.4),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  Icons.lightbulb_outline,
                  color: widget.mode.color[500],
                  size: titleFontSize + 6,
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: widget.mode.color[100],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    "Tip #$index",
                    style: TextStyle(
                      fontSize: titleFontSize * 0.7,
                      color: widget.mode.color[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Text(
                    tip.content,
                    style: TextStyle(
                      fontSize: contentFontSize,
                      height: 1.5,
                      color: FamRiseColorPalette.blackGreySwatch,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Center(
              child: Text(
                "FamRise - Tips",
                style: TextStyle(
                  fontSize: footerFontSize,
                  color: widget.mode.color[300],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingCard(double fontSize) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: widget.mode.color[300]!,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.mode.color[200]!.withValues(alpha: 0.4),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                color: widget.mode.color[500],
              ),
              const SizedBox(height: 24),
              Text(
                "Loading more tips...",
                style: TextStyle(
                  fontSize: fontSize * 0.9,
                  color: widget.mode.color[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
