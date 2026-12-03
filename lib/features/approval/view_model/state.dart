import 'package:ishaar/model/erorr/response_api_error.dart';

abstract class StateApproval {}

class InitStateApproval extends StateApproval {}

class LoadingStateApproval extends StateApproval {}

class SuccessStateApproval extends StateApproval {}

class ErrorStateApproval extends StateApproval {
  final ResponseApiError responseApiError;
  ErrorStateApproval({required this.responseApiError});
}

/* ---------------------------------------------------------- */

class ApproveLoadingStateApproval extends StateApproval {
  final String id;
  ApproveLoadingStateApproval({required this.id});
}

class ApproveSuccessStateApproval extends StateApproval {
  final String message;
  ApproveSuccessStateApproval({required this.message});
}

class ApproveErrorStateApproval extends StateApproval {
  final ResponseApiError responseApiError;
  ApproveErrorStateApproval({required this.responseApiError});
}

/* ---------------------------------------------------------- */

class RejectLoadingStateApproval extends StateApproval {
  final String id;
  RejectLoadingStateApproval({required this.id});
}

class RejectSuccessStateApproval extends StateApproval {
  final String message;
  RejectSuccessStateApproval({required this.message});
}

class RejectErrorStateApproval extends StateApproval {
  final ResponseApiError responseApiError;
  RejectErrorStateApproval({required this.responseApiError});
}
