import '../../../../data/Local/Model/expence_model.dart';

abstract class ExpenseState{}

class ExpenseInitialState extends ExpenseState{}
class ExpenseLoadingState extends ExpenseState{}
class ExpenseLodedState extends ExpenseState{
  List<ExpenseModel> allExp;
  ExpenseLodedState({required this.allExp});
}
class ExpenseErrorState extends ExpenseState{
  String errorMsg;
  ExpenseErrorState({required this.errorMsg});
}