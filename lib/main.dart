// import 'package:flutter/material.dart';
//
// void main(){
//   runApp(MyApp());
// }
//
// class Note{
//   final String id;
//   String title;
//   String content;
//   final DateTime createdAt;
//
//   Note({
//     required this.id,
//     required this.title,
//     required this.content,
//     required this.createdAt,
//
// });
// }
//
// class MyApp extends StatelessWidget{
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context){
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Notes',
//       home: NotesHomePage(),
//     );
//   }
// }
//
// class NotesHomePage extends StatefulWidget {
//   const NotesHomePage({super.key});
//
//   @override
// State <NotesHomePage>  createState() => _NotesHomePageState();
// }
//
// class _NotesHomePageState extends  State<NotesHomePage>{
//   List <Note> notes = [];
//
//   void addNote (Note note)
//   {
//     setState(() {
//       notes.add(note);
//     });
//   }
//
//   void removeNote (int index){
//     setState(() {
//       notes.remove(index);
//     });
//   }
//   void editNote(int index) async {
//     final Note? updatedNote = await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => NoteEditPage(note: notes[index]), // Pass current note
//       ),
//     );
//
//     if (updatedNote != null) {
//       setState(() {
//         notes[index] = updatedNote;
//       });
//     }
//   }
//   void openNoteScreen() async {
//     final Note? newNote = await Navigator.push(
//        context,
//         MaterialPageRoute(
//          builder: (_) => const NoteEditPage(),
//        ),
//     );
//
//     if (newNote != null) {
//       addNote(newNote);
//     }
//   }
//
//   @override
//   Widget build (BuildContext context){
//   return Scaffold(
//     appBar: AppBar(
//       backgroundColor: Colors.amberAccent,
//       title: const Text('Notes', style: TextStyle(fontWeight: FontWeight.w800),),
//     ),
//     body: Center(
//       child: ListView .builder(
//         itemCount: notes.length,
//         itemBuilder: (context,index){
//           return ListTile(
//             tileColor : Colors.grey,
//             title:  Text(notes[index].title),
//             subtitle: Text(notes[index].content),
//             trailing: Row(
//               mainAxisSize: MainAxisSize.min,
//              children : [
//               IconButton(onPressed : () => removeNote(index),
//                 icon: const Icon(Icons.delete , color : Colors.red),
//             ),
//                 IconButton(onPressed : () => editNote(index),
//                   icon: const Icon(Icons.edit, color : Colors.green),
//
//           ),
//           ],
//             ),
//           );
//         },
//       ),
//     ),
//       floatingActionButton : FloatingActionButton(
//         backgroundColor: Colors.yellow,
//         onPressed: openNoteScreen,
//         tooltip: 'Add New Note',
//         child : const Icon(Icons.add),),
//
//   );
//
//   }
// }
//
//
// class NoteEditPage  extends StatefulWidget {
//   const NoteEditPage({super.key});
//
//   @override
//   State<NoteEditPage> createState() => _NoteEditPageState();
// }
//
// class _NoteEditPageState extends  State<NoteEditPage>{
//   final  _titleController = TextEditingController();
//   final  _contentController = TextEditingController();
//
//   void _saveNote(){
//
//     if (_titleController.text.isEmpty)  return;
//
//     final newNote = Note(
//       id :  DateTime.now().toString(),
//       title : _titleController.text,
//       content : _contentController.text,
//       createdAt : DateTime.now(),
//     );
//     Navigator.pop(context , newNote);
//   }
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       appBar : AppBar(
//         title : const Text('Add Notes'),
//       ),
//       body: Padding(
//         padding : const EdgeInsets.all(10),
//         child : Column(
//           children : [
//             TextField(
//               controller :  _titleController,
//               decoration: const InputDecoration(hintText: 'Title'),
//               style : TextStyle(fontWeight : FontWeight.bold),
//
//             ),
//             const SizedBox (height: 10),
//
//           TextField(
//         controller : _contentController,
//             decoration: const InputDecoration(hintText: 'Start typing...'),
//           ),
//             const SizedBox (height: 100),
//        ElevatedButton(
//          onPressed : _saveNote , child: const Text('SAVE', style: TextStyle(fontSize: 20)),
//
//        )
//           ]
//         )
//       )
//     );
//   }
//
// }
//
//
//
