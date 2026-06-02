class ListItem {
  final String id;
  final String name;
  final String emoji;
  final String category;
  int quantity;
  bool checked;

  ListItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.category,
    this.quantity = 1,
    this.checked = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'emoji': emoji,
        'category': category,
        'quantity': quantity,
        'checked': checked,
      };

  factory ListItem.fromMap(Map<String, dynamic> m) => ListItem(
        id: m['id'] ?? '',
        name: m['name'] ?? '',
        emoji: m['emoji'] ?? '🛒',
        category: m['category'] ?? '',
        quantity: m['quantity'] ?? 1,
        checked: m['checked'] ?? false,
      );
}

class ShoppingList {
  final String id;
  String name;
  String emoji;
  List<ListItem> items;
  final String userId;
  final DateTime createdAt;

  ShoppingList({
    required this.id,
    required this.name,
    required this.emoji,
    required this.items,
    required this.userId,
    required this.createdAt,
  });

  int get totalItems => items.length;
  int get checkedItems => items.where((i) => i.checked).length;
  double get progress => items.isEmpty ? 0 : checkedItems / items.length;

  Map<String, dynamic> toMap() => {
        'name': name,
        'emoji': emoji,
        'items': items.map((i) => i.toMap()).toList(),
        'userId': userId,
        'createdAt': createdAt.toIso8601String(),
      };

  factory ShoppingList.fromMap(String docId, Map<String, dynamic> m) =>
      ShoppingList(
        id: docId,
        name: m['name'] ?? 'Lista',
        emoji: m['emoji'] ?? '🛒',
        items: (m['items'] as List<dynamic>? ?? [])
            .map((i) => ListItem.fromMap(i as Map<String, dynamic>))
            .toList(),
        userId: m['userId'] ?? '',
        createdAt: DateTime.tryParse(m['createdAt'] ?? '') ?? DateTime.now(),
      );
}

// Catálogo Simplificado
class CatalogItem {
  final String name;
  final String emoji;
  final String category;
  CatalogItem(this.name, this.emoji, this.category);
}

final List<CatalogItem> catalog = [
  CatalogItem('Maçã', '🍎', 'Frutas'),
  CatalogItem('Banana', '🍌', 'Frutas'),
  CatalogItem('Leite', '🥛', 'Laticínios'),
  CatalogItem('Pão', '🍞', 'Padaria'),
  CatalogItem('Arroz', '🍚', 'Grãos'),
  CatalogItem('Feijão', '🫘', 'Grãos'),
  CatalogItem('Ovos', '🥚', 'Proteínas'),
  CatalogItem('Frango', '🍗', 'Proteínas'),
  CatalogItem('Alface', '🥬', 'Verduras'),
  CatalogItem('Tomate', '🍅', 'Legumes'),
];
