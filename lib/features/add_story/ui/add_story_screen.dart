import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/features/add_story/logic/add_story_cubit.dart';
import 'package:restaurant_calorie/features/add_story/logic/add_story_state.dart';
import 'package:restaurant_calorie/features/community/logic/stories_cubit.dart';
import '../../community/data/models/stories_response.dart';

class AddStoryScreen extends StatefulWidget {
  const AddStoryScreen({super.key});

  @override
  State<AddStoryScreen> createState() => _AddStoryScreenState();
}

class _AddStoryScreenState extends State<AddStoryScreen>
    with WidgetsBindingObserver {
  CameraController? _cameraController;
  bool _isInitializing = true;

  final TextEditingController _contentController = TextEditingController();

  // -------------------- INIT --------------------

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cameraController?.dispose();
    _contentController.dispose();
    super.dispose();
  }

  // -------------------- iOS LIFECYCLE --------------------

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_cameraController == null ||
        !_cameraController!.value.isInitialized) return;

    if (state == AppLifecycleState.inactive) {
      _cameraController!.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initCamera();
    }
  }

  // -------------------- CAMERA INIT --------------------

  Future<void> _initCamera() async {
    setState(() => _isInitializing = true);

    final status = await Permission.camera.status;
    if (!status.isGranted) {
      final result = await Permission.camera.request();
      if (!result.isGranted) {
        if (result.isPermanentlyDenied) {
          await openAppSettings();
        }
        if (mounted) context.pop();
        return;
      }
    }

    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      if (mounted) context.pop();
      return;
    }

    _cameraController = CameraController(
      cameras.first,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await _cameraController!.initialize();
    if (!mounted) return;

    setState(() => _isInitializing = false);
  }

  // -------------------- ACTIONS --------------------

  Future<void> _takePhoto() async {
    if (_cameraController == null ||
        !_cameraController!.value.isInitialized) return;

    final picture = await _cameraController!.takePicture();
    context.read<AddStoryCubit>().setImage(File(picture.path));
  }

  Future<void> _pickFromGallery() async {
    final status = await Permission.photos.request();
    if (!status.isGranted) {
      if (status.isPermanentlyDenied) {
        await openAppSettings();
      }
      return;
    }

    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null && mounted) {
      context.read<AddStoryCubit>().setImage(File(picked.path));
    }
  }

  // -------------------- UI --------------------

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddStoryCubit, AddStoryState>(
      listener: (context, state) {
        state.whenOrNull(
          loading: () => context.showLoadingDialog(),
          success: (data) {
            final story = Story(
              id: data.id,
              user: data.user,
              content: data.content,
              imageUrl: data.imageUrl,
              createdAt: data.createdAt,
              expiresAt: data.expiresAt,
            );
            context.read<StoriesCubit>().addMyStory(story);
            context.pop();
            context.pop();
          },
          failure: (_) {
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(AppStrings.unExpectedError)),
            );
          },
        );
      },
      builder: (context, state) {
        File? selectedImage;
        String content = '';

        // ---- PRESERVED CONTENT LOGIC ----
        state.maybeWhen(
          imageSelected: (image, c) {
            selectedImage = image;
            content = c ?? '';
          },
          contentUpdated: (c, image) {
            selectedImage = image;
            content = c;
          },
          orElse: () {},
        );

        // keep TextEditingController in sync
        if (_contentController.text != content) {
          _contentController.text = content;
          _contentController.selection = TextSelection.fromPosition(
            TextPosition(offset: _contentController.text.length),
          );
        }

        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              Positioned.fill(
                child: selectedImage != null
                    ? Image.file(selectedImage!, fit: BoxFit.cover)
                    : _isInitializing
                    ? const Center(
                  child: CircularProgressIndicator(
                    color: ColorsManager.primary,
                  ),
                )
                    : CameraPreview(_cameraController!),
              ),

              // -------------------- TOP BAR --------------------
              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => context.pop(),
                    ),
                    IconButton(
                      icon: const Icon(Icons.photo, color: Colors.white),
                      onPressed: _pickFromGallery,
                    ),
                  ],
                ),
              ),

              // -------------------- BOTTOM CONTROLS --------------------
              Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (selectedImage != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: TextField(
                          controller: _contentController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: AppStrings.addADescription,
                            hintStyle:
                            const TextStyle(color: Colors.white70),
                            filled: true,
                            fillColor: Colors.black45,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),

                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (selectedImage == null)
                            FloatingActionButton(
                              backgroundColor: Colors.white,
                              onPressed: _takePhoto,
                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.black,
                              ),
                            ),

                          if (selectedImage != null)
                            FloatingActionButton(
                              backgroundColor: Colors.green,
                              onPressed: state.maybeWhen(
                                loading: () => null,
                                orElse: () => () {
                                  context
                                      .read<AddStoryCubit>()
                                      .createStory(
                                    content: _contentController.text
                                        .trim(),
                                    imageFile: selectedImage!,
                                  );
                                },
                              ),
                              child: state.maybeWhen(
                                loading: () => const CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                                orElse: () => const Icon(
                                  Icons.send,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
