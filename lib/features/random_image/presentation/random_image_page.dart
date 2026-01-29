import 'package:aurora/core/data/local/random_image/model/random_image.dart';
import 'package:aurora/core/di/injectable_config.dart';
import 'package:aurora/core/l10n/locale_keys.g.dart';
import 'package:aurora/core/styling/app_colors.dart';
import 'package:aurora/core/styling/app_text_styles.dart';
import 'package:aurora/core/utils/snack_bars.dart';
import 'package:aurora/core/widgets/connectivity_listener.dart';
import 'package:aurora/features/random_image/presentation/bloc/random_image_bloc.dart';
import 'package:aurora/features/random_image/presentation/bloc/random_image_event.dart';
import 'package:aurora/features/random_image/presentation/bloc/random_image_state.dart';
import 'package:aurora/features/random_image/presentation/widgets/animated_image.dart';
import 'package:aurora/features/random_image/presentation/widgets/another_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RandomImageExtra {
  const RandomImageExtra({this.randomImage});

  final RandomImage? randomImage;
}

class RandomImagePage extends StatefulWidget {
  const RandomImagePage({super.key, required RandomImageExtra extra})
    : _extra = extra;

  static const routeName = '/random_image';

  final RandomImageExtra _extra;

  @override
  State<RandomImagePage> createState() => _RandomImagePageState();
}

class _RandomImagePageState extends State<RandomImagePage> {
  static const _backgroundAnimationDuration = Duration(milliseconds: 1200);
  static const _imageAnimationDuration = Duration(milliseconds: 800);
  static const _spacing = 8.0;
  static const _horizontalMargin = 16.0;
  static const _verticalMargin = 16.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<RandomImageBloc>()
        ..add(
          RandomImageEvent.init(initialRandomImage: widget._extra.randomImage),
        ),
      child: BlocConsumer<RandomImageBloc, RandomImageState>(
        listener: (context, state) {
          if (state.error != null) {
            showError(context, state.error!);
          }
        },
        builder: (context, state) {
          final url = state.randomImage?.url ?? widget._extra.randomImage?.url;
          final backgroundColor =
              state.randomImage?.backgroundColor ??
              widget._extra.randomImage?.backgroundColor ??
              AppColors.of(context).background;

          return Scaffold(
            body: AnimatedContainer(
              duration: _backgroundAnimationDuration,
              curve: Curves.easeInOut,
              color: backgroundColor,
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const minButtonHeight = 48.0;
                    final availableHeight =
                        constraints.maxHeight - (_verticalMargin * 2);
                    final availableWidth =
                        constraints.maxWidth - (_horizontalMargin * 2);
                    final maxImageSize =
                        availableHeight - minButtonHeight - _spacing;
                    final imageSize = maxImageSize.clamp(100.0, availableWidth);

                    return Stack(
                      children: [
                        const ConnectivityListener(),
                        Center(
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: _horizontalMargin,
                                vertical: _verticalMargin,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                spacing: _spacing,
                                children: [
                                  if (url != null)
                                    AnimatedImage(
                                      currentUrl: url,
                                      previousUrl:
                                          state.previousRandomImage?.url,
                                      size: imageSize,
                                      duration: _imageAnimationDuration,
                                    )
                                  else
                                    Semantics(
                                      label: LocaleKeys
                                          .semantics_imagePlaceholderLabel
                                          .tr(),
                                      child: Container(
                                        width: imageSize,
                                        height: imageSize,
                                        decoration: BoxDecoration(
                                          color: AppColors.of(
                                            context,
                                          ).background,
                                          border: Border.all(
                                            color: AppColors.of(
                                              context,
                                            ).primary,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            LocaleKeys.noImage.tr(),
                                            style: AppTextStyles.interfaceM,
                                          ),
                                        ),
                                      ),
                                    ),
                                  AnotherButton(
                                    width: imageSize,
                                    isLoading: state.isLoading,
                                    onPressed: () =>
                                        context.read<RandomImageBloc>().add(
                                          const RandomImageEvent.anotherImage(),
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
