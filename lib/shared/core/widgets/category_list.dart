import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/models/conversation_category_tile.dart';
import 'package:flutter/material.dart';

//TODO: display only those categories that have decks
class CategoryList extends StatelessWidget {
  final List<ConversationCategoryTile> categories;
  final Mode mode;

  const CategoryList({super.key, required this.categories, required this.mode});

  @override
  Widget build(BuildContext context) {
    // Get the screen width
    double screenWidth = MediaQuery.of(context).size.width;

    // Calculate the number of columns based on the screen width
    int crossAxisCount;
    if (screenWidth < 600) {
      crossAxisCount = 2; // Small screens
    } else if (screenWidth < 1200) {
      crossAxisCount = 3; // Medium screens
    } else {
      crossAxisCount = 4; // Large screens
    }

    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 4 / 5, // Aspect ratio of each grid item
      ),
      itemCount: categories.length, // Number of items in the grid
      itemBuilder: (BuildContext context, int index) {
        return GestureDetector(
          onTap: () {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) =>
            //         DecksPage(category: categories[index].category),
            //   ),
            // );
          },
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: mode.color[500]!,
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    categories[index].coverUrl,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 4.0, horizontal: 8.0),
                    decoration: BoxDecoration(
                      color: FamRiseColorPalette.blackGreySwatch[100]!
                          .withValues(alpha: 0.8),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(14),
                        bottomRight: Radius.circular(14),
                      ),
                    ),
                    child: Text(
                      categories[index].name,
                      style: TextStyle(
                        color: mode.color[700],
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
