import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/features/prompt/prompt_event.dart';
import 'package:my_flutter_app/features/prompt/prompt_state.dart';

class PromptBloc extends Bloc<PromptEvent, PromptState> {
  PromptBloc() : super(const PromptState()) {
    on<PromptTextChanged>(_onTextChanged);
    on<PromptGeneratePressed>(_onGeneratePressed);
    on<PromptCleared>(_onCleared);
  }

  void _onTextChanged(PromptTextChanged event, Emitter<PromptState> emit) {
    emit(state.copyWith(
      text: event.text,
      isValid: event.text.trim().isNotEmpty,
    ));
  }

  void _onGeneratePressed(PromptGeneratePressed event, Emitter<PromptState> emit) {
  }

  void _onCleared(PromptCleared event, Emitter<PromptState> emit) {
    emit(const PromptState());
  }
}

