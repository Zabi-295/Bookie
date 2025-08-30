import '../models/hotel.dart';

final List<Hotel> demoHotels = [
  Hotel(
    id: 1,
    name: 'Skyline Grand',
    city: 'Lahore',
    pricePerNight: 139.0,
    rating: 4.6,
    category: 'Luxury',
    images: [
      'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=2000&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1551776235-dde6d4829808?q=80&w=2000&auto=format&fit=crop',
    ],
    description:
        'Modern luxury with rooftop pool, city views, and award‑winning dining. Located near central business district.',
  ),
  Hotel(
    id: 2,
    name: 'Palm Residency',
    city: 'Karachi',
    pricePerNight: 79.0,
    rating: 4.2,
    category: 'Family',
    images: [
      'https://images.unsplash.com/photo-1507679799987-c73779587ccf?q=80&w=2000&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1501117716987-c8e1ecb2101f?q=80&w=2000&auto=format&fit=crop',
    ],
    description:
        'Cozy family-friendly hotel close to the beach, with spacious rooms and complimentary breakfast.',
  ),
  Hotel(
    id: 3,
    name: 'Silk Route Inn',
    city: 'Islamabad',
    pricePerNight: 59.0,
    rating: 4.0,
    category: 'Budget',
    images: [
      'https://images.unsplash.com/photo-1568495248636-6432b97bd949?q=80&w=2000&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1560066984-138dadb4c035?q=80&w=2000&auto=format&fit=crop',
    ],
    description:
        'Clean, quiet, and affordable – perfect for quick business trips and weekend stays.',
  ),
  Hotel(
    id: 4,
    name: 'Heritage Boutique',
    city: 'Lahore',
    pricePerNight: 99.0,
    rating: 4.4,
    category: 'Luxury',
    images: [
      'https://images.unsplash.com/photo-1551776235-0f29d0a1c1d7?q=80&w=2000&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1551887273-94770f5f8c01?q=80&w=2000&auto=format&fit=crop',
    ],
    description:
        'Boutique charm with curated interiors and artisan breakfast in the historic quarter.',
  ),
  Hotel(
    id: 5,
    name: 'Mountain View Lodge',
    city: 'Murree',
    pricePerNight: 89.0,
    rating: 4.5,
    category: 'Family',
    images: [
      'https://images.unsplash.com/photo-1528909514045-2fa4ac7a08ba?q=80&w=2000&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?q=80&w=2000&auto=format&fit=crop',
    ],
    description:
        'Serene hill-station escape featuring panoramic valley views and cozy fireplaces.',
  ),
];
