import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'favourite_event.dart';
part 'favourite_state.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  FavouriteBloc() : super(FavouriteInitial()) {
    on<ToggleFavoriteEvent>(_ontoggleFavoriteEvent);
  }

  void _ontoggleFavoriteEvent(ToggleFavoriteEvent event, Emitter<FavouriteState> emit) {
    try {
      emit(FavouriteToggledSuccess(isFavorite: event.isFavorite));
    } catch (e) {
      emit(FavouriteFailure(message: e.toString()));
    }
  }
}
