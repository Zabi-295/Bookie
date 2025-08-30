import 'package:flutter/material.dart';
import '../models/hotel.dart';
import 'rating_stars.dart';

class HotelCard extends StatelessWidget {
  final Hotel hotel;
  final VoidCallback? onTap;
  final VoidCallback? onFav;
  final bool isFavorite;
  const HotelCard({
    super.key,
    required this.hotel,
    this.onTap,
    this.onFav,
    required this.isFavorite,
  });
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(hotel.images.first, fit: BoxFit.cover),
                    Positioned(
                      right: 12,
                      top: 12,
                      child: IconButton.filledTonal(
                        onPressed: onFav,
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: cs.primary),
                      const SizedBox(width: 4),
                      Text(hotel.city),
                      const SizedBox(width: 12),
                      const Icon(Icons.circle, size: 4),
                      const SizedBox(width: 12),
                      RatingStars(rating: hotel.rating),
                      const SizedBox(width: 6),
                      Text(hotel.rating.toStringAsFixed(1)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'PKR ${(hotel.pricePerNight * 280).toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '/ night',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const Spacer(),
                      Chip(label: Text(hotel.category)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
