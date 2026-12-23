import 'package:portfolio/common/constant/common_state.dart';

class CommonStateSuccess<T> extends CommonState {
  const CommonStateSuccess({required this.data});

  final T data;

  @override
  List<Object?> get props => [data];
}
