import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotesapiwithbloc/api_helper.dart';
import 'package:quotesapiwithbloc/bloc/quotes_bloc.dart';
import 'package:quotesapiwithbloc/bloc/quotes_events.dart';
import 'package:quotesapiwithbloc/bloc/quotes_states.dart';

void main() {
  runApp(BlocProvider(create: (context)=>QuotesBloc(apiHelper: ApiHelper()),child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<QuotesBloc>().add(FetchQuotesEvent());
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Quotes'),
      ),
body: BlocBuilder<QuotesBloc,QuotesStates>(builder: (context,state){
  if(state is QuotesLoadingState){
    return Center(child: CircularProgressIndicator(),);
  }
  
  if(state is QuotesErrorState){
    return Center(child: Text(state.errorMsg.toString()),);
  }
  
  if(state is QuotesLoadedState){
    var quotes= state.quotesModel.quotes;
    return ListView.builder(
        itemCount: quotes.length,
        itemBuilder: (context,index){
          var quote = quotes[index];
          return ListTile(
            title: Text(quote.quote),
            subtitle: Text(quote.author),
          );
        });
  }
  
  
  
  return SizedBox();
}),
    );
  }
}

