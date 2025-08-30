import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/city_search.dart';
import '../widgets/hotel_card.dart';
import '../data/hotels.dart';
import 'hotel_detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final hotels = app.hotels;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Voyago Hotels'),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, FavoritesScreen.route),
            icon: const Icon(Icons.favorite),
            tooltip: 'Favorites',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          CitySearch(
            controller: _searchCtrl,
            onChanged: (v) => app.setSearchCity(v),
            onClear: () {
              _searchCtrl.clear();
              app.setSearchCity('');
              setState(() {});
            },
          ),
          const SizedBox(height: 16),
          _FiltersBar(),
          const SizedBox(height: 16),
          _HeroCarousel(),
          const SizedBox(height: 16),
          Text('Popular now', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ...hotels.map(
            (h) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: HotelCard(
                hotel: h,
                isFavorite: app.isFavorite(h.id),
                onFav: () => app.toggleFavorite(h.id),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HotelDetailScreen(hotel: h),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCarousel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: CarouselSlider(
        items: demoHotels.take(3).map((h) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.network(h.images.first, fit: BoxFit.cover),
              Container(color: Colors.black.withOpacity(0.25)),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        h.city,
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        h.name,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }).toList(),
        options: CarouselOptions(
          height: 180,
          autoPlay: true,
          viewportFraction: 1,
        ),
      ),
    );
  }
}

class _FiltersBar extends StatefulWidget {
  @override
  State<_FiltersBar> createState() => _FiltersBarState();
}

class _FiltersBarState extends State<_FiltersBar> {
  double _price = 200.0; // USD
  double _rating = 3.5;

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.tune),
                const SizedBox(width: 8),
                Text('Filters', style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _price = 200;
                      _rating = 3.5;
                    });
                    app.setFilters(maxPrice: 9999, minRating: 0);
                  },
                  child: const Text('Reset'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Max price / night (USD): ${_price.toStringAsFixed(0)}'),
            Slider(
              value: _price,
              min: 30,
              max: 300,
              divisions: 27,
              label: _price.toStringAsFixed(0),
              onChanged: (v) {
                setState(() => _price = v);
                app.setFilters(maxPrice: v);
              },
            ),
            const SizedBox(height: 4),
            Text('Minimum rating: ${_rating.toStringAsFixed(1)}'),
            Slider(
              value: _rating,
              min: 0,
              max: 5,
              divisions: 10,
              label: _rating.toStringAsFixed(1),
              onChanged: (v) {
                setState(() => _rating = v);
                app.setFilters(minRating: v);
              },
            ),
          ],
        ),
      ),
    );
  }
}
