import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/hotel.dart';
import '../providers/app_state.dart';
import 'booking_screen.dart';
import '../widgets/rating_stars.dart';

class HotelDetailScreen extends StatelessWidget {
  final Hotel hotel;
  const HotelDetailScreen({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final isFav = app.isFavorite(hotel.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(hotel.name),
        actions: [
          IconButton(
            onPressed: () => app.toggleFavorite(hotel.id),
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: FilledButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => BookingScreen(hotel: hotel)),
          ),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 16.0),
            child: Text('Book Now'),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          CarouselSlider(
            items: hotel.images
                .map(
                  (url) => ClipRRect(
                    borderRadius: BorderRadius.circular(0),
                    child: Image.network(
                      url,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                )
                .toList(),
            options: CarouselOptions(
              height: 220,
              viewportFraction: 1,
              autoPlay: true,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        hotel.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Chip(label: Text(hotel.category)),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 18),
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
                const SizedBox(height: 20),
                Text(
                  hotel.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),

                // ✅ FIXED PRICE + FREE CANCELLATION SECTION (No Overflow)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Price Section
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                'PKR ${(hotel.pricePerNight * 280).toStringAsFixed(0)}',
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 18,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text('/ night'),
                          ],
                        ),
                      ),

                      // Free cancellation Section
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: const [
                            Icon(Icons.shield_moon_outlined),
                            SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                'Free cancellation',
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
