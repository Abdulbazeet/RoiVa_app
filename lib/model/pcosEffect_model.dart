// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';

class PcosEffectModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color containerColor;
  PcosEffectModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.containerColor,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'subtitle': subtitle,
      'icon': icon.codePoint,
      'iconColor': iconColor.value,
      'containerColor': containerColor.value,
    };
  }

  factory PcosEffectModel.fromMap(Map<String, dynamic> map) {
    final icon = map['icon'];
    final iconColor = map['iconColor'];
    final containerColor = map['containerColor'];
    return PcosEffectModel(
      title: map['title'] as String,
      subtitle: map['subtitle'] as String,
      icon: icon is IconData
          ? icon
          : IconData(icon as int, fontFamily: 'MaterialIcons'),
      iconColor: iconColor is Color ? iconColor : Color(iconColor as int),
      containerColor: containerColor is Color
          ? containerColor
          : Color(containerColor as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory PcosEffectModel.fromJson(String source) =>
      PcosEffectModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
