import 'package:flutter/material.dart';

void main() {
  runApp(const PerfilApp());
}

class PerfilApp extends StatelessWidget {
  const PerfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PerfilAppScreen(),
    );
  }
}

class PerfilAppScreen extends StatefulWidget {
  const PerfilAppScreen({super.key});

  @override
  State<PerfilAppScreen> createState() => _PerfilAppScreenState();
}

class _PerfilAppScreenState extends State<PerfilAppScreen> {
  final TextEditingController _nomeController = TextEditingController();

  String nome = "";
  String perfilSelecionado = "Aluno";
  bool isAluno = false;

  bool _interesseFlutter = false;
  bool _interesseAndroid = false;
  bool _interesseIos = false;

  @override
  void initState() {
    super.initState();
    _nomeController.addListener(() {
      setState(() {});
    });
  }

  //sempre q registrar addListener, dar dispose
  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                width: 150,
                height: 150,
                child: Image.asset("images/perfil.png", fit: BoxFit.cover),
              ),

              const SizedBox(height: 16),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Nome:",
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),

              TextField(
                controller: _nomeController,
                decoration: InputDecoration(
                  labelText: 'Digite seu nome',
                  border: OutlineInputBorder(),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Perfil:",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: RadioListTile(
                              value: true,
                              groupValue: isAluno,
                              onChanged: (value) {
                                setState(() {
                                  isAluno = true;
                                  perfilSelecionado = "Aluno";
                                });
                              },
                              title: Text("Aluno"),
                            ),
                          ),

                          Expanded(
                            child: RadioListTile(
                              value: false,
                              groupValue: isAluno,
                              onChanged: (value) {
                                setState(() {
                                  isAluno = false;
                                  perfilSelecionado = "Professor";
                                });
                              },
                              title: Text("Professor"),
                            ),
                          ),
                        ],
                      ),

                       Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Interesses:"),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: CheckboxListTile(
                              value: _interesseFlutter,
                              onChanged: (value) {
                                setState(() {
                                  _interesseFlutter = value ?? true;
                                });
                              },
                              title: Text("Flutter"),
                              controlAffinity: ListTileControlAffinity.leading,
                            ),
                          ),

                          Expanded(
                            child: CheckboxListTile(
                              value: _interesseAndroid,
                              onChanged: (value) {
                                setState(() {
                                  _interesseAndroid = value ?? true;
                                });
                              },
                              title: Text("Android"),
                              controlAffinity: ListTileControlAffinity.leading,
                            ),
                          ),
                          Expanded(
                            child: CheckboxListTile(
                              value: _interesseIos,
                              onChanged: (value) {
                                setState(() {
                                  _interesseIos = value ?? true;
                                });
                              },
                              title: Text("IOS"),
                              controlAffinity: ListTileControlAffinity.leading,
                            ),
                          ),
                        ],
                      ),


                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {},
                    child: const Text('Salvar'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
