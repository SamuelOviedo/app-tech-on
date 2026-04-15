import 'package:flutter/material.dart';

class TechniciansListScreen extends StatefulWidget {
  const TechniciansListScreen({super.key});

  @override
  State<TechniciansListScreen> createState() =>
      _TechniciansListScreenState();
}

class _TechniciansListScreenState extends State<TechniciansListScreen> {
  static const _primary = Color(0xFF185FA5);
  int _selectedFilter = 0;

  final _filters = const ['Mejor calificación', 'Más cercano', 'Menor precio'];

  final _technicians = const [
    _TechnicianData(
      name: 'Carlos Mendoza',
      specialty: 'Plomería',
      rating: 4.9,
      reviews: 128,
      distanceKm: 1.2,
      pricePerHour: 350,
      available: true,
      initials: 'CM',
      color: _primary,
      experienceYears: 8,
    ),
    _TechnicianData(
      name: 'Roberto Silva',
      specialty: 'Electricidad',
      rating: 4.7,
      reviews: 95,
      distanceKm: 2.5,
      pricePerHour: 400,
      available: true,
      initials: 'RS',
      color: Color(0xFFF5A623),
      experienceYears: 5,
    ),
    _TechnicianData(
      name: 'Miguel Torres',
      specialty: 'Carpintería',
      rating: 4.8,
      reviews: 67,
      distanceKm: 3.1,
      pricePerHour: 300,
      available: false,
      initials: 'MT',
      color: Color(0xFF8B4513),
      experienceYears: 10,
    ),
    _TechnicianData(
      name: 'Juan Flores',
      specialty: 'Aire Acondicionado',
      rating: 4.6,
      reviews: 43,
      distanceKm: 4.0,
      pricePerHour: 500,
      available: true,
      initials: 'JF',
      color: Color(0xFF00BCD4),
      experienceYears: 3,
    ),
    _TechnicianData(
      name: 'Luis Martínez',
      specialty: 'Pintura',
      rating: 4.5,
      reviews: 89,
      distanceKm: 2.8,
      pricePerHour: 280,
      available: true,
      initials: 'LM',
      color: Color(0xFF9C27B0),
      experienceYears: 6,
    ),
  ];

  List<_TechnicianData> get _sorted {
    final list = List<_TechnicianData>.from(_technicians);
    switch (_selectedFilter) {
      case 0:
        list.sort((a, b) => b.rating.compareTo(a.rating));
      case 1:
        list.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
      case 2:
        list.sort((a, b) => a.pricePerHour.compareTo(b.pricePerHour));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final available = _technicians.where((t) => t.available).length;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Técnicos Disponibles'),
        actions: [
          IconButton(
              icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            color: Colors.white,
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_filters.length, (i) {
                  final selected = _selectedFilter == i;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(_filters[i]),
                      selected: selected,
                      onSelected: (_) =>
                          setState(() => _selectedFilter = i),
                      selectedColor: _primary.withAlpha(30),
                      checkmarkColor: _primary,
                      labelStyle: TextStyle(
                        color: selected ? _primary : Colors.grey[600],
                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: 13,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
            child: Row(
              children: [
                Text(
                  '$available técnicos disponibles',
                  style:
                      const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: _sorted.length,
              itemBuilder: (context, i) =>
                  _TechnicianCard(tech: _sorted[i]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Card ───────────────────────────────────────────────────────────────────

class _TechnicianCard extends StatelessWidget {
  final _TechnicianData tech;
  const _TechnicianCard({required this.tech});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(14),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                _Avatar(tech: tech),
                const SizedBox(width: 12),
                Expanded(child: _TechInfo(tech: tech)),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),
            _CardFooter(tech: tech),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final _TechnicianData tech;
  const _Avatar({required this.tech});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: tech.color.withAlpha(30),
          child: Text(
            tech.initials,
            style: TextStyle(
                color: tech.color,
                fontWeight: FontWeight.bold,
                fontSize: 18),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: 13,
            height: 13,
            decoration: BoxDecoration(
              color: tech.available ? Colors.green : Colors.grey,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _TechInfo extends StatelessWidget {
  final _TechnicianData tech;
  const _TechInfo({required this.tech});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(tech.name,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(width: 6),
            if (!tech.available)
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8)),
                child: const Text('Ocupado',
                    style: TextStyle(color: Colors.grey, fontSize: 11)),
              ),
          ],
        ),
        const SizedBox(height: 2),
        Text(tech.specialty,
            style: const TextStyle(
                color: Color(0xFF185FA5),
                fontSize: 13,
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 5),
        Row(
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 14),
            Text(' ${tech.rating.toStringAsFixed(1)}',
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 13)),
            Text(' (${tech.reviews})',
                style:
                    const TextStyle(color: Colors.grey, fontSize: 12)),
            const Text('  ·  ',
                style: TextStyle(color: Colors.grey)),
            const Icon(Icons.access_time,
                size: 13, color: Colors.grey),
            Text(' ${tech.experienceYears} años',
                style:
                    const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ],
    );
  }
}

class _CardFooter extends StatelessWidget {
  final _TechnicianData tech;
  const _CardFooter({required this.tech});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.location_on_outlined,
            size: 15, color: Colors.grey),
        Text(' ${tech.distanceKm.toStringAsFixed(1)} km',
            style: const TextStyle(color: Colors.grey, fontSize: 13)),
        const Spacer(),
        Text('L. ${tech.pricePerHour}/hr',
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF1A1A2E))),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: tech.available ? () {} : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF185FA5),
            foregroundColor: Colors.white,
            disabledBackgroundColor: Colors.grey[300],
            padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
            elevation: 0,
          ),
          child: const Text('Solicitar',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ),
      ],
    );
  }
}

// ── Data model ─────────────────────────────────────────────────────────────

class _TechnicianData {
  final String name;
  final String specialty;
  final double rating;
  final int reviews;
  final double distanceKm;
  final int pricePerHour;
  final bool available;
  final String initials;
  final Color color;
  final int experienceYears;

  const _TechnicianData({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.reviews,
    required this.distanceKm,
    required this.pricePerHour,
    required this.available,
    required this.initials,
    required this.color,
    required this.experienceYears,
  });
}
