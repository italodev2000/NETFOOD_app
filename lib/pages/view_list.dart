import 'package:flutter/material.dart';
import 'package:netfood_app/model/shopping_list.dart';
import 'package:netfood_app/service/firebase_service.dart';

class ViewListPage extends StatefulWidget {
  final ShoppingList list;
  final String uid;
  final FirestoreService service;

  const ViewListPage({
    super.key,
    required this.list,
    required this.uid,
    required this.service,
  });

  @override
  State<ViewListPage> createState() => _ViewListPageState();
}

class _ViewListPageState extends State<ViewListPage> {
  late ShoppingList _list;

  @override
  void initState() {
    super.initState();
    _list = widget.list;
  }

  void _addItem() {
    showModalBottomSheet(
      context: context,
      builder: (context) => ListView.builder(
        itemCount: catalog.length,
        itemBuilder: (context, index) {
          final item = catalog[index];
          return ListTile(
            leading: Text(item.emoji),
            title: Text(item.name),
            onTap: () {
              setState(() {
                _list.items.add(ListItem(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: item.name,
                  emoji: item.emoji,
                  category: item.category,
                ));
              });
              widget.service.updateList(_list);
              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_list.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addItem,
          )
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(value: _list.progress),
          Expanded(
            child: ListView.builder(
              itemCount: _list.items.length,
              itemBuilder: (context, index) {
                final item = _list.items[index];
                return ListTile(
                  leading: Checkbox(
                    value: item.checked,
                    onChanged: (val) {
                      setState(() => item.checked = val ?? false);
                      widget.service.updateList(_list);
                    },
                  ),
                  title: Text(item.name,
                      style: TextStyle(
                        decoration: item.checked ? TextDecoration.lineThrough : null,
                      )),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      setState(() => _list.items.removeAt(index));
                      widget.service.updateList(_list);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
