import 'package:flutter/material.dart';

class TechnicianProfileScreen extends StatefulWidget {
  const TechnicianProfileScreen({super.key});

  @override
  State<TechnicianProfileScreen> createState() =>
      _TechnicianProfileScreenState();
}

class _TechnicianProfileScreenState
    extends State<TechnicianProfileScreen> {
  static const _primary = Color(0xFF185FA5);

  bool _isAvailable = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        actions: [
          IconButton(
              icon: const Icon(Icons.edit_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────────────────
            _ProfileHeader(isAvailable: _isAvailable),
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  // ── Availability toggle ─────────────────────────────
                  _AvailabilityCard(
                    isAvailable: _isAvailable,
                    onChanged: (val) =>
                        setState(() => _isAvailable = val),
                  ),
                  const SizedBox(height: 14),

                  // ── Stats row ───────────────────────────────────────
                  _StatsRow(),
                  const SizedBox(height: 14),

                  // ── Rating card ─────────────────────────────────────
                  _RatingCard(),
                  const SizedBox(height: 14),

                  // ── Specialty & certifications ──────────────────────
                  _SpecialtiesCard(),
                  const SizedBox(height: 14),

                  // ── Recent reviews ──────────────────────────────────
                  _ReviewsCard(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Profile header ──────────────────────────────────────────────────────────

class _ProfileHeader extends StatelessWidget {
  final bool isAvailable;
  const _ProfileHeader({required this.isAvailable});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF185FA5), Color(0xFF0D3D6B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              const CircleAvatar(
                radius: 44,
                backgroundColor: Color(0xFFE3EDFA),
                child: Text(
                  'CM',
                  style: TextStyle(
                      color: Color(0xFF185FA5),
                      fontWeight: FontWeight.bold,
                      fontSize: 28),
                ),
              ),
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: isAvailable
                        ? Colors.greenAccent
                        : Colors.grey,
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Carlos Mendoza',
            style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tegucigalpa, Honduras',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

// ── Availability toggle card ─────────────────────────────────────────────────

class _AvailabilityCard extends StatelessWidget {
  final bool isAvailable;
  final ValueChanged<bool> onChanged;

  const _AvailabilityCard(
      {required this.isAvailable, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(12),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isAvailable
                  ? Colors.green.withAlpha(26)
                  : Colors.grey.withAlpha(26),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isAvailable
                  ? Icons.check_circle_outline_rounded
                  : Icons.do_not_disturb_on_outlined,
              color: isAvailable ? Colors.green : Colors.grey,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isAvailable ? 'Disponible' : 'No disponible',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: isAvailable ? Colors.green : Colors.grey,
                  ),
                ),
                Text(
                  isAvailable
                      ? 'Estás recibiendo solicitudes'
                      : 'No recibirás nuevas solicitudes',
                  style: const TextStyle(
                      color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Switch(
            value: isAvailable,
            onChanged: onChanged,
            activeColor: Colors.green,
          ),
        ],
      ),
    );
  }
}

// ── Stats row ───────────────────────────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
            child: _StatCard(
                value: '4.9', label: 'Calificación', icon: Icons.star)),
        const SizedBox(width: 10),
        Expanded(
            child: _StatCard(
                value: '248',
                label: 'Trabajos',
                icon: Icons.build_outlined)),
        const SizedBox(width: 10),
        Expanded(
            child: _StatCard(
                value: '8',
                label: 'Años exp.',
                icon: Icons.workspace_premium_outlined)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  const _StatCard(
      {required this.value, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 6,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF185FA5), size: 22),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFF1A1A2E))),
          Text(label,
              style:
                  const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}

// ── Rating card ─────────────────────────────────────────────────────────────

class _RatingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(12),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Calificación general',
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('4.9',
                  style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E))),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  children: [
                    _RatingBar(stars: 5, fraction: 0.78),
                    _RatingBar(stars: 4, fraction: 0.15),
                    _RatingBar(stars: 3, fraction: 0.05),
                    _RatingBar(stars: 2, fraction: 0.01),
                    _RatingBar(stars: 1, fraction: 0.01),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) {
              return Icon(
                Icons.star_rounded,
                color: i < 4
                    ? Colors.amber
                    : Colors.amber.withAlpha(120),
                size: 28,
              );
            }),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text('Basado en 128 reseñas',
                style: TextStyle(color: Colors.grey, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _RatingBar extends StatelessWidget {
  final int stars;
  final double fraction;
  const _RatingBar({required this.stars, required this.fraction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text('$stars',
              style:
                  const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(width: 4),
          const Icon(Icons.star, size: 11, color: Colors.amber),
          const SizedBox(width: 4),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: fraction,
                backgroundColor: Colors.grey[200],
                color: Colors.amber,
                minHeight: 7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Specialties card ────────────────────────────────────────────────────────

class _SpecialtiesCard extends StatelessWidget {
  const _SpecialtiesCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(12),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Especialidad y certificaciones',
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _Badge(
                  label: 'Plomería',
                  icon: Icons.plumbing,
                  color: Color(0xFF185FA5)),
              _Badge(
                  label: 'Técnico Certificado',
                  icon: Icons.workspace_premium,
                  color: Color(0xFFF5A623)),
              _Badge(
                  label: '8 años de experiencia',
                  icon: Icons.access_time,
                  color: Color(0xFF4CAF50)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  const _Badge(
      {required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color.withAlpha(22),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(60)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(label,
              style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ── Reviews card ────────────────────────────────────────────────────────────

class _ReviewsCard extends StatelessWidget {
  const _ReviewsCard();

  static const _reviews = [
    _ReviewData(
        name: 'Ana López',
        rating: 5,
        comment: 'Excelente trabajo, muy puntual y profesional.',
        date: 'Hace 2 días',
        initials: 'AL'),
    _ReviewData(
        name: 'Pedro Ramírez',
        rating: 5,
        comment: 'Resolvió el problema rápido. Muy recomendado.',
        date: 'Hace 1 semana',
        initials: 'PR'),
    _ReviewData(
        name: 'Sandra Mejía',
        rating: 4,
        comment: 'Buen servicio, quedé satisfecha con el resultado.',
        date: 'Hace 2 semanas',
        initials: 'SM'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(12),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Reseñas recientes',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              TextButton(
                onPressed: () {},
                child: const Text('Ver todas',
                    style: TextStyle(
                        color: Color(0xFF185FA5), fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ..._reviews.map((r) => _ReviewTile(review: r)),
        ],
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  final _ReviewData review;
  const _ReviewTile({required this.review});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor:
                    const Color(0xFF185FA5).withAlpha(22),
                child: Text(review.initials,
                    style: const TextStyle(
                        color: Color(0xFF185FA5),
                        fontWeight: FontWeight.bold,
                        fontSize: 12)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13)),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (i) => Icon(
                            i < review.rating
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            size: 13,
                            color: i < review.rating
                                ? Colors.amber
                                : Colors.grey[300],
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(review.date,
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 46),
            child: Text(review.comment,
                style: const TextStyle(
                    color: Colors.grey, fontSize: 13)),
          ),
          const Divider(height: 20),
        ],
      ),
    );
  }
}

// ── Data models ──────────────────────────────────────────────────────────────

class _ReviewData {
  final String name;
  final int rating;
  final String comment;
  final String date;
  final String initials;

  const _ReviewData({
    required this.name,
    required this.rating,
    required this.comment,
    required this.date,
    required this.initials,
  });
}
