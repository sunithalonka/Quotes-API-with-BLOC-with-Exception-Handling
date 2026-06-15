import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotesapiwithbloc/api_helper.dart';
import 'package:quotesapiwithbloc/app_exception.dart';
import 'package:quotesapiwithbloc/bloc/quotes_events.dart';
import 'package:quotesapiwithbloc/bloc/quotes_states.dart';
import 'package:quotesapiwithbloc/quotes_model.dart';

class QuotesBloc extends Bloc<QuotesEvents,QuotesStates>{
  ApiHelper apiHelper;
  
  QuotesBloc({required this.apiHelper}):super(QuotesInitialState()){
    
    on<FetchQuotesEvent>((event,emit)async{
      emit (QuotesLoadingState());
    try{
      var resMap = await apiHelper.getApi(url: 'https://dummyjson.com/quotes');
      if(resMap!=null){
        var mData = QuotesModel.fromJson(resMap);
        emit(QuotesLoadedState(quotesModel: mData));
      }
    }catch (e){
      emit(QuotesErrorState(errorMsg: (e as AppException).toErrorMsg()));
    }
    });
  }
}