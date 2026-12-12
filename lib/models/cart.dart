import 'package:flutter/material.dart';
import 'item.dart';

class CartLine {
  final Item item;
  int qty;
  int days;
  CartLine(this.item, this.qty, this.days);
  int get total => item.price * qty * days;
}

class RentalCart extends ChangeNotifier {
  final Map<String, CartLine> lines = {};

  int get count => lines.values.fold(0, (a, b) => a + b.qty);
  int get total => lines.values.fold(0, (a, b) => a + b.total);

  void add(Item item, int qty, int days) {
    lines[item.id] = CartLine(item, qty, days);
    notifyListeners();
  }

  void remove(String id) {
    lines.remove(id);
    notifyListeners();
  }

  void clear() {
    lines.clear();
    notifyListeners();
  }
}

// Satu keranjang yang dipakai di seluruh aplikasi
final cart = RentalCart();