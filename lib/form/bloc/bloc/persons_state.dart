import 'package:equatable/equatable.dart';
import 'package:task/form/model/person_details.dart';




abstract class PersonsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PersonLoading extends PersonsState {}

class PersonLoaded extends PersonsState {
  final List<PersonDetails> persons;

  PersonLoaded({required this.persons});
  @override
  List<Object?> get props => [persons];
}

class Error extends PersonsState {
  final String message;

  Error({required this.message});
  @override
  List<Object?> get props => [message];
}
