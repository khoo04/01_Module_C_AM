import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_c_am/controllers/account_controller.dart';
import 'package:module_c_am/styles/app_style.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  bool isShowingForm = false;
  bool isShowingPassword = false;

  final AccountController _controller = Get.find<AccountController>();

  final _formKey = GlobalKey<FormState>();
  final eController = TextEditingController();
  final pController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("My Account"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          if (_controller.isAuth.value) {
            return _buildLogonPage();
          } else {
            return Column(
              spacing: 16.0,
              children: [
                Text(
                  "My Account",
                  style: AppStyle.bold.copyWith(fontSize: 24),
                ),
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    spacing: 8.0,
                    children: [
                      const CircleAvatar(
                        child: Text("Avatar"),
                        radius: 48,
                      ),
                      const Text("Join ASEAN Connect"),
                      const Text(
                          "Sign in to save favourites and access personalized content"),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            isShowingForm = true;
                          });
                        },
                        child: const Text("Join now"),
                      ),
                    ],
                  ),
                ),
                Builder(builder: (context) {
                  if (isShowingForm) {
                    return Container(
                      decoration: BoxDecoration(border: Border.all()),
                      padding: const EdgeInsets.all(16.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          spacing: 16.0,
                          children: [
                            TextFormField(
                              controller: eController,
                              decoration: const InputDecoration(
                                isDense: true,
                                label: Text("Email"),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null) {
                                  return "Email is required";
                                } else if (!RegExp(
                                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                    .hasMatch(value)) {
                                  return "Invalid Email";
                                }
                                return null;
                              },
                            ),
                            TextFormField(
                              controller: pController,
                              obscureText: !isShowingPassword,
                              decoration: InputDecoration(
                                isDense: true,
                                label: const Text("Password"),
                                border: const OutlineInputBorder(),
                                suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(
                                        () {
                                          isShowingPassword =
                                              !isShowingPassword;
                                        },
                                      );
                                    },
                                    icon: isShowingPassword
                                        ? const Icon(Icons.visibility)
                                        : const Icon(Icons.visibility_off)),
                              ),
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return "Password is required";
                                }

                                return null;
                              },
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                await _controller.login(
                                    eController.text, pController.text);
                                return;
                                if (_formKey.currentState!.validate()) {
                                  await _controller.login(
                                      eController.text, pController.text);
                                }
                              },
                              child: const Text("Login"),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                })
              ],
            );
          }
        }),
      ),
    );
  }

  Widget _buildLogonPage() {
    return Column(
      spacing: 16.0,
      children: [
        Text(
          "My Account",
          style: AppStyle.bold.copyWith(fontSize: 24),
        ),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(8.0),
          child: Row(
            spacing: 16.0,
            children: [
              const CircleAvatar(
                radius: 40,
                child: const Text("Avatar"),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _controller.currentUser.value!.displayName,
                      style: AppStyle.bold.copyWith(fontSize: 20),
                    ),
                    Text(_controller.currentUser.value!.email),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  _controller.signOut();
                },
                child: const Text("Sign Out"),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 16.0,
            children: [
              Text("My Favourites"),
              Text("2"),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              return Container(
                width: double.infinity,
                height: 200,
                color: Colors.yellow,
              );
            },
            itemCount: 2,
          ),
        )
      ],
    );
  }
}
