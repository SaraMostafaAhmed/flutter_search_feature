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
  @override
  void initState() {
    getAllNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Note>>(
      valueListenable: Crud.instance.noteNotifier,
      builder: (context, notes, child) => notes.isEmpty
          ? Center(child: Text('No Data Found'))
          : ListView.separated(
        itemBuilder: (context, index) => ListTile(
          leading: Icon(Icons.note_add),
          title: Text(notes[index].title),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(notes[index].content),
              if (notes[index].updatedAt == null)
                Text(
                  'Created at: ${DateTimeManager.formateDate(notes[index].createdAt!)}',
                )
              else
                Text(
                  'Updated at: ${DateTimeManager.formateDate(notes[index].updatedAt!)}',
                ),
            ],
          ),
          trailing: SizedBox(
            width: 100,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    deleteNote(notes[index].id!);
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
                IconButton(
                  onPressed: () {
                    editNoteDialog(notes[index]);
                  },
                  icon: Icon(Icons.edit, color: Colors.green),
                ),
              ],
            ),
          ),
        ),
        separatorBuilder: (context, index) =>
            Divider(color: Colors.white70, indent: 30, endIndent: 30),
        itemCount: notes.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
      ),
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