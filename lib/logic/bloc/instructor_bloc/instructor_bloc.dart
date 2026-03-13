import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyecto_guia_4/data/repositorios/instructor_repository.dart';
import 'package:proyecto_guia_4/logic/bloc/instructor_bloc/instructor_event.dart';
import 'package:proyecto_guia_4/logic/bloc/instructor_bloc/instructor_state.dart';

class InstructorBloc extends Bloc<InstructorEvent, InstructorState> {
  final InstructorRepository repository;

  InstructorBloc(this.repository) : super(InstructorInitial()) {
    on<LoadInstructores>(_onLoadInstructores);
    on<AddInstructor>(_onAddInstructor);
    on<UpdateInstructor>(_onUpdateInstructor);
    on<DeleteInstructor>(_onDeleteInstructor);
  }

  Future<void> _onLoadInstructores(
    LoadInstructores event,
    Emitter<InstructorState> emit,
  ) async {
    emit(InstructorLoading());
    try {
      final instructors = await repository.getAll();
      emit(InstructorLoaded(instructors));
    } catch (e) {
      emit(InstructorError(e.toString()));
    }
  }

  Future<void> _onAddInstructor(
    AddInstructor event,
    Emitter<InstructorState> emit,
  ) async {
    try {
      await repository.add(event.instructor);
      // Recargar la lista después de agregar
      final instructors = await repository.getAll();
      emit(InstructorLoaded(instructors));
    } catch (e) {
      emit(InstructorError(e.toString()));
    }
  }

  Future<void> _onUpdateInstructor(
    UpdateInstructor event,
    Emitter<InstructorState> emit,
  ) async {
    try {
      await repository.update(event.instructor);
      // Recargar la lista después de actualizar
      final instructors = await repository.getAll();
      emit(InstructorLoaded(instructors));
    } catch (e) {
      emit(InstructorError(e.toString()));
    }
  }

  Future<void> _onDeleteInstructor(
    DeleteInstructor event,
    Emitter<InstructorState> emit,
  ) async {
    try {
      await repository.delete(event.id);
      // Recargar la lista después de eliminar
      final instructors = await repository.getAll();
      emit(InstructorLoaded(instructors));
    } catch (e) {
      emit(InstructorError(e.toString()));
    }
  }
}

