import 'package:flutter/material.dart';

import 'data/matkul.dart';
import 'data/tugas.dart';
import 'pages/detail_matkul_page.dart';
import 'pages/form_tugas_page.dart';
import 'pages/halaman_error.dart';
import 'pages/home_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String detail = '/detail';
  static const String form = '/form';

  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const HomePage(),
        );
      case detail:
        final argsDetail = settings.arguments;
        if (argsDetail is Matkul) {
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => DetailMatkulPage(matkul: argsDetail),
          );
        }
        return _halamanError<dynamic>(
          settings,
          'Argumen untuk ${settings.name} harus Matkul',
        );
      case form:
        final argsForm = settings.arguments;
        if (argsForm is Matkul) {
          // Tipe route harus sama dengan tipe hasil pop agar pushNamed<Tugas> tidak gagal cast.
          return MaterialPageRoute<Tugas>(
            settings: settings,
            builder: (_) => FormTugasPage(matkul: argsForm),
          );
        }
        return _halamanError<Tugas>(
          settings,
          'Argumen untuk ${settings.name} harus Matkul',
        );
      default:
        return _halamanError<dynamic>(
          settings,
          'Halaman ${settings.name} tidak ditemukan',
        );
    }
  }

  static Route<T> _halamanError<T>(RouteSettings settings, String pesan) {
    return MaterialPageRoute<T>(
      settings: settings,
      builder: (_) => HalamanError(pesan: pesan),
    );
  }
}
