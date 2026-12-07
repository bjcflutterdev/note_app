import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:note_app/features/notes/models/note_model.dart';
import 'package:note_app/features/notes/presentation/pages/note_edit_page.dart';
import 'package:note_app/features/notes/presentation/providers/note_filter_provider.dart';
import 'package:note_app/features/notes/presentation/providers/note_provider.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_dropdown_button.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_show_delete.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_textfield.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final searchCtrl = TextEditingController();

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final noteAsync = ref.watch(noteProvider);
    final filter = ref.watch(notefilterProvider);

    final notes = noteAsync.value ?? [];

    final categories = notes
        .map((note) => note.category)
        .whereType<String>()
        .where((category) => category.isNotEmpty)
        .toSet()
        .toList();

    final selectedCategory = categories.contains(filter.category)
        ? filter.category
        : null;
    return Scaffold(
      appBar: AppBar(title: CustomText(text: 'Home Page')),
      body: SafeArea(
        child: Column(
          children: [
            CustomTextfield(
              controller: searchCtrl,
              labelText: 'search.....',
              prefixIcon: Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: () {
                  searchCtrl.clear();
                  ref.read(notefilterProvider.notifier).clear();
                },
                icon: Icon(Icons.clear),
              ),
              onChange: (value) {
                ref.read(notefilterProvider.notifier).search(value);
              },
            ),

            Row(
              children: [
                Expanded(
                  child: CustomDropdownButton<bool?>(
                    value: filter.completed,
                    items: [
                      DropdownMenuItem(
                        value: null,
                        child: CustomText(text: 'All'),
                      ),

                      DropdownMenuItem(
                        value: true,
                        child: CustomText(text: 'Completed'),
                      ),
                      DropdownMenuItem(
                        value: false,
                        child: CustomText(text: 'Pending'),
                      ),
                    ],
                    onChange: (value) {
                      ref.read(notefilterProvider.notifier).completed(value);
                    },
                    isExpended: true,
                  ),
                ),

                Expanded(
                  child: CustomDropdownButton<NoteSortType>(
                    value: filter.sort,
                    items: [
                      DropdownMenuItem(
                        value: NoteSortType.newest,
                        child: CustomText(text: 'Newest'),
                      ),
                      DropdownMenuItem(
                        value: NoteSortType.oldest,
                        child: CustomText(text: 'oldest'),
                      ),
                      DropdownMenuItem(
                        value: NoteSortType.title,
                        child: CustomText(text: ' title A-Z'),
                      ),
                      DropdownMenuItem(
                        value: NoteSortType.priority,
                        child: CustomText(text: 'priority'),
                      ),
                    ],
                    onChange: (value) {
                      if (value == null) return;

                      ref.read(notefilterProvider.notifier).sort(value);
                    },
                    isExpended: true,
                  ),
                ),

                Expanded(
                  child: CustomDropdownButton<String>(
                    value: selectedCategory,
                    items: [
                      DropdownMenuItem(
                        value: null,
                        child: CustomText(text: 'All'),
                      ),

                      ...categories.map(
                        (categories) => DropdownMenuItem(
                          value: categories,
                          child: CustomText(text: categories),
                        ),
                      ),
                    ],
                    onChange: (value) {
                      ref.read(notefilterProvider.notifier).category(value);
                    },
                    isExpended: true,
                  ),
                ),
              ],
            ),

            Expanded(
              child: noteAsync.when(
                data: (data) {
                  if (data.isEmpty) {
                    return Center(child: CustomText(text: 'No Note yet'));
                  }

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final note = data[index];

                      final isOverDue =
                          note.dueDate != null &&
                          note.dueDate!.isBefore(DateTime.now()) &&
                          !note.isDone;
                      return Card(
                        elevation: 15,
                        child: ListTile(
                          leading: Checkbox.adaptive(
                            value: note.isDone,
                            onChanged: (value) {
                              if (value == null) return;
                              ref
                                  .read(noteProvider.notifier)
                                  .updateNote(note.copyWith(isDone: value));
                            },
                          ),
                          title: Text(
                            note.title,
                            style: TextStyle(
                              decoration: note.isDone
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomText(
                                text: 'description: ${note.description}',
                              ),
                              CustomText(text: 'category: ${note.category}'),

                              CustomText(
                                text:
                                    'created: ${DateFormat('dd MMM yyyy').format(note.createdAt)}',
                              ),

                              if (note.dueDate != null)
                                CustomText(
                                  text:
                                      'Due: ${DateFormat('dd MMM yyyy, h:mm a').format(note.dueDate!)}',
                                ),

                              if (isOverDue)
                                CustomText(color: Colors.red, text: 'Overdue'),

                              CustomText(text: 'priority:${note.priority}'),
                            ],
                          ),

                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PopupMenuButton<String>(
                                onSelected: (value) async {
                                  if (value == 'Edit') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            NoteEditPage(notedata: note),
                                      ),
                                    );
                                  } else if (value == 'delete') {
                                    final delete = await showdeleteDiolog(
                                      context,
                                    );

                                    if (delete == true) {
                                      await ref
                                          .read(noteProvider.notifier)
                                          .deleteNote(note.id);
                                    }
                                  }
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: 'Edit',
                                    child: CustomText(text: 'Edit'),
                                  ),

                                  PopupMenuItem(
                                    value: 'delete',
                                    child: CustomText(text: 'delete'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                error: (error, stackTrace) =>
                    Center(child: CustomText(text: error.toString())),
                loading: () =>
                    Center(child: CircularProgressIndicator.adaptive()),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => NoteEditPage()),
          );
        },
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
    );
  }
}
