import 'package:equatable/equatable.dart';

abstract class ResultEvent extends Equatable {
  const ResultEvent();

  @override
  List<Object?> get props => [];
}

class ResultGenerateRequested extends ResultEvent {
  final String prompt;

  const ResultGenerateRequested(this.prompt);

  @override
  List<Object?> get props => [prompt];
}

class ResultRetryRequested extends ResultEvent {
  final String prompt;

  const ResultRetryRequested(this.prompt);

  @override
  List<Object?> get props => [prompt];
}

