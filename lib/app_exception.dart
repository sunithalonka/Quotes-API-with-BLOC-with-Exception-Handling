class AppException implements Exception{

  String title;
  String msg;
  AppException({required this.title,required this.msg});


 String toErrorMsg(){
    return '$title:$msg';
  }

}

class NetworkException extends AppException{
  NetworkException({required String errorMsg}):super(title: 'Network Error: ', msg: errorMsg);
}

class BadRequestException extends AppException{
  BadRequestException({required String errorMsg}):super(title: 'BadRequest:', msg: errorMsg);
}

class UnAuthorizedException extends AppException{
  UnAuthorizedException({required String errorMsg}):super(title: 'Unauthorized :', msg:  errorMsg);
}


class InvalidInputException extends AppException{
  InvalidInputException({required String errorMsg}):super(title: 'Invalid input :', msg: errorMsg);
}