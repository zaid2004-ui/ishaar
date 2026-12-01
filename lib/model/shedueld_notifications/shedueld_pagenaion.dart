import 'package:json_annotation/json_annotation.dart';
part 'shedueld_pagenaion.g.dart';

@JsonSerializable()
class ShedueldPagenaion {
  final int page;
  final int limit;
  final int total;
  final int totalPages;

  ShedueldPagenaion({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
  });
  bool get hasNext => page < totalPages;

  factory ShedueldPagenaion.fromJson(Map<String, dynamic> json) =>
      _$ShedueldPagenaionFromJson(json);
}
