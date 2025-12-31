import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lost_n_found/core/error/failures.dart';
import 'package:lost_n_found/core/usecases/app_usecase.dart';
import 'package:lost_n_found/features/batch/data/repositories/batch_repsitory.dart';
import 'package:lost_n_found/features/batch/domain/repositories/batch_repository.dart';

final deleteBatchUsecaseProvider = Provider<DeleteBatchUsecase>((ref) {
  return DeleteBatchUsecase(ref.read(batchRepositoryProvider));
});

class DeleteBatchUsecaseParams extends Equatable {
  final String batchId;

  DeleteBatchUsecaseParams({required this.batchId});
  @override
  List<Object?> get props => [batchId];
}

class DeleteBatchUsecase
    implements UsecaseWithParams<bool, DeleteBatchUsecaseParams> {
  final IBatchRepository _batchRepository;
  DeleteBatchUsecase(this._batchRepository);
  @override
  Future<Either<Failure, bool>> call(DeleteBatchUsecaseParams params) {
    return _batchRepository.deleteBatch(params.batchId);
  }
}
