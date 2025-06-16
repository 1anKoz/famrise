import 'package:card_swiper/card_swiper.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/empowering_dictionary.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/empowering_dictionary_service.dart';
import 'package:famrise/shared/core/utils/responsive_utils.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class EmpoweringDictionaryPage extends StatefulWidget {
  final Mode mode;

  const EmpoweringDictionaryPage({
    super.key,
    required this.mode,
  });

  @override
  State<EmpoweringDictionaryPage> createState() =>
      _EmpoweringDictionaryPageState();
}

class _EmpoweringDictionaryPageState extends State<EmpoweringDictionaryPage> {
  final SwiperController _swiperController = SwiperController();
  final EmpoweringDictionaryService _dictionaryService =
      EmpoweringDictionaryService();
  final List<EmpoweringDictionary> _entries = [];
  int _currentIndex = 0;
  bool _isLoadingMore = false;

  final double _baseTitleFontSize = 20.0;
  final double _baseContentFontSize = 18.0;
  final double _baseSmallTextFontSize = 14.0;
  final double _baseButtonLabelFontSize = 16.0;
  final double _baseIconSize = 24.0;

  @override
  void initState() {
    super.initState();
    _loadInitialEntries();
  }

  @override
  void dispose() {
    _swiperController.dispose();
    super.dispose();
  }

  void _loadInitialEntries() {
    setState(() {
      _entries.add(_dictionaryService.getRandomEntry());
      _entries.add(_dictionaryService.getRandomEntry());
    });
  }

