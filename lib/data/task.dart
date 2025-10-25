import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

class Task extends Equatable{
  final int? id;
  final String? title;
  final String? note;
  final String?time;
  final DateTime? date;
  final IconData? icons;
  final bool? isCompleted;

  Task({this.id,this.title,this.note,this.time,this.date,this.icons,this.isCompleted=false});

  @override
  // TODO: implement props
  List<Object?> get props => [
    id,
    title,
    note,
    time,
    date,
    icons,
    isCompleted,
  ];

} 