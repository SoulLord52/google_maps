import 'package:bloc/bloc.dart';
import '../service/ApiService.dart';
import 'HomeState.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitialState());

  Future<void> searchCity({required String input}) async {
    emit(HomeLoadingState());
    try {
      final city = await ApiService.searchCity(cityName: input);
      if (city.data.isEmpty) {
        emit(HomeErrorState("This country don't exist"));
      } else {
        emit(HomeLoadedState(city: city));
      }
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}