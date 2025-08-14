import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter28_07_2025/generated/app_localizations.dart';
import 'package:flutter_svg/svg.dart';

class Deleted extends StatefulWidget {
  const Deleted({super.key});

  @override
  State<Deleted> createState() => _DeletedState();
}

class _DeletedState extends State<Deleted> {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.deleted),
        centerTitle: true,
        backgroundColor: Colors.amberAccent[400],
        actions: [
          IconButton(
            color: Colors.black,
            icon: Icon(Icons.delete_forever),
            tooltip: 'Очистить корзину',
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder:
                    (context) => AlertDialog(
                      title: Text(loc.deletedClear),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: Text(loc.not),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: Text(loc.delete),
                        ),
                      ],
                    ),
              );

              if (confirm == true) {
                final deletedDocs =
                    await FirebaseFirestore.instance
                        .collection('deleted')
                        .get();

                for (var doc in deletedDocs.docs) {
                  await FirebaseFirestore.instance
                      .collection('deleted')
                      .doc(doc.id)
                      .delete();
                }
              }
            },
          ),
        ],
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('deleted').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          final loc = AppLocalizations.of(context)!;

          if (docs.isEmpty) return Center(child: Text(loc.deletedIsnull));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index];
              final item = data['item'];

              return ListTile(
                title: Text(item),
                trailing: IconButton(
                  icon: SvgPicture.asset(
                    'assets/logo/load.svg',
                    color: Colors.amber,
                  ),
                  onPressed: () async {
                    // Восстановить заметку
                    await FirebaseFirestore.instance.collection('items').add({
                      'item': item,
                    });
                    // Удалить из корзины
                    await FirebaseFirestore.instance
                        .collection('deleted')
                        .doc(data.id)
                        .delete();
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
