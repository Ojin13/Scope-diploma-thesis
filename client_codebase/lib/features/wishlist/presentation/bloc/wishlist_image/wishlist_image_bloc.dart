import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_data.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_key.dart';
import 'package:scope_core/utils/result.dart';

part 'wishlist_image_bloc.freezed.dart';
part 'wishlist_image_bloc_event.dart';
part 'wishlist_image_bloc_state.dart';

// one bloc per image, resolves on creation so disk-cached images skip the flash
@injectable
class WishlistImageBloc
    extends Bloc<WishlistImageBlocEvent, WishlistImageBlocState> {
  WishlistImageBloc({required ImageCacheRepository imageCacheRepository})
    : _imageCacheRepository = imageCacheRepository,
      super(const WishlistImageBlocState()) {
    on<WishlistImageBlocEvent>(
      (event, emit) => event.map(loadImage: (e) => _onLoadImage(e, emit)),
    );
  }

  final ImageCacheRepository _imageCacheRepository;

  Future<void> _onLoadImage(
    _LoadImageEvent event,
    Emitter<WishlistImageBlocState> emit,
  ) async {
    emit(state.copyWith(status: WishlistImageStatus.loading));

    final result = await _imageCacheRepository.getImage(
      ImageKey.wishlistItem(event.itemId, event.filename),
    );

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            status: WishlistImageStatus.loaded,
            data: value,
          ),
        );
      case Failure():
        emit(state.copyWith(status: WishlistImageStatus.error, data: null));
    }
  }
}
