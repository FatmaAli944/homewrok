import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';
import 'showdata.dart';
void main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase Project',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      home: AddDataPage(),
    );
  }
}
class AddDataPage extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  void _saveData(BuildContext context) {
    FirebaseFirestore.instance.collection('users').add({
      'name': nameController.text,
      'age': ageController.text,
      'timestamp': FieldValue.serverTimestamp(),
    }).then((value) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("تم حفظ البيانات!")));
      nameController.clear();
      ageController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("firebase ")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: "name")),
            TextField(controller: ageController, decoration: InputDecoration(labelText: "age"), keyboardType: TextInputType.number),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () => _saveData(context), child: Text("save")),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DisplayDataPage())),
              child: Text("display bage"),
            )
          ],
        ),
      ),
    );
  }
}