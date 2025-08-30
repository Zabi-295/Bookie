import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/hotel_card.dart';
import 'hotel_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  static const route = '/favorites';
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final favs = app.favorites;
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: favs.isEmpty
            ? const Center(child: Text('No favorites yet'))
            : ListView.separated(
                itemCount: favs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (_, i) => HotelCard(
                  hotel: favs[i],
                  isFavorite: true,
                  onFav: () => app.toggleFavorite(favs[i].id),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HotelDetailScreen(hotel: favs[i]),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
