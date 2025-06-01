import 'package:famrise/pages/parent/talks/hard_talk_details_page.dart';
import 'package:famrise/shared/core/entities/hard_talk_tile.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/hard_talk_tile_service.dart';
import 'package:famrise/shared/core/widgets/list_item_card.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class HardTalksPage extends StatelessWidget {
  final Mode mode = Mode.parent;
  late final List<HardTalkTile> hardTalks;

  HardTalksPage({super.key}) {
    hardTalks = HardTalkTileService().getHardTalks();
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: "Hard Talks",
      mode: mode,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        itemCount: hardTalks.length,
        itemBuilder: (context, index) {
          final hardTalk = hardTalks[index];
          return ListItemCard(
            title: hardTalk.title,
            description: hardTalk.description,
            //TODO: Consider not using an image if real content is on average long enough not to look weird
            imageUrl: hardTalk.imageUrl,
            themeColor: mode.color[500]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        HardTalkDetailsPage(mode: mode, hardTalk: hardTalk)),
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
