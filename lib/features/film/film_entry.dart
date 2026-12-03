import 'package:flutter/material.dart';
import 'package:aad/features/film/data/film_rolls_data.dart';
import 'package:aad/features/film/pages/film_gallery_page.dart';
import 'package:aad/features/film/pages/film_roll_page.dart';

/// Single entry point of the film archive, so the app can load all of it
/// (pages and roll data) as one deferred library.
///
/// A missing or unknown [rollId] shows the archive index.
Widget buildFilmPage([String? rollId]) {
  final roll = rollId == null ? null : FilmRollsData.byId(rollId);
  return roll == null ? const FilmGalleryPage() : FilmRollPage(roll: roll);
}
