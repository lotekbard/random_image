import 'package:aurora/core/data/remote/random_image/model/random_image_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'api_provider.g.dart';

@RestApi()
abstract class ApiProvider {
  @factoryMethod
  factory ApiProvider(Dio dio) = _ApiProvider;

  @GET('/image/')
  Future<RandomImageDto> getRandomImage();
}
