// ─── Data Models ────────────────────────────────────────────────────────────

enum Category { todas, alimentacion, transporte, hogar }

class Shopping {
  final String tienda;
  final Category category;
  final String fecha;
  final double importe;
  final String? logoAsset; // null → usa initial avatar

  const Shopping({
    required this.tienda,
    required this.category,
    required this.fecha,
    required this.importe,
    this.logoAsset,
  });
}
