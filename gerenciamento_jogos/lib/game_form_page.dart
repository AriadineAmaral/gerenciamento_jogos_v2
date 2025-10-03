import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gerenciamento_jogos/api_config.dart';
import 'package:gerenciamento_jogos/game.dart';
import 'package:http/http.dart' as http;

class GameFormPage extends StatefulWidget {
  final Game? game;
  const GameFormPage({super.key, this.game});

  @override
  State<GameFormPage> createState() => _GameFormPageState();
}

class _GameFormPageState extends State<GameFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController platformController = TextEditingController();
  final TextEditingController releaseYearController = TextEditingController();
  final TextEditingController imageUrlController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.game != null) {
      titleController.text = widget.game!.title;
      platformController.text = widget.game!.platform;
      releaseYearController.text = widget.game!.releaseYear.toString();
      imageUrlController.text = widget.game!.imageUrl;
    }
  }

  Future<void> saveGame() async {
    if (_formKey.currentState!.validate()) {
      final Map<String, dynamic> data = {
        "title": titleController.text,
        "platform": platformController.text,
        "releaseYear": int.tryParse(releaseYearController.text) ?? 0,
        "imageUrl": imageUrlController.text,
      };
      if (widget.game == null) {
        await http.post(
          Uri.parse(ApiConfig.games()),
          headers: {"Content-Type": "application/json"},
          body: json.encode(data),
        );
      } else {
        await http.put(
          Uri.parse(ApiConfig.gamesById(widget.game!.id)),
          headers: {"Content-Type": "application/json"},
          body: json.encode(data),
        );
      }
      if (mounted) Navigator.pop(context);
    }
  }

  Future<void> deleteGame() async {
    if (widget.game == null) return;
    final response = await http.delete(
      Uri.parse(ApiConfig.gamesById(widget.game!.id)),
    );
    if (response.statusCode == 200) {
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.game != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? "Editar Jogo" : "Novo Jogo")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Título"),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Preencha o título' : null,
              ),
              TextFormField(
                controller: platformController,
                decoration: const InputDecoration(labelText: "Plataforma"),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Preencha a plataforma' : null,
              ),
              TextFormField(
                controller: releaseYearController,
                decoration: const InputDecoration(
                  labelText: "Ano de lançamento",
                ),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Preencha o ano' : null,
              ),
              TextFormField(
                controller: imageUrlController,
                decoration: const InputDecoration(labelText: "URL da Imagem"),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Preencha a URL' : null,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 10),
              if (imageUrlController.text.isNotEmpty)
                Image.network(
                  imageUrlController.text,
                  height: 150,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 80),
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: saveGame,
                child: const Text("Salvar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
