import 'package:flutter/material.dart';

class ServiceRequestScreen extends StatefulWidget {
  const ServiceRequestScreen({super.key});

  @override
  State<ServiceRequestScreen> createState() => _ServiceRequestScreenState();
}

class _ServiceRequestScreenState extends State<ServiceRequestScreen> {
  static const _primary = Color(0xFF185FA5);

  final List<_ServiceCategory> _categories = const [
    _ServiceCategory(Icons.plumbing, 'Plomería', Color(0xFF185FA5)),
    _ServiceCategory(Icons.electrical_services, 'Electricidad', Color(0xFFF5A623)),
    _ServiceCategory(Icons.carpenter, 'Carpintería', Color(0xFF8B4513)),
    _ServiceCategory(Icons.ac_unit, 'Aire Acond.', Color(0xFF00BCD4)),
    _ServiceCategory(Icons.format_paint, 'Pintura', Color(0xFF9C27B0)),
    _ServiceCategory(Icons.cleaning_services, 'Limpieza', Color(0xFF4CAF50)),
    _ServiceCategory(Icons.security, 'Seguridad', Color(0xFF607D8B)),
    _ServiceCategory(Icons.wifi, 'Internet/TV', Color(0xFFFF5722)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 130,
            floating: true,
            pinned: true,
            backgroundColor: _primary,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.location_on, color: Colors.white70, size: 15),
                              SizedBox(width: 4),
                              Text(
                                'Tegucigalpa, Honduras',
                                style: TextStyle(color: Colors.white70, fontSize: 13),
                              ),
                              Icon(Icons.keyboard_arrow_down,
                                  color: Colors.white70, size: 16),
                            ],
                          ),
                          _NotificationBadge(),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        '¿Qué servicio\nnecesitas hoy?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search bar
                  _SearchBar(),
                  const SizedBox(height: 20),

                  // Promo banner
                  _PromoBanner(),
                  const SizedBox(height: 24),

                  // Categories
                  const Text(
                    'Categorías',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A2E)),
                  ),
                  const SizedBox(height: 14),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.82,
                    ),
                    itemCount: _categories.length,
                    itemBuilder: (context, i) =>
                        _CategoryTile(_categories[i]),
                  ),
                  const SizedBox(height: 24),

                  // Recent services
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Servicios recientes',
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A2E)),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Ver todos',
                            style: TextStyle(color: _primary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  _RecentCard(
                    icon: Icons.plumbing,
                    category: 'Plomería',
                    description: 'Reparación de tubería',
                    timeAgo: 'Hace 3 días',
                  ),
                  const SizedBox(height: 8),
                  _RecentCard(
                    icon: Icons.electrical_services,
                    category: 'Electricidad',
                    description: 'Instalación de tomacorriente',
                    timeAgo: 'Hace 1 semana',
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nueva solicitud'),
      ),
    );
  }
}

// ── Sub-widgets ────────────────────────────────────────────────────────────

class _NotificationBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon:
              const Icon(Icons.notifications_outlined, color: Colors.white),
          onPressed: () {},
        ),
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            width: 9,
            height: 9,
            decoration: const BoxDecoration(
              color: Color(0xFFF5A623),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(18),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Buscar servicio...',
          hintStyle: TextStyle(color: Colors.grey),
          prefixIcon: Icon(Icons.search, color: Color(0xFF185FA5)),
          border: InputBorder.none,
          contentPadding:
              EdgeInsets.symmetric(vertical: 15, horizontal: 16),
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF185FA5), Color(0xFF0D3D6B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '20% de descuento',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'En tu primer servicio de plomería',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF185FA5),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  child: const Text('Ver oferta',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const Icon(Icons.plumbing, color: Colors.white24, size: 72),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final _ServiceCategory cat;
  const _CategoryTile(this.cat);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: cat.color.withAlpha(28),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(cat.icon, color: cat.color, size: 28),
          ),
          const SizedBox(height: 6),
          Text(
            cat.label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Color(0xFF333333)),
          ),
        ],
      ),
    );
  }
}

class _RecentCard extends StatelessWidget {
  final IconData icon;
  final String category;
  final String description;
  final String timeAgo;

  const _RecentCard({
    required this.icon,
    required this.category,
    required this.description,
    required this.timeAgo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFF185FA5).withAlpha(22),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF185FA5), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                Text(description,
                    style:
                        const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(timeAgo,
              style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}

class _ServiceCategory {
  final IconData icon;
  final String label;
  final Color color;
  const _ServiceCategory(this.icon, this.label, this.color);
}
