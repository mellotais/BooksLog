import 'package:flutter/material.dart';
import '../models/book.dart';

class BookCard extends StatelessWidget {
  final Book livro;
  const BookCard({required this.livro});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6),
      elevation: 3,
      child: ListTile(
        leading: Image.asset('assets/book_placeholder.png', width: 40),
        title: Text(
          livro.titulo,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${livro.autor}\nNota: ${livro.nota}\n${livro.comentario}',
        ),
        isThreeLine: true,
      ),
    );
  }
}
