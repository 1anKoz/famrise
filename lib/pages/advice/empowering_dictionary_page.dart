import 'package:card_swiper/card_swiper.dart';
import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/empowering_dictionary.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/empowering_dictionary_service.dart';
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
    // Start with 3 random entries
    setState(() {
      _entries.add(_dictionaryService.getRandomEntry());
      _entries.add(_dictionaryService.getRandomEntry());
      _entries.add(_dictionaryService.getRandomEntry());
    });
  }

  Future<void> _loadMoreEntries() async {
    if (_isLoadingMore) return;

    setState(() {
      _isLoadingMore = true;
    });

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    setState(() {
      _entries.add(_dictionaryService.getRandomEntry());
      _isLoadingMore = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: "Empowering Dictionary",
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
                  if (index < _entries.length) {
                    return _buildDictionaryCard(_entries[index], index + 1);
                  } else {
                    return _buildLoadingCard();
                  }
                },
                itemCount: _entries.length + 1, // +1 for loading card
                itemWidth: 350.0,
                itemHeight: 650.0,
                layout: SwiperLayout.STACK,
                index: _currentIndex,
                onIndexChanged: (int index) {
                  setState(() {
                    _currentIndex = index;
                  });

                  // If we're at the second to last card, load a new one
                  if (index == _entries.length - 1) {
                    _loadMoreEntries();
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

  Widget _buildDictionaryCard(EmpoweringDictionary entry, int index) {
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
                    "Entry #$index",
                    style: TextStyle(
                      color: widget.mode.color[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "INSTEAD OF SAYING:",
                        style: TextStyle(
                          fontSize: 14,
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
                            fontSize: 18,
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
                          fontSize: 14,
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
                            fontSize: 18,
                            color: widget.mode.color[900],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                "FamRise - Empowering Dictionary",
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
              color: widget.mode.color[200]!.withOpacity(0.4),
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