  Future<void> _loadMoreEntries() async {
    if (_isLoadingMore) return;

    setState(() {
      _isLoadingMore = true;
    });

    //TODO: remove this delay in production
    await Future.delayed(const Duration(milliseconds: 300));

    setState(() {
      _entries.add(_dictionaryService.getRandomEntry());
      _isLoadingMore = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape = ResponsiveUtils.isLandscape(context);

    final screenWidth = ResponsiveUtils.getScreenWidth(context);
    final screenHeight = ResponsiveUtils.getScreenHeight(context);

    final scaleFactor = ResponsiveUtils.getScaleFactor(context);

    final cardWidth = isLandscape ? screenWidth * 0.45 : screenWidth * 0.85;

    final cardHeight = isLandscape ? screenHeight * 0.75 : screenHeight * 0.65;

    final titleFontSize = _baseTitleFontSize * scaleFactor;
    final contentFontSize = _baseContentFontSize * scaleFactor;
    final smallTextFontSize = _baseSmallTextFontSize * scaleFactor;
    final buttonLabelFontSize = _baseButtonLabelFontSize * scaleFactor;
    final iconSize = _baseIconSize * scaleFactor;

    final horizontalSpacing = 16.0 * scaleFactor;
    final verticalSpacing = 16.0 * scaleFactor;

    return SecondaryLayout(
      title: "Empowering Dictionary",
      mode: widget.mode,
      child: Container(
        color: FamRiseColorPalette.blackGreySwatch[50],
        child: isLandscape
            ? _buildLandscapeLayout(
                cardWidth,
                cardHeight,
                titleFontSize,
                contentFontSize,
                smallTextFontSize,
                buttonLabelFontSize,
                iconSize,
                horizontalSpacing,
                verticalSpacing,
              )
            : _buildPortraitLayout(
                cardWidth,
                cardHeight,
                titleFontSize,
                contentFontSize,
                smallTextFontSize,
                buttonLabelFontSize,
                iconSize,
                horizontalSpacing,
                verticalSpacing,
              ),
      ),
    );
  }

  Widget _buildPortraitLayout(
    double cardWidth,
    double cardHeight,
    double titleFontSize,
    double contentFontSize,
    double smallTextFontSize,
    double buttonLabelFontSize,
    double iconSize,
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
              if (index < _entries.length) {
                return _buildDictionaryCard(
                  _entries[index],
                  index + 1,
                  titleFontSize,
                  contentFontSize,
                  smallTextFontSize,
                  iconSize,
                );
              } else {
                return _buildLoadingCard(contentFontSize, smallTextFontSize);
              }
            },
            itemCount: _entries.length + 1,
            itemWidth: cardWidth,
            itemHeight: cardHeight,
            layout: SwiperLayout.STACK,
            index: _currentIndex,
            viewportFraction: 0.9,
            scale: 0.95,
            onIndexChanged: (int index) {
              setState(() {
                _currentIndex = index;
              });

              if (index == _entries.length - 1) {
                _loadMoreEntries();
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
                  iconSize: iconSize,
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
                  iconSize: iconSize,
                  isDisabled: false,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLandscapeLayout(
    double cardWidth,
    double cardHeight,
    double titleFontSize,
    double contentFontSize,
    double smallTextFontSize,
    double buttonLabelFontSize,
    double iconSize,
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
              if (index < _entries.length) {
                return _buildDictionaryCard(
                  _entries[index],
                  index + 1,
                  titleFontSize,
                  contentFontSize,
                  smallTextFontSize,
                  iconSize,
                );
              } else {
                return _buildLoadingCard(contentFontSize, smallTextFontSize);
              }
            },
            itemCount: _entries.length + 1,
            itemWidth: cardWidth,
            itemHeight: cardHeight,
            layout: SwiperLayout.STACK,
            index: _currentIndex,
            viewportFraction: 0.9,
            scale: 0.95,
            onIndexChanged: (int index) {
              setState(() {
                _currentIndex = index;
              });

              if (index == _entries.length - 1) {
                _loadMoreEntries();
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
                  iconSize: iconSize,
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
                  iconSize: iconSize,
                  isDisabled: false,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationButton({
    required VoidCallback? onPressed,
    required String label,
    required IconData icon,
    required bool isPrimary,
    required double fontSize,
    required double iconSize,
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
              size: iconSize,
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
              size: iconSize,
              color: isDisabled ? disabledFgColor : textIconColor,
            ),
        ],
      ),
    );
  }

  Widget _buildDictionaryCard(
    EmpoweringDictionary entry,
    int index,
    double titleFontSize,
    double contentFontSize,
    double smallTextFontSize,
    double iconSize,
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
                  Icons.sync_alt,
                  color: widget.mode.color[500],
                  size: iconSize + 4,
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
                    "Entry #$index",
                    style: TextStyle(
                      fontSize: smallTextFontSize,
                      color: widget.mode.color[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 28),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final headerHeight = smallTextFontSize * 1.5;
                  final insteadBoxHeight = _estimateTextHeight(
                        entry.insteadOf,
                        contentFontSize,
                        constraints.maxWidth - 24,
                      ) +
                      24;

                  final spacerHeight = 32.0;

                  final tryHeaderHeight = smallTextFontSize * 1.5;
                  final tryBoxHeight = _estimateTextHeight(
                        entry.trySaying,
                        contentFontSize,
                        constraints.maxWidth - 24,
                      ) +
                      24;

                  final totalContentHeight = headerHeight +
                      8 +
                      insteadBoxHeight +
                      spacerHeight +
                      tryHeaderHeight +
                      8 +
                      tryBoxHeight;

                  final contentOverflows =
                      totalContentHeight > constraints.maxHeight;

                  if (contentOverflows) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: _buildCardContent(
                        entry,
                        smallTextFontSize,
                        contentFontSize,
                      ),
                    );
                  } else {
                    return Center(
                      child: _buildCardContent(
                        entry,
                        smallTextFontSize,
                        contentFontSize,
                      ),
                    );
                  }
                },
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                "FamRise - Empowering Dictionary",
                style: TextStyle(
                  fontSize: smallTextFontSize,
                  color: widget.mode.color[300],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardContent(
    EmpoweringDictionary entry,
    double smallTextFontSize,
    double contentFontSize,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "INSTEAD OF SAYING:",
              style: TextStyle(
                fontSize: smallTextFontSize,
                fontWeight: FontWeight.bold,
                color: FamRiseColorPalette.blackGreySwatch[600],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: FamRiseColorPalette.blackGreySwatch[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                entry.insteadOf,
                style: TextStyle(
                  fontSize: contentFontSize,
                  color: FamRiseColorPalette.blackGreySwatch[800],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "TRY:",
              style: TextStyle(
                fontSize: smallTextFontSize,
                fontWeight: FontWeight.bold,
                color: widget.mode.color[700],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: widget.mode.color[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: widget.mode.color[200]!,
                  width: 1,
                ),
              ),
              child: Text(
                entry.trySaying,
                style: TextStyle(
                  fontSize: contentFontSize,
                  color: widget.mode.color[900],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  double _estimateTextHeight(String text, double fontSize, double maxWidth) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(fontSize: fontSize),
      ),
      maxLines: null,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(maxWidth: maxWidth);
    return textPainter.height;
  }

  Widget _buildLoadingCard(double contentFontSize, double smallTextFontSize) {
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
                "Loading more entries...",
                style: TextStyle(
                  fontSize: contentFontSize,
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
