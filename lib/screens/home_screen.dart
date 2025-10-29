import 'package:flutter/material.dart';
import '../models/book.dart';
import '../screens/add_book_screen.dart';
import '../widgets/book_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Book> livros = [];

  double calcularMedia() {
    if (livros.isEmpty) return 0;
    double soma = livros.fold(0, (total, livro) => total + livro.nota);
    return soma / livros.length;
  }

  void adicionarLivro(Book livro) {
    setState(() {
      livros.add(livro);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Meus Livros')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              'Média das notas: ${calcularMedia().toStringAsFixed(2)}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10),
            Expanded(
              child: livros.isEmpty
                  ? Center(
                      child: Text(
                        'Nenhum livro adicionado ainda',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: livros.length,
                      itemBuilder: (context, index) {
                        return BookCard(livro: livros[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final novoLivro = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddBookScreen()),
          );
          if (novoLivro != null && novoLivro is Book) {
            adicionarLivro(novoLivro);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
