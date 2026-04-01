// ignore_for_file: avoid_types_as_parameter_names, one_member_abstracts

import 'package:music_beats/core/utils/type_def.dart';

abstract class UseCaseWithParams<Type, Params> {
  const UseCaseWithParams();
  ResultFuture<Type> call(Params params);
}

abstract class UseCaseWithOutParams<Type> {
  const UseCaseWithOutParams();
  ResultFuture<Type> call();
}
