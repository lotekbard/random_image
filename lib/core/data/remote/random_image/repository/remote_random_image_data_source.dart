import 'package:aurora/core/data/remote/random_image/model/random_image_dto.dart';
import 'package:aurora/core/data/result.dart';

abstract class RemoteRandomImageDataSource {
  Future<Result<RandomImageDto>> getRandomImage();
}
