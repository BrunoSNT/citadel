// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tech_project.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TechProject _$TechProjectFromJson(Map<String, dynamic> json) => TechProject(
      id: json['id'] as String,
      name: json['name'] as String,
      totalPoints: (json['totalPoints'] as num).toInt(),
      iconName: json['iconName'] as String,
      prerequisites: (json['prerequisites'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TechProjectToJson(TechProject instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'totalPoints': instance.totalPoints,
      'iconName': instance.iconName,
      'prerequisites': instance.prerequisites,
    };
