import 'package:flutter/material.dart';
import 'package:flutter_search_feature/widgets/note_form.dart';
import 'package:flutter_search_feature/widgets/note_list.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(children: [NoteForm(), NoteList()]),
          ),
        ),
      ),
    );
  }
}