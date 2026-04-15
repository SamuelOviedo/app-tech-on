import 'package:flutter/material.dart';

class ActiveServiceScreen extends StatefulWidget {
  const ActiveServiceScreen({super.key});

  @override
  State<ActiveServiceScreen> createState() => _ActiveServiceScreenState();
}

class _ActiveServiceScreenState extends State<ActiveServiceScreen> {
  static const _primary = Color(0xFF185FA5);

  bool _isPaused = false;

  // Simulated elapsed time (45 minutes)
  final int _elapsedMinutes = 45;

  String get _formattedTime {
    final h = _elapsedMinutes ~/ 60;
    final m = _elapsedMinutes % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:00';
  }

  final _tasks = const [
    _Task('Inspección de tuberías', true),
    _Task('Diagnóstico del problema', true),
    _Task('Reparación de la fuga', false),
    _Task('Prueba de presión', false),
    _Task('Limpieza del área', false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Servicio en Progreso'),
        actions: [
          IconButton(
              icon: const Icon(Icons.help_outline), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Timer card
            _TimerCard(
                isPaused: _isPaused, formattedTime: _formattedTime),
            const SizedBox(height: 14),

            // Technician card
            _TechnicianCard(),
            const SizedBox(height: 14),

            // Service details
            _ServiceDetailsCard(),
            const SizedBox(height: 14),

            // Task checklist
            _TasksCard(tasks: _tasks),
            const SizedBox(height: 24),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => setState(() => _isPaused = !_isPaused),
                    icon: Icon(_isPaused
                        ? Icons.play_arrow_rounded
                        : Icons.pause_rounded),
                    label: Text(_isPaused ? 'Reanudar' : 'Pausar'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _primary,
                      side: const BorderSide(color: _primary),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: const Text('Finalizar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ────────────────────────────────────────────────────────────

class _TimerCard extends StatelessWidget {
  final bool isPaused;
  final String formattedTime;
  const _TimerCard({required this.isPaused, required this.formattedTime});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF185FA5), Color(0xFF0D3D6B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: isPaused ? Colors.orange : Colors.greenAccent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                isPaused ? 'Servicio pausado' : 'Servicio en progreso',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            formattedTime,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 46,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 4),
          const Text('Tiempo transcurrido',
              style: TextStyle(color: Colors.white54, fontSize: 13)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatChip(label: 'Costo actual', value: 'L. 262.50'),
              const SizedBox(width: 16),
              _StatChip(label: 'Tarifa', value: 'L. 350/hr'),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(26),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white60, fontSize: 11)),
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

class _TechnicianCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Row(
        children: [
          const CircleAvatar(
            radius: 28,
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
                        fontWeight: FontWeight.bold, fontSize: 16)),
                Text('Plomero certificado',
                    style: TextStyle(
                        color: Color(0xFF185FA5), fontSize: 13)),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 14),
                    Text(' 4.9  ·  128 reseñas',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon:
                const Icon(Icons.phone, color: Color(0xFF185FA5), size: 22),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _ServiceDetailsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Detalles del servicio',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          _DetailRow(Icons.build_outlined, 'Tipo', 'Reparación de tubería'),
          const Divider(height: 20),
          _DetailRow(Icons.location_on_outlined, 'Dirección',
              'Col. Las Palmas, Blvd. Morazán'),
          const Divider(height: 20),
          _DetailRow(Icons.schedule, 'Inicio', '10:30 AM'),
          const Divider(height: 20),
          _DetailRow(Icons.payments_outlined, 'Tarifa', 'L. 350/hora'),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF185FA5)),
        const SizedBox(width: 8),
        Text('$label: ',
            style: const TextStyle(color: Colors.grey, fontSize: 13)),
        Expanded(
          child: Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w500, fontSize: 13),
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}

class _TasksCard extends StatelessWidget {
  final List<_Task> tasks;
  const _TasksCard({required this.tasks});

  @override
  Widget build(BuildContext context) {
    final done = tasks.where((t) => t.completed).length;
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tareas del servicio',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              Text('$done/${tasks.length}',
                  style: const TextStyle(
                      color: Color(0xFF185FA5),
                      fontWeight: FontWeight.bold,
                      fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: done / tasks.length,
            backgroundColor: Colors.grey[200],
            color: const Color(0xFF185FA5),
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 14),
          ...tasks.map((t) => _TaskRow(task: t)),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  final _Task task;
  const _TaskRow({required this.task});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(
            task.completed
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked,
            color: task.completed ? Colors.green : Colors.grey[400],
            size: 21,
          ),
          const SizedBox(width: 10),
          Text(
            task.label,
            style: TextStyle(
              fontSize: 14,
              decoration:
                  task.completed ? TextDecoration.lineThrough : null,
              color: task.completed
                  ? Colors.grey
                  : const Color(0xFF1A1A2E),
            ),
          ),
        ],
      ),
    );
  }
}

// Shared card container
class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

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
      child: child,
    );
  }
}

class _Task {
  final String label;
  final bool completed;
  const _Task(this.label, this.completed);
}
