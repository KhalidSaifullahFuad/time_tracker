import 'package:flutter/material.dart';

class Tag {
  final String label;
  const Tag({required this.label});
}

class Task {
  final String id;
  final String title;
  final String projectName;
  final List<Tag> tags;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final bool isActive;
  final String? description;

  const Task({
    required this.id,
    required this.title,
    required this.projectName,
    this.tags = const [],
    this.startTime,
    this.endTime,
    this.isActive = false,
    this.description,
  });

  String get timeRange {
    String fmt(TimeOfDay t) =>
        '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    if (startTime == null) return '';
    if (endTime == null) return fmt(startTime!);
    return '${fmt(startTime!)} – ${fmt(endTime!)}';
  }
}

final List<Task> sampleTasks = [
  const Task(
    id: '1',
    title: 'Layouts for Responsive Webpage',
    projectName: 'Retrospective',
    tags: [Tag(label: 'Interface'), Tag(label: 'Digital')],
    startTime: TimeOfDay(hour: 13, minute: 16),
    endTime: TimeOfDay(hour: 13, minute: 50),
  ),
  const Task(
    id: '2',
    title: 'Prototyping New Landing',
    projectName: 'Health Club',
    tags: [Tag(label: 'Product Design'), Tag(label: 'Health Club')],
    startTime: TimeOfDay(hour: 9, minute: 0),
    endTime: TimeOfDay(hour: 10, minute: 34),
    isActive: true,
    description:
        'Discover how Service Design can be a level of transformation for organizations and orders.',
  ),
  const Task(
    id: '3',
    title: 'Check Analytics',
    projectName: 'Authentication Service',
    tags: [Tag(label: 'Authentication Service')],
    startTime: TimeOfDay(hour: 11, minute: 0),
    endTime: TimeOfDay(hour: 11, minute: 30),
  ),
];
