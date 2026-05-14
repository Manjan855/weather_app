import 'package:equatable/equatable.dart';

abstract class Failures extends Equatable {
  final String message;
const  Failures({required this.message});
@override
List<Object>  get props => [message];
}
 class ServerFailures extends Failures {
 const ServerFailures({required super.message});

 }
  class CacheFailures extends Failures {
  const CacheFailures({required super.message});

  }
  class LocationFailures extends Failures{
 const LocationFailures({required super.message});

  }