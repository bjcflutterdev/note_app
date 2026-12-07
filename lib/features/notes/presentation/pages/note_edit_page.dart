import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:note_app/core/database/note_app_database.dart';
import 'package:note_app/features/notes/data/tables/note_table.dart';
import 'package:note_app/features/notes/presentation/providers/date_time_provider.dart';

import 'package:note_app/features/notes/presentation/providers/note_provider.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_date_time.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_dropdown_button.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_textfield.dart';

class NoteEditPage extends ConsumerStatefulWidget {
  const NoteEditPage({super.key, this.notedata});

  final NoteData? notedata;

  bool get isEditing => notedata != null;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _NoteEditPageState();
}

class _NoteEditPageState extends ConsumerState<NoteEditPage> {
  final _formkey = GlobalKey<FormState>();

  late final TextEditingController titleCtrl;
  late final TextEditingController descriptionCtrl;
  late final TextEditingController categoryCtrl;
  NotePriority priority = NotePriority.low;

  @override
  void initState() {
    super.initState();
    final note = widget.notedata;

    titleCtrl = TextEditingController(text: note?.title ?? '');
    descriptionCtrl = TextEditingController(text: note?.description ?? '');
    categoryCtrl = TextEditingController(text: note?.category ?? '');

    priority = note?.priority ?? NotePriority.low;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final date = note?.dueDate ?? DateTime.now();

      ref.read(datetimeProvider.notifier).updateDate(date);
    });
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    descriptionCtrl.dispose();
    categoryCtrl.dispose();
    super.dispose();
  }

  Future<void> saveNote() async {
    if (!(_formkey.currentState?.validate() ?? false)) return;

    final notifier = ref.read(noteProvider.notifier);
    final selectedDate = ref.read(datetimeProvider);

    try {
      if (widget.isEditing) {
        await notifier.updateNote(
          widget.notedata!.copyWith(
            title: titleCtrl.text.trim(),
            description: Value(descriptionCtrl.text.trim()),
            category: Value(categoryCtrl.text.trim()),
            dueDate: Value(selectedDate),
            createdAt: widget.notedata!.createdAt,
            priority: priority,
          ),
        );
      } else {
        await notifier.addNote(
          title: titleCtrl.text.trim(),
          description: descriptionCtrl.text.trim(),
          category: categoryCtrl.text.trim(),
          dueDate: selectedDate,
          priority: priority,
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: CustomText(
            text: widget.isEditing
                ? ' Note updated successfully'
                : 'Note created successfully',
          ),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: CustomText(text: 'operation failed:$e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedDate = ref.watch(datetimeProvider);
    return Scaffold(
      appBar: AppBar(
        title: CustomText(text: widget.isEditing ? 'Edit Note' : 'Add Note'),
      ),
      body: SafeArea(
        child: Form(
          key: _formkey,
          child: ListView(
            children: [
              CustomTextfield(
                controller: titleCtrl,
                labelText: 'Title',
                validate: (p0) {
                  if (p0 == null || p0.trim().isEmpty) {
                    return 'Title cannot be Empty';
                  }
                  return null;
                },
              ),

              CustomTextfield(
                maxLine: 3,

                controller: descriptionCtrl,
                labelText: 'Description',
                validate: (p0) {
                  if (p0 == null || p0.trim().isEmpty) {
                    return 'Description cannot be Empty';
                  }
                  return null;
                },
              ),

              CustomTextfield(
                controller: categoryCtrl,
                labelText: 'category',
                validate: (p0) {
                  if (p0 == null || p0.trim().isEmpty) {
                    return 'category cannot be Empty';
                  }
                  return null;
                },
              ),

              CustomDateTime(
                title: 'Due Date',
                icons: Icons.calendar_today,
                value: DateFormat('dd MMM').format(selectedDate),
                onTap: () async {
                  final today = DateUtils.dateOnly(DateTime.now());

                  final pickDate = await showDatePicker(
                    context: context,
                    firstDate: today,
                    lastDate: DateTime(2035),
                    initialDate: selectedDate.isBefore(today)
                        ? today
                        : selectedDate,
                  );

                  if (pickDate == null) return;

                  final updateDate = DateTime(
                    pickDate.year,
                    pickDate.month,
                    pickDate.day,
                    selectedDate.hour,
                    selectedDate.minute,
                  );

                  ref.read(datetimeProvider.notifier).updateDate(updateDate);
                },
              ),

              CustomDateTime(
                title: 'DueTime',
                icons: Icons.timer,
                value: DateFormat('hh: mmm a').format(selectedDate),
                onTap: () async {
                  final pickTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.fromDateTime(selectedDate),
                  );

                  if (pickTime == null) return;

                  final updateTime = DateTime(
                    selectedDate.year,
                    selectedDate.month,
                    selectedDate.day,
                    pickTime.hour,
                    pickTime.minute,
                  );

                  ref.read(datetimeProvider.notifier).updateDate(updateTime);
                },
              ),

              CustomDropdownButton<NotePriority>(
                value: priority,
                items: [
                  DropdownMenuItem(
                    value: NotePriority.low,
                    child: CustomText(text: 'Low'),
                  ),

                  DropdownMenuItem(
                    value: NotePriority.medium,
                    child: CustomText(text: 'Medium'),
                  ),
                  DropdownMenuItem(
                    value: NotePriority.high,
                    child: CustomText(text: 'High'),
                  ),
                ],
                onChange: (value) {
                  if (value == null) return;

                  setState(() {
                    priority = value;
                  });
                },
                isExpended: true,
              ),

              TextButton.icon(
                onPressed: saveNote,
                icon: Icon(widget.isEditing ? Icons.save : Icons.add),
                label: CustomText(
                  text: widget.isEditing ? 'update Note' : 'create Note',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
