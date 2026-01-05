import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/Local/helper/db_helper.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState>{
  DBHelper dbHelper;
  ExpenseBloc({required this.dbHelper}) : super(ExpenseInitialState()){

    on<AddExpenseEvent>((event, emit) async {

      emit(ExpenseLoadingState());

      bool isAdd = await dbHelper.addExpense(newExpense: event.newExp);

      if(isAdd){
        var allExp = await dbHelper.getAllExpenses();
        emit(ExpenseLodedState(allExp: allExp));
      } else {
        emit(ExpenseErrorState(errorMsg: "Somthing went wrong"));
      }

    });

    on<FetchInitialExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());

      var allExp = await dbHelper.getAllExpenses();
      emit(ExpenseLodedState(allExp: allExp));

    });


  }
}