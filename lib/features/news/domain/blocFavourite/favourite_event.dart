part of 'favourite_bloc.dart';

sealed class FavouriteEvent extends Equatable {
  const FavouriteEvent();

  @override
  List<Object> get props => [];
}

class ToggleFavoriteEvent extends FavouriteEvent {
  const ToggleFavoriteEvent(this.isFavorite);

  final bool isFavorite;
}

