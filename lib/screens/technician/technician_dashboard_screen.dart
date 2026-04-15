import 'package:flutter/material.dart';

class TechnicianDashboardScreen extends StatefulWidget {
  const TechnicianDashboardScreen({super.key});

  @override
  State<TechnicianDashboardScreen> createState() =>
      _TechnicianDashboardScreenState();
}

class _TechnicianDashboardScreenState
    extends State<TechnicianDashboardScreen> {
  static const _primary = Color(0xFF185FA5);

  final _requests = const [
    _RequestData(
      clientName: 'Ana López',
      service: 'Plomería',
      description: 'Fuga de agua en la cocina',
      distanceKm: 1.4,
      offeredPrice: 350,
      icon: Icons.plumbing,
      initials: 'AL',
      avatarColor: Color(0xFF00BCD4),
    ),
    _RequestData(
      clientName: 'Pedro Ramírez',
      service: 'Plomería',
      description: 'Reparación de tubería en baño',
      distanceKm: 3.2,
      offeredPrice: 420,
      icon: Icons.plumbing,
      initials: 'PR',
      avatarColor: Color(0xFF9C27B0),
    ),
    _RequestData(
      clientName: 'Marta Salgado',
      service: 'Plomería',
      description: 'Instalación de lavamanos',
      distanceKm: 5.0,
      offeredPrice: 500,
      icon: Icons.plumbing,
      initials: 'MS',
      avatarColor: Color(0xFFF5A623),
    ),
  ];

  final Set<int> _declined = {};

  @override
  Widget build(BuildContext context) {
    final pending = _requests.length - _declined.length;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Panel del Técnico'),
        actions: [
          IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Earnings summary ─────────────────────────────────────────
            _EarningsSummaryCard(),
            const SizedBox(height: 20),

            // ── Incoming requests ────────────────────────────────────────
            Row(
              children: [
                const Text(
                  'Solicitudes entrantes',
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E)),
                ),
                const SizedBox(width: 8),
                if (pending > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 9, vertical: 2),
                    decoration: BoxDecoration(
                      color: _primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$pending',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            if (pending == 0)
              _EmptyState()
            else
              ...List.generate(_requests.length, (i) {
                if (_declined.contains(i)) return const SizedBox.shrink();
                return _RequestCard(
                  request: _requests[i],
                  onAccept: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Solicitud de ${_requests[i].clientName} aceptada'),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  onDecline: () =>
                      setState(() => _declined.add(i)),
                );
              }),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ── Earnings summary card ───────────────────────────────────────────────────

class _EarningsSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF185FA5), Color(0xFF0D3D6B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ganancias de hoy',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 6),
          const Text(
            'L. 1,050.00',
            style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
                letterSpacing: 1),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _SummaryChip(label: 'Trabajos completados', value: '3'),
              const SizedBox(width: 12),
              _SummaryChip(label: 'Promedio por trabajo', value: 'L. 350'),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(26),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
                  const TextStyle(color: Colors.white60, fontSize: 11)),
          const SizedBox(height: 2),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14)),
        ],
      ),
    );
  }
}

// ── Request card ────────────────────────────────────────────────────────────

class _RequestCard extends StatelessWidget {
  final _RequestData request;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  const _RequestCard({
    required this.request,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor:
                    request.avatarColor.withAlpha(30),
                child: Text(
                  request.initials,
                  style: TextStyle(
                      color: request.avatarColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(request.clientName,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15)),
                    const SizedBox(height: 2),
                    Text(request.service,
                        style: const TextStyle(
                            color: Color(0xFF185FA5),
                            fontSize: 13,
                            fontWeight: FontWeight.w500)),
                    const SizedBox(height: 2),
                    Text(request.description,
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 14, color: Colors.grey),
              Text(
                ' ${request.distanceKm.toStringAsFixed(1)} km',
                style:
                    const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const Spacer(),
              Text(
                'L. ${request.offeredPrice}',
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0xFF1A1A2E)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onDecline,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red[400],
                    side: BorderSide(color: Colors.red[300]!),
                    padding:
                        const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Rechazar',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: onAccept,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF185FA5),
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  child: const Text('Aceptar',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(8),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: const Column(
        children: [
          Icon(Icons.inbox_outlined, size: 52, color: Colors.grey),
          SizedBox(height: 12),
          Text('Sin solicitudes pendientes',
              style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                  fontWeight: FontWeight.w500)),
          SizedBox(height: 4),
          Text('Las nuevas solicitudes aparecerán aquí',
              style: TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }
}

// ── Data model ──────────────────────────────────────────────────────────────

class _RequestData {
  final String clientName;
  final String service;
  final String description;
  final double distanceKm;
  final int offeredPrice;
  final IconData icon;
  final String initials;
  final Color avatarColor;

  const _RequestData({
    required this.clientName,
    required this.service,
    required this.description,
    required this.distanceKm,
    required this.offeredPrice,
    required this.icon,
    required this.initials,
    required this.avatarColor,
  });
}
