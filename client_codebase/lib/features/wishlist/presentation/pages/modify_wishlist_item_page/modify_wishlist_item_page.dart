import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/crop_config.dart';
import 'package:scope/app/services/image_picker_service.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/wishlist/domain/usecases/dto/wishlist_item_creation_dto.dart';
import 'package:scope/features/wishlist/domain/usecases/dto/wishlist_item_modification_dto.dart';
import 'package:scope/features/wishlist/presentation/pages/modify_wishlist_item_page/bloc/wishlist_item_modification_bloc.dart';
import 'package:scope/features/wishlist/presentation/widgets/wishlist_item_image.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/connectivity_service.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

const String _nameFieldKey = 'name';
const String _descriptionFieldKey = 'description';
const String _silverPriceFieldKey = 'silverPrice';

// backend stores silver price as an int32, keep well below the cap
const int _maxSilverPrice = 1000000;

class ModifyWishlistItemPage extends StatefulWidget {
  const ModifyWishlistItemPage({this.existingItemId, super.key});

  final String? existingItemId;

  bool get isEditing => existingItemId != null;

  @override
  State<ModifyWishlistItemPage> createState() => _ModifyWishlistItemPageState();
}

class _ModifyWishlistItemPageState extends State<ModifyWishlistItemPage> {
  late final FormGroup _form;
  bool _formSeeded = false;
  Uint8List? _selectedImageBytes;
  String? _selectedContentType;

