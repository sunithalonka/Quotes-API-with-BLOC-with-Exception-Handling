import 'package:quotesapiwithbloc/quotes_model.dart';

abstract class QuotesStates {}

class QuotesInitialState extends QuotesStates{}


class QuotesLoadingState extends QuotesStates{}


class QuotesLoadedState extends QuotesStates{
  QuotesModel quotesModel;
  QuotesLoadedState({required this.quotesModel});
}


class QuotesErrorState extends QuotesStates{
  String errorMsg;
  QuotesErrorState({required this.errorMsg});
}