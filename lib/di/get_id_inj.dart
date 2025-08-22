



import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:repair_project/di/get_id_inj.config.dart';

final getIt=GetIt.instance;

@injectableInit
void defineCong() => getIt.init();
