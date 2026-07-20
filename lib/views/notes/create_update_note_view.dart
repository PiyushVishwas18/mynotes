import 'package:flutter/material.dart';
import '../../services/cloud/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CreateUpdateNoteView extends StatefulWidget {
  final DocumentSnapshot? note;

  const CreateUpdateNoteView({super.key, this.note});

  @override
  State<CreateUpdateNoteView> createState() => _CreateUpdateNoteViewState();
}

class _CreateUpdateNoteViewState extends State<CreateUpdateNoteView> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final FirestoreService firestoreService = FirestoreService();
  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      final data = widget.note!.data() as Map<String, dynamic>;

      titleController.text = data['title'];
      contentController.text = data['content'];
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Note"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              final title = titleController.text.trim();
              final content = contentController.text.trim();

              if (title.isEmpty || content.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill all fields')),
                );
                return;
              }

              try {
                if (widget.note == null) {
                  // Create a new note
                  await firestoreService.createNote(
                    title: title,
                    content: content,
                  );
                } else {
                  // Update the existing note
                  await firestoreService.updateNote(
                    documentId: widget.note!.id,
                    title: title,
                    content: content,
                  );
                }

                if (!mounted) return;

                Navigator.pop(context);
              } catch (e) {
                if (!mounted) return;

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(e.toString())));
              }
            },
            icon: const Icon(Icons.check),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: "Title",
                  hintText: "Enter your Title",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                maxLines: 1,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TextField(
                  controller: contentController,
                  decoration: InputDecoration(
                    labelText: "Content",
                    hintText: "Start writing your note...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  expands: true,
                  maxLines: null,
                  minLines: null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
