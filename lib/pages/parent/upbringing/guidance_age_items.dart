import 'package:famrise/pages/parent/upbringing/guidance_age_item_details.dart';
import 'package:famrise/shared/core/entities/guidance.dart';
import 'package:famrise/shared/core/enums/guidance_age.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:famrise/shared/core/services/guidance_service.dart';
import 'package:famrise/shared/core/widgets/list_item_card.dart';
import 'package:famrise/shared/core/widgets/secondary_layout.dart';
import 'package:flutter/material.dart';

class GuidanceAgeItem extends StatelessWidget {
  final GuidanceAge guidanceAge;
  final Mode mode;
  late final List<Guidance> guidances;

  GuidanceAgeItem({super.key, required this.guidanceAge, required this.mode}) {
    guidances = GuidanceService().getGuidancesByAge(guidanceAge);
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryLayout(
      title: GuidanceAgeValues.names[guidanceAge] ?? '',
      mode: mode,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        itemCount: guidances.length,
        itemBuilder: (context, index) {
          final guidance = guidances[index];
          return ListItemCard(
            title: guidance.title,
            description: guidance.description,
            imageUrl: GuidanceAgeValues.imageUrls[guidanceAge]!,
            themeColor: mode.color[500]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => GuidanceAgeItemDetails()),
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
