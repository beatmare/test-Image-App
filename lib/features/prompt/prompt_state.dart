import 'package:equatable/equatable.dart';

class PromptState extends Equatable {
  final String text;
  final bool isValid;

  const PromptState({
    this.text = '',
    this.isValid = false,
  });

  PromptState copyWith({
    String? text,
    bool? isValid,
  }) {
    return PromptState(
      text: text ?? this.text,
      isValid: isValid ?? this.isValid,
    );
  }

  @override
  List<Object?> get props => [text, isValid];
}

