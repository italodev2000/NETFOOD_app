import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:netfood_app/model/shopping_list.dart';
import 'package:netfood_app/service/firebase_service.dart';
import 'package:netfood_app/pages/view_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirestoreService _service = FirestoreService();
  final String _uid = FirebaseAuth.instance.currentUser?.uid ?? 'anonimo';

  void _createNewList() async {
    final TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nova Lista'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Nome da lista'),
          autofocus: true,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              if (controller.text.isNotEmpty) {
                final newList = ShoppingList(
                  id: '',
                  name: controller.text,
                  emoji: '🛒',
                  items: [],
                  userId: _uid,
                  createdAt: DateTime.now(),
                );
                await _service.createList(newList);
                if (mounted) Navigator.pop(context);
              }
            },
            child: const Text('Criar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Listas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (mounted) Navigator.pushReplacementNamed(context, '/login');
            },
          )
        ],
      ),
      body: StreamBuilder<List<ShoppingList>>(
        stream: _service.streamLists(_uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final lists = snapshot.data ?? [];
          if (lists.isEmpty) {
            return const Center(child: Text('Nenhuma lista criada ainda.'));
          }
          return ListView.builder(
            itemCount: lists.length,
            itemBuilder: (context, index) {
              final list = lists[index];
              return ListTile(
                leading: Text(list.emoji, style: const TextStyle(fontSize: 24)),
                title: Text(list.name),
                subtitle: Text('${list.items.length} itens'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ViewListPage(
                      list: list,
                      uid: _uid,
                      service: _service,
                    ),
                  ),
                ),
                onLongPress: () => _service.deleteList(_uid, list.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createNewList,
        child: const Icon(Icons.add),
      ),
    );
  }
}
