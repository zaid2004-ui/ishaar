import 'package:ishaar/model/erorr/response_api_error.dart';

abstract class StateApproval {}

class InitStateApproval extends StateApproval {}

class LoadingStateApproval extends StateApproval {}

class SuccessStateApproval extends StateApproval {}

class ErrorStateApproval extends StateApproval {
  final ResponseApiError responseApiError;
  ErrorStateApproval({required this.responseApiError});
}
