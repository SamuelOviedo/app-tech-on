import 'package:flutter/material.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Seguimiento en vivo'),
        actions: [
          IconButton(
              icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Stack(
        children: [
          // ── Map placeholder ──────────────────────────────────────────
          _MapPlaceholder(),

          // ── Status pill ──────────────────────────────────────────────
          const Positioned(
            top: 110,
            left: 0,
            right: 0,
            child: Center(child: _StatusPill()),
          ),

          // ── Bottom sheet ─────────────────────────────────────────────
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _BottomCard(),
          ),
        ],
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFDDE6EE),
      child: CustomPaint(
        size: Size.infinite,
        painter: _RouteLinePainter(),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.map_outlined, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 8),
              Text('Mapa en tiempo real',
                  style: TextStyle(color: Colors.grey[500], fontSize: 15)),
              Text('(Integrar Google Maps SDK)',
                  style: TextStyle(color: Colors.grey[400], fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

class _RouteLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF185FA5).withAlpha(80)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.35, size.height * 0.55)
      ..cubicTo(
        size.width * 0.4, size.height * 0.45,
        size.width * 0.5, size.height * 0.42,
        size.width * 0.6, size.height * 0.38,
      );
    canvas.drawPath(path, paint);

    // Technician dot
    canvas.drawCircle(
      Offset(size.width * 0.6, size.height * 0.38),
      10,
      Paint()..color = const Color(0xFF185FA5),
    );
    // Destination dot
    canvas.drawCircle(
      Offset(size.width * 0.35, size.height * 0.55),
      10,
      Paint()..color = Colors.green,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StatusPill extends StatelessWidget {
  const _StatusPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(22),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.circle, color: Color(0xFF185FA5), size: 9),
          SizedBox(width: 6),
          Text('Carlos en camino',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          SizedBox(width: 8),
          Icon(Icons.arrow_forward, size: 13, color: Colors.grey),
          SizedBox(width: 6),
          Text('Tu ubicación',
              style: TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }
}

class _BottomCard extends StatelessWidget {
  const _BottomCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(26),
          topRight: Radius.circular(26),
        ),
        boxShadow: [
          BoxShadow(
              color: Colors.black12,
              blurRadius: 14,
              offset: Offset(0, -4)),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 18),

          // Status badge
          Align(
            alignment: Alignment.centerLeft,
            child: _StatusBadge(),
          ),
          const SizedBox(height: 16),

          // Technician row
          _TechnicianRow(),
          const SizedBox(height: 18),

          // Info tiles
          _InfoTiles(),
          const SizedBox(height: 18),

          // Cancel button
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.cancel_outlined,
                color: Colors.redAccent, size: 18),
            label: const Text('Cancelar servicio',
                style: TextStyle(color: Colors.redAccent)),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              side: const BorderSide(color: Colors.redAccent),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.withAlpha(24),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
                color: Colors.green, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          const Text('En camino',
              style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 13)),
        ],
      ),
    );
  }
}

class _TechnicianRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: Color(0xFFE3EDFA),
          child: Text('CM',
              style: TextStyle(
                  color: Color(0xFF185FA5),
                  fontWeight: FontWeight.bold,
                  fontSize: 18)),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Carlos Mendoza',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 17)),
              Text('Plomero certificado',
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 14),
                  Text(' 4.9  ·  Llega en 8 min',
                      style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF185FA5),
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ],
          ),
        ),
        _ActionButton(
            icon: Icons.phone, color: Colors.green, onTap: () {}),
        const SizedBox(width: 8),
        _ActionButton(
            icon: Icons.message,
            color: const Color(0xFF185FA5),
            onTap: () {}),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _ActionButton(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: color.withAlpha(24),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}

class _InfoTiles extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _InfoItem(icon: Icons.access_time, value: '8 min', label: 'Llegada'),
          _Divider(),
          _InfoItem(icon: Icons.route, value: '1.2 km', label: 'Distancia'),
          _Divider(),
          _InfoItem(
              icon: Icons.handyman, value: 'Plomería', label: 'Servicio'),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _InfoItem(
      {required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF185FA5), size: 20),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 13)),
          Text(label,
              style:
                  const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: Colors.grey[300]);
  }
}
