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

class _AddStoryScreenState extends State<AddStoryScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? cameras;
  final TextEditingController _contentController = TextEditingController();
  bool _isPermissionDenied = false;
  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    setState(() {
      _isInitializing = true;
      _isPermissionDenied = false;
    });

    // Request camera permission
    final status = await Permission.camera.request();

    if (status.isGranted) {
      try {
        cameras = await availableCameras();
        if (cameras != null && cameras!.isNotEmpty) {
          _cameraController = CameraController(cameras![0], ResolutionPreset.high);
          await _cameraController!.initialize();
          if (mounted) {
            setState(() {
              _isInitializing = false;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              _isInitializing = false;
              _isPermissionDenied = true;
            });
            context.pop();
          }
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _isInitializing = false;
            _isPermissionDenied = true;
          });
          context.pop();
        }
      }
    } else if (status.isDenied || status.isPermanentlyDenied) {
      // Permission denied - pop the screen immediately
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppStrings.cameraPermissionRequired),
            duration: Duration(seconds: 2),
          ),
        );
        context.pop();
      }
    }
  }

  Future<void> _pickFromGallery() async {
    final status = await Permission.photos.request();
    if (!status.isGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Photo permission required")),
      );
      return;
    }

    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      context.read<AddStoryCubit>().setImage(File(picked.path));
    }
  }


  Future<void> _takePhoto(BuildContext context) async {
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      try {
        final picture = await _cameraController!.takePicture();
        context.read<AddStoryCubit>().setImage(File(picture.path));
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(AppStrings.failedToTakePhoto)));
      }
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _contentController.dispose();
    super.dispose();
  }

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
          failure: (msg) {
            context.pop();
            return ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(AppStrings.unExpectedError)));
          },
        );
      },
      builder: (context, state) {
        File? selectedImage;
        String content = '';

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

        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              Positioned.fill(
                child: selectedImage != null
                    ? Image.file(selectedImage!, fit: BoxFit.cover)
                    : _isInitializing
                    ? const Center(child: CircularProgressIndicator(color: ColorsManager.primary))
                    : (_cameraController != null && _cameraController!.value.isInitialized)
                    ? Center(child: CameraPreview(_cameraController!))
                    : const Center(child: CircularProgressIndicator(color: ColorsManager.primary)),
              ),

              // Top bar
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

              // Bottom controls
              Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Content input
                    if (selectedImage != null)
                      Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: TextField(
                          controller: _contentController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: AppStrings.addADescription,
                            hintStyle: const TextStyle(color: Colors.white70),
                            filled: true,
                            fillColor: Colors.black45,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),

                    // Buttons row
                    Padding(
                      padding: const EdgeInsetsDirectional.all(20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Capture button
                          if (selectedImage == null)
                            FloatingActionButton(
                              backgroundColor: Colors.white,
                              onPressed: () => _takePhoto(context),
                              child: const Icon(Icons.camera_alt, color: Colors.black),
                            ),

                          // Send button
                          if (selectedImage != null)
                            FloatingActionButton(
                              backgroundColor: Colors.green,
                              onPressed: state.when(
                                initial: () => null,
                                loading: () => null,
                                success: (_) => null,
                                failure: (_) => null,
                                imageSelected: (_, __) => () {
                                  context.read<AddStoryCubit>().createStory(
                                    content: _contentController.text.trim(),
                                    imageFile: selectedImage!,
                                  );
                                },
                                contentUpdated: (_, __) => () {
                                  context.read<AddStoryCubit>().createStory(
                                    content: _contentController.text.trim(),
                                    imageFile: selectedImage!,
                                  );
                                },
                              ),
                              child: state.when(
                                loading: () => const CircularProgressIndicator(color: Colors.white),
                                initial: () => const Icon(Icons.send, color: Colors.white),
                                success: (_) => const Icon(Icons.send, color: Colors.white),
                                failure: (_) => const Icon(Icons.send, color: Colors.white),
                                imageSelected: (_, __) =>
                                    const Icon(Icons.send, color: Colors.white),
                                contentUpdated: (_, __) =>
                                    const Icon(Icons.send, color: Colors.white),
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
