import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseScreen extends StatefulWidget {
  const FirebaseScreen({super.key});

  @override
  State<FirebaseScreen> createState() => _FirebaseScreenState();
}

class _FirebaseScreenState extends State<FirebaseScreen> {
  final TextEditingController nameController = TextEditingController();

  final CollectionReference users = FirebaseFirestore.instance.collection(
    "users",
  );

  bool isEditing = false; // track editing mode
  String? editingId; // track which doc is being edited

  /// ✅ CREATE
  Future<void> addUser() async {
    if (nameController.text.isNotEmpty) {
      await users.add({"name": nameController.text});
      nameController.clear();
    }
  }

  /// ✅ UPDATE
  Future<void> updateUser() async {
    if (editingId != null && nameController.text.isNotEmpty) {
      await users.doc(editingId).update({"name": nameController.text});
      setState(() {
        isEditing = false;
        editingId = null;
      });
      nameController.clear();
    }
  }

  /// ✅ DELETE
  Future<void> deleteUser(String id) async {
    await users.doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Firebase CRUD")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input field
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter your name",
              ),
            ),
            const SizedBox(height: 10),

            // Add/Update button
            ElevatedButton(
              onPressed: isEditing ? updateUser : addUser,
              child: Text(isEditing ? "Update Name" : "Add Name"),
            ),
            const SizedBox(height: 20),

            // ✅ READ
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: users.snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Text("Something went wrong");
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  }

                  final docs = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final doc = docs[index];
                      final id = doc.id;
                      final name = doc["name"];

                      return ListTile(
                        title: Text(name),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Edit button
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                setState(() {
                                  nameController.text =
                                      name; // put old name in field
                                  isEditing = true;
                                  editingId = id;
                                });
                              },
                            ),
                            // Delete button
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteUser(id),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
