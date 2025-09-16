import 'package:flutter/material.dart';
import 'package:flutter_shopping_list/models/grocery_item.dart';

class GroceryListItem extends StatelessWidget {
  const GroceryListItem({
    super.key,
    required this.groceryItem,
    required this.onRemoveItem,
  });

  final GroceryItem groceryItem;

  final Function(GroceryItem item) onRemoveItem;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Dismissible(
        key: ValueKey(groceryItem.id),
        onDismissed: (direction) {
          onRemoveItem(groceryItem);
        },
        child: ListTile(
          title: Text(groceryItem.name),
          leading: Container(
            width: 24,
            height: 24,
            color: groceryItem.category.color,
          ),
          trailing: Text(groceryItem.quantity.toString()),
        ),
      ),
    );
  }
}
