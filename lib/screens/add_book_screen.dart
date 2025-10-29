import 'package:flutter/material.dart';
import '../models/book.dart';

class AddBookScreen extends StatefulWidget {
  @override
  _AddBookScreenState createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final tituloController = TextEditingController();
  final autorController = TextEditingController();
  final notaController = TextEditingController();
  final comentarioController = TextEditingController();

  void salvarLivro() {
    if (_formKey.currentState!.validate()) {
      final livro = Book(
        titulo: tituloController.text,
        autor: autorController.text,
        nota: double.parse(notaController.text),
        comentario: comentarioController.text,
      );
      Navigator.pop(context, livro);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Adicionar Livro')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: tituloController,
                decoration: InputDecoration(labelText: 'Título'),
                validator: (value) => value!.isEmpty ? 'Digite o título' : null,
              ),
              TextFormField(
                controller: autorController,
                decoration: InputDecoration(labelText: 'Autor'),
                validator: (value) => value!.isEmpty ? 'Digite o autor' : null,
              ),
              TextFormField(
                controller: notaController,
                decoration: InputDecoration(labelText: 'Nota (0 a 10)'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Digite uma nota';
                  final n = double.tryParse(value);
                  if (n == null || n < 0 || n > 10) return 'Nota inválida';
                  return null;
                },
              ),
              TextFormField(
                controller: comentarioController,
                decoration: InputDecoration(labelText: 'Comentário'),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: salvarLivro, child: Text('Salvar')),
            ],
          ),
        ),
      ),
    );
  }
}
