import 'package:flutter/material.dart';
import 'package:flutter_team2_project/models/coffee_product_model.dart';

class RoastBeansScreen extends StatelessWidget {
  const RoastBeansScreen({super.key, required this.products});

  final List<CoffeeProduct> products;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          mainAxisExtent: 330,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) => ProductCard(item: products[index]),
        itemCount: products.length,
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.item});
  final CoffeeProduct item;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF1C1917),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Color(0xFF2E2925)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(16),
              child: SizedBox(
                height: 135,
                width: double.infinity,
                child: Image.asset(item.imageAsset, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.weight,
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  item.roastLevel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFA39E93),
                  ),
                ),
              ],
            ),
            SizedBox(height: 6),

            Text(
              item.name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 6),

            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: item.tastingNotes
                  .map((note) => DetailsChip(title: note))
                  .toList(),
            ),

            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${item.price.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Color(0xFFC67C4E),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(Icons.add, color: Colors.black),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DetailsChip extends StatelessWidget {
  const DetailsChip({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF26221F),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: const Color(0xFF2E2925)),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFFA39E93),
        ),
      ),
    );
  }
}
