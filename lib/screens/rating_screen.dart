import 'package:flutter/material.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  static const _primary = Color(0xFF185FA5);

  int _overallRating = 0;
  final Map<String, int> _categoryRatings = {
    'Puntualidad': 0,
    'Profesionalismo': 0,
    'Calidad del trabajo': 0,
    'Limpieza': 0,
  };
  final _commentController = TextEditingController();
  final _quickTags = const [
    'Muy puntual',
    'Profesional',
    'Trabajo limpio',
    'Amable',
    'Eficiente',
    'Bien equipado',
    'Precio justo',
    'Lo recomiendo',
  ];
  final Set<String> _selectedTags = {};

  String get _ratingLabel {
    switch (_overallRating) {
      case 1:
        return 'Muy malo';
      case 2:
        return 'Malo';
      case 3:
        return 'Regular';
      case 4:
        return 'Bueno';
      case 5:
        return 'Excelente';
      default:
        return 'Toca para calificar';
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(title: const Text('Calificar Servicio')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header card with overall rating
            _HeaderCard(
              overallRating: _overallRating,
              ratingLabel: _ratingLabel,
              onRatingChanged: (r) => setState(() => _overallRating = r),
            ),
            const SizedBox(height: 14),

            // Detailed ratings
            _DetailedRatings(
              ratings: _categoryRatings,
              onChanged: (category, value) =>
                  setState(() => _categoryRatings[category] = value),
            ),
            const SizedBox(height: 14),

            // Quick tags
            _QuickTagsCard(
              tags: _quickTags,
              selected: _selectedTags,
              onToggle: (tag) => setState(() {
                if (_selectedTags.contains(tag)) {
                  _selectedTags.remove(tag);
                } else {
                  _selectedTags.add(tag);
                }
              }),
            ),
            const SizedBox(height: 14),

            // Comment
            _CommentCard(controller: _commentController),
            const SizedBox(height: 24),

            // Submit button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _overallRating > 0 ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey[300],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: const Text('Enviar calificación',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {},
              child: const Text('Omitir por ahora',
                  style: TextStyle(color: Colors.grey)),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ────────────────────────────────────────────────────────────

class _HeaderCard extends StatelessWidget {
  final int overallRating;
  final String ratingLabel;
  final ValueChanged<int> onRatingChanged;

  const _HeaderCard({
    required this.overallRating,
    required this.ratingLabel,
    required this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        children: [
          // Success icon
          Container(
            width: 68,
            height: 68,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F5E9),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_circle_rounded,
                color: Colors.green, size: 38),
          ),
          const SizedBox(height: 12),
          const Text('¡Servicio completado!',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Color(0xFF1A1A2E))),
          const SizedBox(height: 4),
          const Text('¿Cómo fue tu experiencia con Carlos?',
              style: TextStyle(color: Colors.grey, fontSize: 14)),
          const SizedBox(height: 20),

          // Technician summary
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Carlos Mendoza',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('Plomero certificado',
                      style: TextStyle(
                          color: Color(0xFF185FA5), fontSize: 13)),
                  Text('Reparación de tubería · L. 776.25',
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Star rating
          const Text('Calificación general',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) {
              return GestureDetector(
                onTap: () => onRatingChanged(i + 1),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Icon(
                    i < overallRating ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: Colors.amber,
                    size: 42,
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          Text(
            ratingLabel,
            style: TextStyle(
              color: overallRating == 0 ? Colors.grey : Colors.amber[700],
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailedRatings extends StatelessWidget {
  final Map<String, int> ratings;
  final void Function(String category, int value) onChanged;

  const _DetailedRatings({required this.ratings, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Calificación detallada',
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          ...ratings.entries.map((e) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text(e.key,
                        style: const TextStyle(
                            fontSize: 14, color: Color(0xFF1A1A2E))),
                  ),
                  Expanded(
                    child: Row(
                      children: List.generate(5, (i) {
                        return GestureDetector(
                          onTap: () => onChanged(e.key, i + 1),
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 2),
                            child: Icon(
                              i < e.value
                                  ? Icons.star_rounded
                                  : Icons.star_outline_rounded,
                              color: Colors.amber,
                              size: 26,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _QuickTagsCard extends StatelessWidget {
  final List<String> tags;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  const _QuickTagsCard({
    required this.tags,
    required this.selected,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('¿Qué destacas del servicio?',
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags.map((tag) {
              final isSelected = selected.contains(tag);
              return FilterChip(
                label: Text(tag),
                selected: isSelected,
                onSelected: (_) => onToggle(tag),
                selectedColor:
                    const Color(0xFF185FA5).withAlpha(28),
                checkmarkColor: const Color(0xFF185FA5),
                labelStyle: TextStyle(
                  color: isSelected
                      ? const Color(0xFF185FA5)
                      : Colors.grey[600],
                  fontWeight: isSelected
                      ? FontWeight.bold
                      : FontWeight.normal,
                  fontSize: 13,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _CommentCard extends StatelessWidget {
  final TextEditingController controller;
  const _CommentCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Comentario (opcional)',
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          TextField(
            controller: controller,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Cuéntanos más sobre tu experiencia...',
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFFF5F7FA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                    color: Color(0xFF185FA5), width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: child,
    );
  }
}
