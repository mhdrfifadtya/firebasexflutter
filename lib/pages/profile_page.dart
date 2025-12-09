import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final auth = FirebaseAuth.instance;

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final newPassword = TextEditingController();

  Future<void> loadData() async {
    var uid = auth.currentUser!.uid;

    var data = await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();

    name.text = data["name"];
    email.text = auth.currentUser!.email ?? "";
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // --------------------------- BACKGROUND GRADIENT ---------------------------
          Container(
            height: 230,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue.shade600,
                  Colors.blue.shade300,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // --------------------------- ISI HALAMAN ---------------------------
          SingleChildScrollView(
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Column(
              children: [
                // --------------------------- AVATAR ---------------------------
                Center(
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 70,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // --------------------------- CARD UTAMA ---------------------------
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      )
                    ],
                  ),

                  child: Column(
                    children: [

                      // NAMA
                      TextField(
                        controller: name,
                        decoration: InputDecoration(
                          labelText: "Nama",
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // EMAIL
                      TextField(
                        controller: email,
                        decoration: InputDecoration(
                          labelText: "Email",
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // PASSWORD LAMA
                      TextField(
                        controller: password,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Password Saat Ini",
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // PASSWORD BARU
                      TextField(
                        controller: newPassword,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Password Baru",
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // --------------------------- BUTTON UPDATE PROFIL ---------------------------
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            try {
                              var user = auth.currentUser!;

                              var cred = EmailAuthProvider.credential(
                                email: user.email!,
                                password: password.text,
                              );
                              await user.reauthenticateWithCredential(cred);

                              if (email.text != user.email) {
                                await user.updateEmail(email.text);
                                await FirebaseFirestore.instance
                                    .collection("users")
                                    .doc(user.uid)
                                    .update({"email": email.text});
                              }

                              if (newPassword.text.isNotEmpty) {
                                await user.updatePassword(newPassword.text);
                              }

                              await FirebaseFirestore.instance
                                  .collection("users")
                                  .doc(user.uid)
                                  .update({"name": name.text});

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Profil berhasil diperbarui")),
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Error: $e")),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            "Update Profil",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // --------------------------- BUTTON HAPUS AKUN ---------------------------
                      TextButton(
                        onPressed: () async {
                          try {
                            var user = auth.currentUser!;
                            var cred = EmailAuthProvider.credential(
                              email: user.email!,
                              password: password.text,
                            );
                            await user.reauthenticateWithCredential(cred);

                            await FirebaseFirestore.instance
                                .collection("users")
                                .doc(user.uid)
                                .delete();

                            await user.delete();

                            Navigator.pushReplacementNamed(context, "/");
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Gagal menghapus akun: $e")),
                            );
                          }
                        },
                        child: const Text(
                          "Hapus Akun",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.red,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
