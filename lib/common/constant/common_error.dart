import 'package:portfolio/common/constant/common_state.dart';

class CommonError extends CommonState {
  const CommonError({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
