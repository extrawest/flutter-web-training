part of 'posts_bloc.dart';

abstract class PostsEvent extends Equatable {
  const PostsEvent();

  @override
  List<Object> get props => [];
}

class PostsFetchPageEvent extends PostsEvent {
  const PostsFetchPageEvent(this.page);

  final int page;

  @override
  List<Object> get props => [page];
}
