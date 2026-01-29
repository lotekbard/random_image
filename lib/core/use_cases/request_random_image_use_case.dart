import 'package:aurora/core/data/remote/random_image/model/random_image_dto.dart';
import 'package:aurora/core/data/remote/random_image/repository/remote_random_image_data_source.dart';
import 'package:aurora/core/data/result.dart';
import 'package:injectable/injectable.dart';

@injectable
class RequestRandomImageUseCase {
  const RequestRandomImageUseCase(this._remoteRepository);

  final RemoteRandomImageDataSource _remoteRepository;

  Future<Result<RandomImageDto>> call() async =>
      await _remoteRepository.getRandomImage();
}
