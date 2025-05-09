import 'package:famrise/shared/core/widgets/cards_swiper_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CardsPage extends StatefulWidget {
  @override
  _CardsPageState createState() => _CardsPageState();
}

class _CardsPageState extends State<CardsPage> {
  bool _shouldPlayAnimation = false;

  var cards = [
    {'text': 'Card 1', 'color': Colors.red},
    {'text': 'Card 2', 'color': Colors.green},
    {'text': 'Card 3', 'color': Colors.blue},
    {'text': 'Card 4', 'color': Colors.yellow},
    {'text': 'Card 5', 'color': Colors.orange},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: CardsSwiperWidget(
          onCardCollectionAnimationComplete: (value) {
            setState(() {
              _shouldPlayAnimation = value;
            });
          },
          shouldStartCardCollectionAnimation: _shouldPlayAnimation,
          cardData: cards,
          animationDuration: const Duration(milliseconds: 600),
          downDragDuration: const Duration(milliseconds: 200),
          onCardChange: (index) {},
          cardBuilder: (context, index, visibleIndex) {
            if (index < 0 || index >= cards.length) {
              return const SizedBox.shrink();
            }
            final card = cards[index];
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 0),
              transitionBuilder: (Widget child, Animation<double> animation) {
                final bool isIncoming =
                    child.key == ValueKey<int>(visibleIndex);

                if (isIncoming) {
                  return FadeTransition(
                    opacity: animation,
                    child: child,
                  );
                } else {
                  return child;
                }
              },
              child: Container(
                key: ValueKey<int>(visibleIndex),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: card['color'] as Color,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 40,
                    )
                  ],
                ),
                width: 300,
                height: 200,
                alignment: Alignment.center,
                child: Text(
                  card['text'] as String,
                  style: const TextStyle(color: Colors.black12, fontSize: 12),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
