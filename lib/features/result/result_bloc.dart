import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/api/mock_api.dart';
import 'package:my_flutter_app/features/result/result_event.dart';
import 'package:my_flutter_app/features/result/result_state.dart';

class ResultBloc extends Bloc<ResultEvent, ResultState> {
  final MockApi _api = MockApi();

  ResultBloc() : super(const ResultState()) {
    on<ResultGenerateRequested>(_onGenerateRequested);
    on<ResultRetryRequested>(_onRetryRequested);
  }

  Future<void> _onGenerateRequested(
    ResultGenerateRequested event,
    Emitter<ResultState> emit,
  ) async {
    emit(state.copyWith(
      status: ResultStatus.loading,
      prompt: event.prompt,
      errorMessage: null,
    ));

    try {
      final imageUrl = await _api.generate(event.prompt);
      emit(state.copyWith(
        status: ResultStatus.success,
        imageUrl: imageUrl,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: ResultStatus.error,
        errorMessage: e.toString().replaceAll('Exception: ', ''),
      ));
    }
  }

  Future<void> _onRetryRequested(
    ResultRetryRequested event,
    Emitter<ResultState> emit,
  ) async {
    add(ResultGenerateRequested(event.prompt));
  }
}

