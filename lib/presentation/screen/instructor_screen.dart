import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyecto_guia_4/data/models/instructor_model.dart';
import 'package:proyecto_guia_4/logic/bloc/instructor_bloc/instructor_bloc.dart';
import 'package:proyecto_guia_4/logic/bloc/instructor_bloc/instructor_event.dart';
import 'package:proyecto_guia_4/logic/bloc/instructor_bloc/instructor_state.dart';

class InstructorScreen extends StatelessWidget {
  const InstructorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulario Instructores')),
      body: BlocBuilder<InstructorBloc, InstructorState>(
        builder: (context, state) {
          if (state is InstructorLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is InstructorLoaded) {
            return ListView.builder(
              itemCount: state.instructores.length,
              itemBuilder: (context, index) {
                final instructor = state.instructores[index];
                return ListTile(
                  title: Text(instructor.nombreCompleto),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Área: ${instructor.area}'),
                      Text('Cédula: ${instructor.cedula}'),
                      Text('Celular: ${instructor.celular}'),
                    ],
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      context.read<InstructorBloc>().add(
                        DeleteInstructor(instructor.id),
                      );
                    },
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                  onTap: () {
                    _showInstructorDialog(context, instructor);
                  },
                );
              },
            );
          } else if (state is InstructorError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('No hay datos para mostrar'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showInstructorDialog(context, null),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showInstructorDialog(BuildContext context, InstructorModel? instructor) {
    final nombreController = TextEditingController(
      text: instructor?.nombreCompleto ?? '',
    );
    final cedulaController = TextEditingController(
      text: instructor?.cedula ?? '',
    );
    final areaController = TextEditingController(
      text: instructor?.area ?? '',
    );
    final celularController = TextEditingController(
      text: instructor?.celular ?? '',
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          instructor == null ? 'Agregar Instructor' : 'Editar Instructor',
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre Completo',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: cedulaController,
                decoration: const InputDecoration(
                  labelText: 'Cédula',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 10),
              TextField(
                controller: areaController,
                decoration: const InputDecoration(
                  labelText: 'Área',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: celularController,
                decoration: const InputDecoration(
                  labelText: 'Celular',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                maxLines: 1,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final newInstructor = InstructorModel(
                id: instructor?.id ?? '',
                nombreCompleto: nombreController.text.trim(),
                cedula: cedulaController.text.trim(),
                area: areaController.text.trim(),
                celular: celularController.text.trim(),
              );
              
              if (instructor == null) {
                context.read<InstructorBloc>().add(
                  AddInstructor(newInstructor),
                );
              } else {
                context.read<InstructorBloc>().add(
                  UpdateInstructor(newInstructor),
                );
              }
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
