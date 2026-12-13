import 'package:flutter/material.dart';

class Movie {
  final String id;
  final String title;
  final String image;
  final String description;
  final String director;
  final String releaseDate;

  Movie({
    required this.id,
    required this.title,
    required this.image,
    required this.description,
    required this.director,
    required this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      director: json['director'] ?? '',
      releaseDate: json['release_date'] ?? '',
    );
  }
}