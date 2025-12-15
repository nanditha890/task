import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:task/form/bloc/bloc/persons_event.dart';
import 'package:task/form/bloc/bloc/persons_state.dart';
import 'package:task/form/data/person_repository.dart';



class PersonsBloc extends Bloc<PersonsEvent, PersonsState> {
  final PersonRepository repository;

  PersonsBloc({required this.repository}) : super(PersonLoading()) {
    on<PersonLoad>(_loadPersons);
    on<AddPerson>(_addPerson);
    on<UpdatePerson>(_updatePerson);
    on<DeletePerson>(_deletePerson);
    on<NotificationReceivedEvent>(_onNotificationReceived);
  }

  FutureOr<void> _loadPersons(
    PersonLoad event,
    Emitter<PersonsState> emit,
  ) async {
    emit(PersonLoading());
    try {
      final persons = await repository.getAllPerson();
      emit(PersonLoaded(persons: persons));
    } catch (e) {
      emit(Error(message: e.toString()));
    }
  }

  FutureOr<void> _addPerson(AddPerson event, Emitter<PersonsState> emit) async {
    try {
      await repository.insertPerson(event.personDetails);
      final persons = await repository.getAllPerson();
      emit(PersonLoaded(persons: persons));
    } catch (e) {
      emit(Error(message: e.toString()));
    }
  }

  FutureOr<void> _updatePerson(
    UpdatePerson event,
    Emitter<PersonsState> emit,
  ) async {
    try {
      await repository.updatePerson(event.personDetails);
      final persons = await repository.getAllPerson();
      emit(PersonLoaded(persons: persons));
    } catch (e) {
      emit(Error(message: e.toString()));
    }
  }

  FutureOr<void> _deletePerson(
    DeletePerson event,
    Emitter<PersonsState> emit,
  ) async {
    try {
      // Delete the person
      await repository.deletePerson(event.id);

      // Trigger push notification
      // Note: Call the appropriate method from NotificationService
      // await NotificationService().sendNotification('Person deleted', 'Person with ID ${event.id} was deleted');

      // Reload list after deleting
      final persons = await repository.getAllPerson();

      // Emit updated list
      emit(PersonLoaded(persons: persons));
    } catch (e) {
      emit(Error(message: e.toString()));
    }
  }

  FutureOr<void> _onNotificationReceived(
    NotificationReceivedEvent event,
    Emitter<PersonsState> emit,
  ) {
    emit(PersonLoaded(persons: (state as PersonLoaded).persons));
  }
}