import 'package:aurora/core/data/remote/api_config.dart';
import 'package:aurora/core/data/remote/api_provider.dart';
import 'package:aurora/core/data/remote/random_image/model/random_image_dto.dart';
import 'package:aurora/core/data/remote/random_image/repository/remote_random_image_data_source.dart';
import 'package:aurora/core/data/remote/repository_error_method.dart';
import 'package:aurora/core/data/result.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: RemoteRandomImageDataSource)
class RemoteRandomImageRepository implements RemoteRandomImageDataSource {
  RemoteRandomImageRepository(ApiConfig apiConfig)
    : _apiProvider = ApiProvider(apiConfig.dio);

  final ApiProvider _apiProvider;

  @override
  Future<Result<RandomImageDto>> getRandomImage() async {
    final request = _apiProvider.getRandomImage();
    return runWithErrorHandling(request);
  }
}
