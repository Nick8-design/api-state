import 'package:api_learn/data/state/UserProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserSearchPage extends ConsumerWidget {
  const UserSearchPage({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users=ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Search API Users")),
      body: Column(
        children: [
          Padding(padding: EdgeInsets.all(10),
          child: TextField(
            onChanged: (val)=>ref.read(userProvider.notifier).search(val),
            decoration: InputDecoration(
              hintText: "Search name or email...",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          ),
          Expanded(
            child: users.isEmpty
                ? const Center(child: Text("No results"))
                : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final u = users[index];
                return ListTile(
                  leading: CircleAvatar(child: Text(u.id.toString())),
                  title: Text(u.name),
                  subtitle: Text(u.email),
                );
              },
            ),
          ),



        ],
      ),
    );


  }
}