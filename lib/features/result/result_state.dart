import 'package:equatable/equatable.dart';

enum ResultStatus {
  initial,
  loading,
  success,
  error,
}

class ResultState extends Equatable {
  final ResultStatus status;
  final String? imageUrl;
  final String? errorMessage;
  final String prompt;

  const ResultState({
    this.status = ResultStatus.initial,
    this.imageUrl,
    this.errorMessage,
    this.prompt = '',
  });

  ResultState copyWith({
    ResultStatus? status,
    String? imageUrl,
    String? errorMessage,
    String? prompt,
  }) {
    return ResultState(
      status: status ?? this.status,
      imageUrl: imageUrl ?? this.imageUrl,
      errorMessage: errorMessage ?? this.errorMessage,
      prompt: prompt ?? this.prompt,
    );
  }

  @override
  List<Object?> get props => [status, imageUrl, errorMessage, prompt];
}

