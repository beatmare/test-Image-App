import 'package:equatable/equatable.dart';

abstract class PromptEvent extends Equatable {
  const PromptEvent();

  @override
  List<Object?> get props => [];
}

class PromptTextChanged extends PromptEvent {
  final String text;

  const PromptTextChanged(this.text);

  @override
  List<Object?> get props => [text];
}

class PromptGeneratePressed extends PromptEvent {
  const PromptGeneratePressed();
}

class PromptCleared extends PromptEvent {
  const PromptCleared();
}

