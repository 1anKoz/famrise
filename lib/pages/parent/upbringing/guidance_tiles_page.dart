import 'package:famrise/pages/parent/upbringing/guidance_details_page.dart';
import 'package:famrise/shared/core/entities/guidance_tile.dart';
import 'package:famrise/shared/core/enums/guidance_age.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/guidance_tile_service.dart';
import 'package:famrise/shared/core/widgets/list_item_card.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class GuidanceTilesPage extends StatelessWidget {
  final GuidanceAge guidanceAge;
  final Mode mode;
  late final List<GuidanceTile> guidanceTiles;

  GuidanceTilesPage(
      {super.key, required this.guidanceAge, required this.mode}) {
    guidanceTiles = GuidanceTileService().getGuidancesByAge(guidanceAge);
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: GuidanceAgeValues.names[guidanceAge] ?? '',
      mode: mode,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        itemCount: guidanceTiles.length,
        itemBuilder: (context, index) {
          final guidanceTile = guidanceTiles[index];
          return ListItemCard(
            title: guidanceTile.title,
            description: guidanceTile.description,
            imageUrl: GuidanceAgeValues.imageUrls[guidanceAge]!,
            themeColor: mode.color[500]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => GuidanceDetailsPage(
                          mode: mode,
                          age: guidanceAge,
                          guidanceTile: guidanceTile,
                        )),
              );
            },
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return const SizedBox(height: 16.0);
        },
      ),
    );
  }
}
