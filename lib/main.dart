import 'package:flutter/material.dart';

void main() {
  runApp(const PerfilApp());
}

class PerfilApp extends StatelessWidget {
  const PerfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perfil App',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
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
  String nome = "";
  String perfilSelecionado = "Aluno";

  bool interesseFlutter = false;
  bool interesseAndroid = false;
  bool interesseIos = false;

  double nivelExperiencia = 8;
  bool notificacoesAtivadas = true;

  bool mostrarResumo = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const PerfilAvatar(),
            const SizedBox(height: 24),

            if (mostrarResumo)
              ResumoScreen(
                nome: nome.isEmpty ? "Não informado" : nome,
                perfil: perfilSelecionado,
                interesses: _getInteresses(),
                experiencia: nivelExperiencia.toInt(),
                notificacoes: notificacoesAtivadas,
                onClick: () {
                  setState(() => mostrarResumo = false);
                },
              )
            else
              _buildForm(),
          ],
        ),
      ),
    );
  }

  List<String> _getInteresses() {
    final list = <String>[];
    if (interesseAndroid) list.add("Android");
    if (interesseFlutter) list.add("Flutter");
    if (interesseIos) list.add("iOS");
    return list;
  }

  Widget _buildForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Nome",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6233AD),
          ),
        ),
        const SizedBox(height: 8),

        TextField(
          decoration: InputDecoration(
            hintText: "Digite seu nome",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onChanged: (value) => nome = value,
        ),

        const SizedBox(height: 20),

        const Text(
          "Perfil:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6233AD),
          ),
        ),

        Row(
          children: [
            Expanded(
              child: RadioListTile<String>(
                value: "Aluno",
                groupValue: perfilSelecionado,
                onChanged: (value) =>
                    setState(() => perfilSelecionado = value!),
                title: const Text("Aluno"),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            Expanded(
              child: RadioListTile<String>(
                value: "Professor",
                groupValue: perfilSelecionado,
                onChanged: (value) =>
                    setState(() => perfilSelecionado = value!),
                title: const Text("Professor"),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        const Text(
          "Interesses:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6233AD),
          ),
        ),

        InteresseItem(
          label: "Flutter",
          checked: interesseFlutter,
          onChanged: (v) => setState(() => interesseFlutter = v),
        ),
        InteresseItem(
          label: "Android",
          checked: interesseAndroid,
          onChanged: (v) => setState(() => interesseAndroid = v),
        ),
        InteresseItem(
          label: "iOS",
          checked: interesseIos,
          onChanged: (v) => setState(() => interesseIos = v),
        ),

        const SizedBox(height: 16),

        Text(
          "Nível de experiência: ${nivelExperiencia.toInt()}",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6233AD),
          ),
        ),

        Slider(
          value: nivelExperiencia,
          min: 0,
          max: 10,
          divisions: 10,
          onChanged: (value) => setState(() => nivelExperiencia = value),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Permitir notificação"),
            Switch(
              value: notificacoesAtivadas,
              onChanged: (v) => setState(() => notificacoesAtivadas = v),
            ),
          ],
        ),

        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton(
            onPressed: () {
              setState(() => mostrarResumo = true);
            },
            child: const Text(
              "SALVAR",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}

class ResumoScreen extends StatelessWidget {
  final String nome;
  final String perfil;
  final List<String> interesses;
  final int experiencia;
  final bool notificacoes;
  final VoidCallback onClick;

  const ResumoScreen({
    super.key,
    required this.nome,
    required this.perfil,
    required this.interesses,
    required this.experiencia,
    required this.notificacoes,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Resumo do Perfil",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const Divider(color: Color(0xFF6233AD)),

        ResumoItem("Nome", nome),
        ResumoItem("Perfil", perfil),
        ResumoItem(
          "Interesses",
          interesses.isEmpty ? "Nenhum" : interesses.join(", "),
        ),
        ResumoItem("Experiência", experiencia.toString()),
        ResumoItem("Notificações", notificacoes ? "Ativadas" : "Desativadas"),

        const SizedBox(height: 28),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton(
            onPressed: onClick,
            child: const Text(
              "EDITAR",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}

class PerfilAvatar extends StatelessWidget {
  const PerfilAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircleAvatar(
        radius: 55,
        backgroundColor: Color(0xFFDBC4FF),
        backgroundImage: AssetImage("images/perfil.png"),
      ),
    );
  }
}

class ResumoItem extends StatelessWidget {
  final String title;
  final String description;

  const ResumoItem(this.title, this.description, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: "$title: ",
        children: [
          TextSpan(
            text: description,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
      style: const TextStyle(fontSize: 18),
    );
  }
}

class InteresseItem extends StatelessWidget {
  final String label;
  final bool checked;
  final Function(bool) onChanged;

  const InteresseItem({
    super.key,
    required this.label,
    required this.checked,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: checked,
      onChanged: (v) => onChanged(v!),
      title: Text(label),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }
}
