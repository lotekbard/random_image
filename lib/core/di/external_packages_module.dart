import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';

@module
abstract class ExternalPackagesModule {
  @lazySingleton
  Connectivity get connectivity {
    return Connectivity();
  }
}
