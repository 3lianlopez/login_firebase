import 'package:flutter/material.dart';
import 'package:login_firebase/shopping/models/shopping_model.dart';
import 'package:login_firebase/shopping/services/shopping_service.dart';

/// Responsabilidad: lógica de negocio y estado de la pantalla.
/// Sustituye toda la lógica de _ShoppingScreenState.
class ShoppingController extends ChangeNotifier {
  ShoppingController(this._service);

  final ShoppingService _service;

  List<Shopping> _compras = [];
  Category _selectedCategory = Category.todas;
  int _selectedNav = 1;
  bool _isLoading = false;

  // ── Getters ────────────────────────────────────────────────────────────────

  List<Shopping> get compras => _compras;
  Category get selectedCategory => _selectedCategory;
  int get selectedNav => _selectedNav;
  bool get isLoading => _isLoading;

  /// Devuelve las compras filtradas por categoría seleccionada.
  List<Shopping> get filtradas => _selectedCategory == Category.todas
      ? _compras
      : _compras.where((c) => c.category == _selectedCategory).toList();

  // ── Acciones ───────────────────────────────────────────────────────────────

  Future<void> loadCompras() async {
    _isLoading = true;
    notifyListeners();

    _compras = await _service.fetchCompras();

    _isLoading = false;
    notifyListeners();
  }

  void selectCategory(Category category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void selectNav(int index) {
    if (_selectedNav == index) return;
    _selectedNav = index;
    notifyListeners();
  }
}
