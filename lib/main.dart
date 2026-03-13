import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyecto_guia_4/core/auth_service.dart';
import 'package:proyecto_guia_4/data/repositorios/ambiente_repository.dart';
import 'package:proyecto_guia_4/data/repositorios/instructor_repository.dart';
import 'package:proyecto_guia_4/logic/bloc/ambiente_bloc/ambiente_bloc.dart';
import 'package:proyecto_guia_4/logic/bloc/ambiente_bloc/ambiente_event.dart';
import 'package:proyecto_guia_4/logic/bloc/instructor_bloc/instructor_bloc.dart';
import 'package:proyecto_guia_4/logic/bloc/instructor_bloc/instructor_event.dart';
import 'package:proyecto_guia_4/presentation/auth/iniciar_sesion.dart';
import 'package:proyecto_guia_4/presentation/screen/home_screen_drawer.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ambiente SENA',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const AuthGate(),
    );
  }
}

// Este Widget decide si muestra el login o la App
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService.I.authStateChanges(),
      builder: (context, snapshot) {

        // Carga inicial de Firebase Auth
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Sin sesión → Login
        if (!snapshot.hasData) {
          return const IniciarSesionScreen();
        }

        // Con sesión → Providers + Blocs + Home
        return MultiRepositoryProvider(
          providers: [
            RepositoryProvider(create: (_) => AmbienteRepository()),
            RepositoryProvider(create: (_) => InstructorRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (ctx) =>
                    AmbienteBloc(ctx.read<AmbienteRepository>())
                      ..add(LoadAmbientes()),
              ),
              BlocProvider(
                create: (ctx) =>
                    InstructorBloc(ctx.read<InstructorRepository>())
                      ..add(LoadInstructores()),
              ),
            ],
            child: const HomeScreenDrawer(),
          ),
        );
      },
    );
  }
}
