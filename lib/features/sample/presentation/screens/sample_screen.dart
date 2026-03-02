import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/core/widgets/app_button.dart';
import '../../../../app/core/widgets/app_loader.dart';
import '../../../../app/core/widgets/app_snackbar.dart';
import '../../../../app/di/injection.dart';
import '../../../../app/theme/spacing.dart';
import '../../domain/entities/sample_entity.dart';
import '../cubit/sample_cubit.dart';
import '../cubit/sample_state.dart';

/// Sample screen demonstrating the architecture
class SampleScreen extends StatelessWidget {
  const SampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SampleCubit>()..loadSample(),
      child: const _SampleScreenContent(),
    );
  }
}

class _SampleScreenContent extends StatelessWidget {
  const _SampleScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Starter')),
      body: BlocConsumer<SampleCubit, SampleState>(
        listener: (context, state) {
          if (state is SampleError) {
            AppSnackBar.showError(context, state.failure.message);
          }
        },
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () => context.read<SampleCubit>().refresh(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppSpacing.md),
              child: SizedBox(
                height: MediaQuery.of(context).size.height - 200,
                child: _buildContent(context, state),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, SampleState state) {
    return switch (state) {
      SampleInitial() => _buildInitial(),
      SampleLoading() => _buildLoading(),
      SampleLoaded(:final sample) => _buildLoaded(context, sample),
      SampleError(:final failure) => _buildError(context, failure.message),
    };
  }

  Widget _buildInitial() {
    return const Center(
      child: Text('Pull to refresh or tap the button to load data'),
    );
  }

  Widget _buildLoading() {
    return const Center(child: AppLoader());
  }

  Widget _buildLoaded(BuildContext context, SampleEntity sample) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle,
            size: 64,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Success!', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sample.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    sample.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'ID: ${sample.id}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    'Created: ${sample.createdAt.toString().split('.')[0]}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            text: 'Reload',
            icon: Icons.refresh,
            onPressed: () => context.read<SampleCubit>().loadSample(),
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Error', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            text: 'Retry',
            icon: Icons.refresh,
            onPressed: () => context.read<SampleCubit>().loadSample(),
          ),
        ],
      ),
    );
  }
}
