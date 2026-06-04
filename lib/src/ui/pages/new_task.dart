import 'package:flutter/material.dart';
import 'package:gamify/src/ui/widgets/cards.dart';

class NewTaskPage extends StatefulWidget {
  const NewTaskPage({super.key});

  @override
  State<NewTaskPage> createState() => _NewTaskPageState();
}

class _NewTaskPageState extends State<NewTaskPage> {
  List<Map<String, dynamic>> attributes = [
    {"name": "Força", "icon": Icons.fitness_center},
    {"name": "Agilidade", "icon": Icons.directions_run},
    {"name": "Inteligência", "icon": Icons.psychology},
    {"name": "Carisma", "icon": Icons.people},
    // {"name": "Sorte", "icon": Icons.casino},
    {"name": "Outro", "icon": Icons.add},
  ];

  bool isActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010914),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Nova Tarefa',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'Crie uma ação que de aproxima da sua evolução!',
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: const Color(0xFF010914),
        actions: [
          TextButton(
            child: const Text('Save', style: TextStyle(color: Colors.green)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(16),
            child: Column(
              spacing: 10,
              children: [
                DefaultCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Nome da Tarefa',
                        style: TextStyle(fontSize: 14, color: Colors.white70),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        maxLength: 60,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFF0A1B2A),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Ex: Ler 10 páginas de um livro',
                          hintStyle: const TextStyle(color: Colors.white38),
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                DefaultCard(
                  child: Column(
                    spacing: 5,
                    children: [
                      Row(
                        spacing: 5,
                        children: [
                          Text(
                            "Atributo Principal",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                          Icon(
                            Icons.help_outline_sharp,
                            color: Colors.white38,
                            size: 12,
                          ),
                        ],
                      ),
                      Row(
                        // spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          for (var attribute in attributes)
                            Expanded(
                              child: Container(
                                height: 80,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0A1B2A),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      attribute["icon"],
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    Text(
                                      attribute["name"],
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                IntrinsicHeight(
                  child: Row(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: DefaultCard(
                          child: Column(
                            spacing: 5,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Recompensa',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  // color: const Color(0xFF07111B),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.white24,
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  spacing: 5,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.card_giftcard,
                                      size: 15,
                                      color: Colors.greenAccent,
                                    ),
                                    Expanded(
                                      child: DropdownButton(
                                        isExpanded: true,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                        underline: Container(),
                                        isDense: true,
                                        items: ['+120', '+50', '+20']
                                            .map(
                                              (difficulty) => DropdownMenuItem(
                                                value: difficulty,
                                                child: Text(difficulty),
                                              ),
                                            )
                                            .toList(),
                                        onChanged: (value) {},
                                        value: '+20',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  // color: const Color(0xFF07111B),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.white24,
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  spacing: 5,
                                  children: [
                                    Icon(
                                      Icons.monetization_on,
                                      size: 15,
                                      color: Colors.amber,
                                    ),
                                    Expanded(
                                      child: DropdownButton(
                                        isExpanded: true,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                        underline: Container(),
                                        isDense: true,
                                        items: ['+120', '+50', '+20']
                                            .map(
                                              (difficulty) => DropdownMenuItem(
                                                value: difficulty,
                                                child: Text(difficulty),
                                              ),
                                            )
                                            .toList(),
                                        onChanged: (value) {},
                                        value: '+20',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: DefaultCard(
                          child: Column(
                            spacing: 5,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Frequência',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  // color: const Color(0xFF07111B),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.white24,
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  spacing: 5,
                                  children: [
                                    Icon(
                                      Icons.repeat,
                                      size: 15,
                                      color: Colors.blueAccent,
                                    ),
                                    Expanded(
                                      child: DropdownButton(
                                        isExpanded: true,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                        underline: Container(),
                                        isDense: true,
                                        items: ['Diária', 'Semanal', 'Mensal']
                                            .map(
                                              (difficulty) => DropdownMenuItem(
                                                value: difficulty,
                                                child: Text(difficulty),
                                              ),
                                            )
                                            .toList(),
                                        onChanged: (value) {},
                                        value: 'Diária',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IntrinsicHeight(
                  child: Row(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: DefaultCard(
                          child: Column(
                            spacing: 10,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Meta',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                              // SizedBox(
                              //   height: 8,
                              // ),
                              TextField(
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  // helperText: 'Quantidade',
                                  // filled: true,
                                  // fillColor: const Color(0xFF0A1B2A),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                  hintTextDirection: TextDirection.ltr,
                                  label: Text(
                                    'Quantidade',
                                    style: TextStyle(color: Colors.white38),
                                  ),
                                ),
                                style: const TextStyle(color: Colors.white),
                              ),
                              Expanded(
                                child: DropdownButton(
                                  isExpanded: true,
                                  hint: Text(
                                    'Unidade',
                                    style: TextStyle(color: Colors.white38),
                                  ),
                                  style: const TextStyle(color: Colors.white),
                                  underline: Container(),
                                  isDense: true,
                                  items: ['Páginas', 'Vaks', 'Mensal']
                                      .map(
                                        (difficulty) => DropdownMenuItem(
                                          value: difficulty,
                                          child: Text(difficulty),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {},
                                  value: 'Páginas',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: DefaultCard(
                          child: Column(
                            spacing: 5,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Lembrete',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                              Row(
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.alarm,
                                    size: 15,
                                    color: Colors.greenAccent,
                                  ),
                                  Text(
                                    'Adicionar Lembrete',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white38,
                                    ),
                                  ),
                                ],
                              ),
                              Switch(
                                    value: isActive,
                                    onChanged: (value) {
                                      setState(() {
                                        isActive = value;
                                      });
                                    },
                                    activeThumbColor: Colors.greenAccent,
                                    inactiveThumbColor: Colors.transparent,
                                    activeTrackColor: Colors.white,
                                    inactiveTrackColor: Colors.transparent,
                                  ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                DefaultCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Task Description',
                        style: TextStyle(fontSize: 14, color: Colors.white70),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        maxLines: 4,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFF0A1B2A),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Ex: Ler 10 páginas de um livro',
                          hintStyle: const TextStyle(color: Colors.white38),
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
