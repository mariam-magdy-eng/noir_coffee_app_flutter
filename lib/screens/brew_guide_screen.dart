import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/brew_guide_model.dart';

class BrewGuidesScreen extends StatelessWidget {
  const BrewGuidesScreen({super.key, required this.guides});

  final List<BrewGuide> guides;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 600) {
            int crossAxisCount = constraints.maxWidth > 950 ? 3 : 2;
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 17,
                mainAxisSpacing: 17,
                mainAxisExtent: 355,
              ),
              itemCount: guides.length,
              itemBuilder: (BuildContext context, int index) =>
                  GuideCard(guide: guides[index]),
            );
          }

          return ListView.separated(
            itemBuilder: (BuildContext context, int index) =>
                GuideCard(guide: guides[index]),
            separatorBuilder: (BuildContext context, int index) =>
                const SizedBox(height: 17),
            itemCount: guides.length,
          );
        },
      ),
    );
  }
}

class GuideCard extends StatelessWidget {
  const GuideCard({super.key, required this.guide});
  final BrewGuide guide;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF1C1917),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Color(0xFF2E2925)),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadiusDirectional.only(
              topEnd: Radius.circular(24),
              topStart: Radius.circular(24),
            ),
            child: Image.asset(
              guide.imageAsset,
              width: double.infinity,
              height: 180,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(
            height: 170,
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${index + 1}. ",
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFD4AF37),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      guide.steps[index],
                      style: const TextStyle(color: Color(0xFFA39E93)),
                    ),
                  ),
                ],
              ),
              separatorBuilder: (context, i) => const SizedBox(height: 8),
              itemCount: guide.steps.length,
            ),
          ),
        ],
      ),
    );
  }
}
