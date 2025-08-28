import 'package:flutter/material.dart';
import 'package:flutter_search_feature/util/extension/context_extension.dart';
import '../db/crud.dart';
import '../model/note.dart';
import '../util/date_time_manager.dart';
import 'edit_dialog.dart';

class NoteList extends StatefulWidget {
  const NoteList({super.key});

  @override
  State<NoteList> createState() => _NoteListState();
}

class _NoteListState extends State<NoteList> {
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    getAllNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //Search bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search notes...",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value.toLowerCase();
              });
            },
          ),
        ),

        // Notes list
        ValueListenableBuilder<List<Note>>(
          valueListenable: Crud.instance.noteNotifier,
          builder: (context, notes, child) {
            // filter notes
            final filteredNotes = notes.where((note) {
              final titleMatch = note.title.toLowerCase().contains(_searchQuery);
              final contentMatch = note.content.toLowerCase().contains(_searchQuery);
              return titleMatch || contentMatch;
            }).toList();

            return filteredNotes.isEmpty
                ? Center(child: Text('No matching notes found'))
                : ListView.separated(
              itemBuilder: (context, index) {
                final note = filteredNotes[index];
                return ListTile(
                  leading: Icon(Icons.note_add),
                  title: Text(note.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(note.content),
                      if (note.updatedAt == null)
                        Text(
                          'Created at: ${DateTimeManager.formateDate(note.createdAt)}',
                        )
                      else
                        Text(
                          'Updated at: ${DateTimeManager.formateDate(note.updatedAt!)}',
                        ),
                    ],
                  ),
                  trailing: SizedBox(
                    width: 100,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            deleteNote(note.id!);
                          },
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                        IconButton(
                          onPressed: () {
                            editNoteDialog(note);
                          },
                          icon: Icon(Icons.edit, color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) =>
                  Divider(color: Colors.white70, indent: 30, endIndent: 30),
              itemCount: filteredNotes.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
            );
          },
        ),
      ],
    );
  }

  void getAllNotes() {
    Crud.instance.selectAll();
  }

  void deleteNote(int i) {
    Crud.instance.delete(i);
    context.showSnackBar('Note deleted successfully!');
  }

  void editNoteDialog(Note note) {
    showDialog(
      context: context,
      builder: (context) => EditDialog(note: note),
    );
  }
}
