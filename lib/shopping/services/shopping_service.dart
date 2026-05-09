import 'package:login_firebase/shopping/models/shopping_model.dart';

/// Responsabilidad: acceso a datos (mock, Firestore, REST, etc.)
/// Sustituye el bloque `_compras` estático de la pantalla.
class ShoppingService {
  Future<List<Shopping>> fetchCompras() async {
    // TODO: reemplazar con Firestore / REST API
    return const [
      Shopping(
        tienda: 'Mercadona',
        category: Category.alimentacion,
        fecha: '12 May 2024 • 14:32',
        importe: 56.23,
      ),
      Shopping(
        tienda: 'Carrefour',
        category: Category.alimentacion,
        fecha: '10 May 2024 • 10:15',
        importe: 78.90,
      ),
      Shopping(
        tienda: 'Repsol',
        category: Category.transporte,
        fecha: '09 May 2024 • 08:45',
        importe: 45.60,
      ),
      Shopping(
        tienda: 'Amazon',
        category: Category.hogar,
        fecha: '08 May 2024 • 16:20',
        importe: 29.99,
      ),
      Shopping(
        tienda: 'Alcampo',
        category: Category.alimentacion,
        fecha: '07 May 2024 • 11:05',
        importe: 32.15,
      ),
    ];
  }
}
