import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter28_07_2025/generated/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? _userToDO;

  List todoList = [];
  void initFirebase() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
  }

  @override
  void initState() {
    super.initState();
    todoList.addAll(['Milk', 'wash', 'buy']);
    initFirebase();
  }

  void _securityOpen() {
    Navigator.pushNamed(context, '/security');
  }

  void _settingsOpen() {
    Navigator.pushNamed(context, '/todo');
  }

  void _menuOpen() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context) {
          final loc = AppLocalizations.of(context)!;
          return Scaffold(
            appBar: AppBar(
              title: Text(loc.menu),
              centerTitle: true,
              backgroundColor: Colors.amberAccent[400],
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: _settingsOpen,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [Text(loc.settings)],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      final Uri url = Uri.parse(
                        'https://play.google.com/store/apps/details?id=com.example.flutter28_07_2025',
                      );
                      if (await canLaunchUrl(url)) {
                        await launchUrl(
                          url,
                          mode: LaunchMode.externalApplication,
                        );
                      } else {
                        throw 'Не удалось открыть ссылку: $url';
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [Text(loc.rateApp)],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _securityOpen,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [Text('Политика конфиденциальности')],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(loc.todoListTitle),
        centerTitle: true,
        backgroundColor: Colors.amberAccent[400],
        actions: [
          IconButton(
            onPressed: _menuOpen,
            icon: SvgPicture.asset('assets/logo/settings.svg'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 8, left: 8, right: 8),
        child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('items').snapshots(),
          builder: (
            BuildContext context,
            AsyncSnapshot<QuerySnapshot> snapshot,
          ) {
            if (!snapshot.hasData) return Text(loc.notNotes);
            return ListView.builder(
              itemCount: snapshot.data?.docs.length,
              itemBuilder: (BuildContext context, int index) {
                return Dismissible(
                  key: Key(snapshot.data!.docs[index].id),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.blueGrey,
                    child: ListTile(
                      title: Text(snapshot.data?.docs[index].get('item') ?? ''),
                      trailing: IconButton(
                        onPressed: () {
                          final doc = snapshot.data!.docs[index];
                          final item = doc.get('item');

                          // Переместить в коллекцию "deleted"
                          FirebaseFirestore.instance.collection('deleted').add({
                            'item': item,
                            'deletedAt': Timestamp.now(), // (по желанию)
                          });

                          // Удалить из основной коллекции
                          FirebaseFirestore.instance
                              .collection('items')
                              .doc(doc.id)
                              .delete();
                        },
                        icon: Icon(
                          Icons.delete_sweep_rounded,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ),
                  ),

                  onDismissed: (direction) {
                    final doc = snapshot.data!.docs[index];
                    final item = doc.get('item');

                    // Переместить в коллекцию "deleted"
                    FirebaseFirestore.instance.collection('deleted').add({
                      'item': item,
                      'deletedAt': Timestamp.now(), // (по желанию)
                    });

                    // Удалить из основной коллекции
                    FirebaseFirestore.instance
                        .collection('items')
                        .doc(doc.id)
                        .delete();
                  },
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 40),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(width: 30),
            FloatingActionButton(
              heroTag: 'left btn',
              onPressed: () {
                Navigator.pushNamed(context, '/deleted');
              },

              backgroundColor: Colors.amberAccent[400],
              child: SvgPicture.asset('assets/logo/deleted.svg'),
            ),
            FloatingActionButton(
              backgroundColor: Colors.amberAccent[400],
              splashColor: Colors.white,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      backgroundColor: Colors.amberAccent[400],
                      title: Text(
                        loc.addNewNote,
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      content: TextField(
                        onChanged: (String value) {
                          _userToDO = value;
                        },
                      ),
                      actions: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                          ),
                          onPressed: () {
                            FirebaseFirestore.instance.collection('items').add({
                              'item': _userToDO,
                            });
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            loc.add,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: SvgPicture.asset('assets/logo/addnote.svg'),
            ),
            SizedBox(width: 30),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}



  // floatingActionButton: FloatingActionButton(
  //       backgroundColor: Colors.amberAccent[400],
  //       splashColor: Colors.white,
  //       onPressed: () {
  //         showDialog(
  //           context: context,
  //           builder: (BuildContext context) {
  //             return AlertDialog(
  //               title: Text(loc.addNewNote),
  //               content: TextField(
  //                 onChanged: (String value) {
  //                   _userToDO = value;
  //                 },
  //               ),
  //               actions: [
  //                 ElevatedButton(
  //                   onPressed: () {
  //                     FirebaseFirestore.instance.collection('items').add({
  //                       'item': _userToDO,
  //                     });
  //                     Navigator.of(context).pop();
  //                   },
  //                   child: Text(loc.add),
  //                 ),
  //               ],
  //             );
  //           },
  //         );
  //       },
  //       child: Icon(Icons.add, color: Colors.black),
  //     ),

//  ListView.builder(
//         itemCount: todoList.length,
//         itemBuilder: (BuildContext context, int index) {
//           return Dismissible(
//             key: Key(todoList[index]),
//             child: Card(
//               child: ListTile(
//                 title: Text(todoList[index]),
//                 trailing: IconButton(
//                   onPressed: () {
//                     setState(() {
//                       todoList.removeAt(index);
//                     });
//                   },
//                   icon: Icon(
//                     Icons.delete_sweep_rounded,
//                     color: Colors.deepOrange,
//                   ),
//                 ),
//               ),
//             ),

//             onDismissed: (direction) {
//               setState(() {
//                 todoList.removeAt(index);
//               });
//             },
//           );
//         },
//       ),
