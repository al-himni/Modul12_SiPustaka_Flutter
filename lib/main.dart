import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'services/api_service.dart';

import 'cubits/auth_cubit.dart';
import 'cubits/book_cubit.dart';
import 'cubits/loan_cubit.dart';

import 'pages/auth_gate.dart';

void main() {
  final apiService = ApiService();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(apiService)..checkSession()),
        BlocProvider(create: (_) => BookCubit(apiService)),
        BlocProvider(create: (_) => LoanCubit(apiService)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SiPustaka',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const AuthGate(),
    );
  }
}
