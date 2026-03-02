import 'package:equatable/equatable.dart';
import '../../../../app/core/errors/failure.dart';
import '../../domain/entities/sample_entity.dart';

/// States for Sample feature
sealed class SampleState extends Equatable {
  const SampleState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class SampleInitial extends SampleState {
  const SampleInitial();
}

/// Loading state
class SampleLoading extends SampleState {
  const SampleLoading();
}

/// Success state with data
class SampleLoaded extends SampleState {

  const SampleLoaded(this.sample);
  final SampleEntity sample;

  @override
  List<Object?> get props => [sample];
}

/// Error state with failure information
class SampleError extends SampleState {

  const SampleError(this.failure);
  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
