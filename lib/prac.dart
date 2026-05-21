import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:notes/SplashScreen.dart';
void main() {
  runApp(const MyApp());
}

class Note {
  final String id;
  String title;
  String content;
  final int createdAt;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes',
      home: SplashScreen(),
    );
  }
}

class NotesHomePage extends StatefulWidget {
  const NotesHomePage({super.key});

  @override
  State<NotesHomePage> createState() => _NotesHomePageState();
}

class _NotesHomePageState extends State<NotesHomePage> {
  List<Note> notes = [];

  void addNote(Note note) {
    setState(() {
      notes.add(note);
    });
  }

  void removeNote(int index) {
    setState(()  {
      notes.removeAt(index);
    });
  }


  void editNote(int index) async {
    final Note? updatedNote = await Navigator.push(context, 
    MaterialPageRoute(
        builder: (_) => NoteEditPage(note : notes[index]),
    ),
    );

    if (updatedNote != null) {
       setState(() {
        notes[index] = updatedNote;
      });
    }
  }
  void openNoteScreen() async {
      final Note? newNote = await Navigator.push(
        context,
      MaterialPageRoute(
        builder: (_) => const NoteEditPage(),
      ),
    );

    if (newNote != null) {
      addNote(newNote);
    }
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: const Text('Notes', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
        final note = notes[index];
          DateTime noteDate = DateTime.fromMillisecondsSinceEpoch(note.createdAt);
          // String formattedTime = DateFormat('jm').format(date);
        String timeAgoDisplay = timeago.format(noteDate);

          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color : Colors.grey),
            ),
            child: ListTile(
              tileColor: Colors.grey[200],
              title: Text(notes[index].title),
              subtitle: Text(notes[index].content),

              trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                children: [
                        Text(timeAgoDisplay, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                        Tooltip(
                          message : 'Edit Content',
                          child: IconButton(
                            // padding: EdgeInsets.only(left: 0.0, top: 0.0, right: 0.0, bottom: 9.0),
                            // constraints: const BoxConstraints(),  yeh bhi use kar sakt hai agar
                            // shape ko compress karna hai toh
                            onPressed: () => editNote(index),
                            icon: const Icon(Icons.edit, color: Colors.green),
                              ),
                        ),

                  Tooltip(
                      message:'Delete Content',
                    child: IconButton(
                      onPressed: () => removeNote(index),
                      icon: const Icon(Icons.delete, color: Colors.red),
                         ),
                  ),
                  ],
                ),
              ),
          );
        },

    ),
      floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.yellow,
          onPressed: openNoteScreen,
          tooltip: 'Add New Note',
         child: const Icon(Icons.add),
         ),

     );
    }
}

class NoteEditPage extends StatefulWidget {
  final Note? note;
  const NoteEditPage({super.key, this.note});

  @override
  State<NoteEditPage> createState() => _NoteEditPageState();
}

class _NoteEditPageState extends State<NoteEditPage> {
   late TextEditingController _titleController;
   late TextEditingController _contentController;

  @override

  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController = TextEditingController(text: widget.note?.content ?? '');
  }

  void _saveNote() {
  // var mobile =_titleController.clear();
    if (_titleController.text.isEmpty) return;
    final resultNote = Note(

      id: widget.note?.id ?? DateTime.now().toString(),
      title: _titleController.text,
      content: _contentController.text,
      createdAt: widget.note?.createdAt ?? DateTime.now().millisecondsSinceEpoch,

    );
    Navigator.pop(context, resultNote);
  }


  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.note == null ? 'Add Note':'Edit Note'),
      ),
      body: Padding(
          padding: const EdgeInsets.all(10),
        child: Column(
          children : [
                 TextField(
              controller: _titleController,
              decoration: const InputDecoration(hintText: 'Title'),
                  style: const TextStyle(fontWeight: FontWeight.bold),
             ),
               const SizedBox(height: 10),
            TextField(
              controller :  _contentController,
                  minLines : 1,
                  maxLines : 4,
                  keyboardType : TextInputType.multiline,
                  decoration: InputDecoration(
                    hintText : 'Enter up to the 4 lines...',
                  ),
                ),
                 const SizedBox(height : 100),
                 Tooltip(
              message:"Save Content",
               child: ElevatedButton(
                onPressed: _saveNote,
                   child: const Text('SAVE', style: TextStyle(fontSize: 20)),
                ),
            ),
             ],
          ),
      ),
    );
  }
}