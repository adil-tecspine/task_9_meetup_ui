import 'package:flutter/material.dart';

class CompanyChoice {
  final String name;

  CompanyChoice(this.name);

  IconData get icon => name == 'Male'
      ? Icons.male
      : name == 'Female'
      ? Icons.female
      : Icons.transgender;
}
