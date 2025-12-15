import 'package:equatable/equatable.dart';
import 'package:task/form/model/person_details.dart';



abstract class PersonsEvent extends Equatable {
  List<Object?> get props => [];
}

class PersonLoad extends PersonsEvent {}

class AddPerson extends PersonsEvent {
  final PersonDetails personDetails;

  AddPerson({required this.personDetails});

  @override
  List<Object?> get props => [personDetails];
}

class DeletePerson extends PersonsEvent {
  final int id;

  DeletePerson({required this.id});

  @override
  List<Object?> get props => [id];
}

class UpdatePerson extends PersonsEvent {
  final PersonDetails personDetails;

  UpdatePerson({required this.personDetails});

  @override
  List<Object?> get props => [personDetails];
}

class NotificationReceivedEvent extends PersonsEvent {
  final String message;
  NotificationReceivedEvent(this.message);
}
