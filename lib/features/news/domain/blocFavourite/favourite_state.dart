part of 'favourite_bloc.dart';

sealed class FavouriteState extends Equatable {
  const FavouriteState({this.isFavorite = false});

  final bool isFavorite;
  
  @override
  List<Object> get props => [];
}

final class FavouriteInitial extends FavouriteState {}

final class FavouriteToggledSuccess extends FavouriteState {
  const FavouriteToggledSuccess({super.isFavorite});

  List<Object> get props => [isFavorite];
}

final class FavouriteFailure extends FavouriteState {
  const FavouriteFailure({required  this.message});

  final String message;

  List<Object> get props => [message];
}