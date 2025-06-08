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
    // Start with 3 random tips
    setState(() {
      _tips.add(_tipService.getRandomTip());
      _tips.add(_tipService.getRandomTip());
      _tips.add(_tipService.getRandomTip());
    });
  }

  Future<void> _loadMoreTips() async {
    if (_isLoadingMore) return;

    setState(() {
      _isLoadingMore = true;
    });

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    setState(() {
      _tips.add(_tipService.getRandomTip());
      _isLoadingMore = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: "Tips",
      mode: widget.mode,
      child: Container(
        color: FamRiseColorPalette.blackGreySwatch[50],
        child: Column(
          children: [
            const SizedBox(height: 32),
            Expanded(
              child: Swiper(
                controller: _swiperController,
                axisDirection: AxisDirection.right,
                loop: false,
                itemBuilder: (BuildContext context, int index) {
                  if (index < _tips.length) {
                    return _buildTipCard(_tips[index], index + 1);
                  } else {
                    return _buildLoadingCard();
                  }
                },
                itemCount: _tips.length + 1,
                itemWidth: 350.0,
                itemHeight: 650.0,
                layout: SwiperLayout.STACK,
                index: _currentIndex,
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
            const SizedBox(height: 16),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _currentIndex > 0
                          ? () {
                              _swiperController.previous();
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: FamRiseColorPalette.white,
                        foregroundColor: widget.mode.color[500],
                        side: BorderSide(
                          color: widget.mode.color[500]!,
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        disabledBackgroundColor:
                            FamRiseColorPalette.blackGreySwatch[100],
                        disabledForegroundColor:
                            FamRiseColorPalette.blackGreySwatch[400],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.arrow_back_rounded,
                            color: _currentIndex > 0
                                ? widget.mode.color[500]
                                : FamRiseColorPalette.blackGreySwatch[400],
                            size: 24,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Previous",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _swiperController.next();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.mode.color[500],
                        foregroundColor: FamRiseColorPalette.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Next",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: FamRiseColorPalette.white,
                            size: 24,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard(Tip tip, int index) {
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
                  size: 28,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: widget.mode.color[100],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    "Tip #$index",
                    style: TextStyle(
                      color: widget.mode.color[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: Center(
                child: Text(
                  tip.content,
                  style: const TextStyle(
                    fontSize: 20,
                    height: 1.5,
                    color: FamRiseColorPalette.blackGreySwatch,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Removed tags section
            Center(
              child: Text(
                "FamRise - Tips",
                style: TextStyle(
                  fontSize: 14,
                  color: widget.mode.color[300],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingCard() {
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
                  fontSize: 18,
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
