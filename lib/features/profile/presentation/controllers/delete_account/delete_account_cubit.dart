import 'package:bloc/bloc.dart';
import 'package:fursan_travel_app/features/profile/domain/models/profile_data_model.dart';
import 'package:meta/meta.dart';
import '../../../domain/use_cases/get_profile_data_use_case.dart';
part 'delete_account_state.dart';

class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  final DeleteAccountUseCase _deleteAccountUseCase;

  DeleteAccountCubit(this._deleteAccountUseCase)
      : super(DeleteAccountInitial());

  Future delteAccount() async {
    final result = await _deleteAccountUseCase.call(DeleteAccountInput() );
    return result.fold((f) => emit(DeleteAccountFailure()),
        (model) => emit(DeleteAccountSuccess(model)));
  }
}