  @override
  void initState() {
    super.initState();
    final silverControl = FormControl<int>(
      validators: [
        Validators.required,
        Validators.min(1),
        Validators.max(_maxSilverPrice),
      ],
    );
    // reactive_forms only shows errorText once a control is touched, so
    // force the max-value error to render inline in create mode too
    silverControl.valueChanges.listen((_) {
      if (!silverControl.touched) {
        silverControl.markAsTouched();
      }
    });

    _form = FormGroup({
      _nameFieldKey: FormControl<String>(
        validators: [Validators.required],
      ),
      _descriptionFieldKey: FormControl<String>(),
      _silverPriceFieldKey: silverControl,
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<WishlistItemModificationBloc>()
        ..add(
          WishlistItemModificationBlocEvent.loadItem(
            itemId: widget.existingItemId,
          ),
        ),
      child:
          BlocConsumer<
            WishlistItemModificationBloc,
            WishlistItemModificationBlocState
          >(
            listenWhen: (previous, current) =>
                previous.blocStatus != current.blocStatus ||
                previous.saveCompleted != current.saveCompleted,
            listener: (context, state) {
              if (state.blocStatus ==
                      WishlistItemModificationBlocStatus.loaded &&
                  state.existingItem != null &&
                  !_formSeeded) {
                _formSeeded = true;
                final item = state.existingItem!;
                _form.control(_nameFieldKey).value = item.name;
                _form.control(_descriptionFieldKey).value = item.description;
                _form.control(_silverPriceFieldKey).value = item.silverPrice;
                // surface errors on seeded values without waiting for a touch
                _form.markAllAsTouched();
              }

              // pop only after the save plus any image upload finished
              if (state.saveCompleted) {
                context.pop();
              }
            },
            builder: (context, state) {
              return PageRoot(
                title: widget.isEditing ? 'Edit item' : 'New wishlist item',
                smallAppBar: true,
                body: _buildBody(context, state),
              );
            },
          ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WishlistItemModificationBlocState state,
  ) {
    if (state.blocStatus == WishlistItemModificationBlocStatus.loading) {
      return const Center(child: AppLoader(loadingMessage: 'Loading item'));
    }

    if (state.blocStatus == WishlistItemModificationBlocStatus.error) {
      return Center(
        child: TryAgainPlaceholder(
          message: 'Failed to load item.',
          onTryAgain: () => context.pop(),
        ),
      );
    }

    final isAnonymous =
        context.watch<AuthBloc>().state.currentUser?.isAnonymous ?? true;
    final isOnline = getIt<ConnectivityService>().isConnected;
    final canUploadImage = !isAnonymous && isOnline;

    return ReactiveForm(
      formGroup: _form,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.md),

            if (canUploadImage) ...[
              _buildImagePickerSection(state),
              const SizedBox(height: AppSpacing.md),
            ],

            AppContainer(
              padding: const EdgeInsets.all(AppSpacing.smx),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.medium(
                    'Item name',
                    boldText: true,
                    colorType: AppColorType.textLight,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ReactiveAppTextField(
                    formControlName: _nameFieldKey,
                    labelText: 'Name',
                    maxLines: 1,
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Name is required',
                    },
                  ),
                  const SizedBox(height: AppSpacing.smx),
                  AppText.medium(
                    'Item description',
                    boldText: true,
                    colorType: AppColorType.textLight,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ReactiveAppTextField(
                    formControlName: _descriptionFieldKey,
                    labelText: 'Description (optional)',
                  ),

                  const SizedBox(height: AppSpacing.md),

                  AppText.medium(
                    'Item price in silver coins',
                    boldText: true,
                    colorType: AppColorType.textLight,
                  ),
                  AppText.small(
                    'How many silver coins do you want to earn before buying this? Remember that 1 silver coin equalts to one task or habit completion or one journal entry creation. ',
                    colorType: AppColorType.textDark,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ReactiveAppNumberInput(
                    formControlName: _silverPriceFieldKey,
                    labelText: 'Silver price',
                    showIncrementDecrementButtons: false,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'Silver price is required',
                      ValidationMessage.min: (_) => 'Price must be at least 1',
                      ValidationMessage.max: (_) =>
                          'Price cannot exceed 1,000,000 silver',
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            ReactiveFormConsumer(
              builder: (context, form, _) {
                return AppButton.largePrimary(
                  text: widget.isEditing ? 'Save changes' : 'Create item',
                  icon: widget.isEditing
                      ? Icons.check_rounded
                      : Icons.add_rounded,
                  fullWidth: true,
                  disabled: !form.valid || state.isSaving,
                  isLoading: state.isSaving,
                  loadingText: 'Saving...',
                  onPressed: () => _onSave(context),
                );
              },
            ),

            if (widget.isEditing && state.existingItem != null) ...[
              const SizedBox(height: AppSpacing.sm),
              AppButton.largeDelete(
                text: 'Delete item',
                fullWidth: true,
                onPressed: () => _onDelete(context),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildImagePickerSection(WishlistItemModificationBlocState state) {
    return Center(
      child: Stack(
        children: [
          GestureDetector(
            onTap: () => _pickImage(context),
            child: AppContainer(
              width: 120,
              height: 120,
              showBorder: true,
              borderColor: AppColorType.ternary,
              borderWidth: 2,
              child: _selectedImageBytes != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(
                        AppRadius.smallRadius,
                      ),
                      child: Image.memory(
                        _selectedImageBytes!,
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    )
                  : WishlistItemImage(
                      itemId: state.existingItem?.id ?? '',
                      imageFilename: state.existingItem?.imageFilename,
                      size: 120,
                    ),
            ),
          ),
          Positioned(
            bottom: 2,
            right: 2,
            child: AppContainer(
              onTap: () => _pickImage(context),
              margin: const EdgeInsets.all(AppSpacing.xs),
              backgroundColor: AppColorType.ternaryTransparent,
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: const AppIcon(
                icon: CupertinoIcons.camera_fill,
                size: AppSpacing.mdx,
                color: AppColorType.ternary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage(BuildContext context) async {
    final imagePickerService = getIt<ImagePickerService>();
    final result = await imagePickerService.pickAndProcessImage(
      context,
      cropConfig: CropConfig.profilePicture,
    );
    switch (result) {
      case Success(:final value):
        setState(() {
          _selectedImageBytes = value.imageData;
          _selectedContentType = value.contentType;
        });
      case Failure():
        break;
    }
  }

  void _onSave(BuildContext context) {
    if (!_form.valid) return;

    final name = _form.control(_nameFieldKey).value as String;
    final description = _form.control(_descriptionFieldKey).value as String?;
    final silverPrice = _form.control(_silverPriceFieldKey).value as int;

    context.read<WishlistItemModificationBloc>().add(
      WishlistItemModificationBlocEvent.saveItem(
        creationDto: widget.isEditing
            ? null
            : WishlistItemCreationDto(
                name: name,
                silverPrice: silverPrice,
                description: description,
              ),
        modificationDto: widget.isEditing
            ? WishlistItemModificationDto(
                itemId: widget.existingItemId!,
                name: name,
                description: description,
                silverPrice: silverPrice,
              )
            : null,
        imageData: _selectedImageBytes,
        contentType: _selectedContentType,
      ),
    );
    // do not pop here, the listener pops once saveCompleted flips
  }

  Future<void> _onDelete(BuildContext context) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Delete wishlist item?',
        content: AppText.body(
          'This will permanently remove this item from your wishlist.',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () => context.pop(false),
          ),
          AppButton.text(
            text: 'Delete',
            boldText: true,
            onPressed: () => context.pop(true),
          ),
        ],
      ),
    );

    if ((confirmed ?? false) && context.mounted) {
      context.read<WishlistItemModificationBloc>().add(
        WishlistItemModificationBlocEvent.deleteItem(widget.existingItemId!),
      );
      context.pop();
    }
  }
}
