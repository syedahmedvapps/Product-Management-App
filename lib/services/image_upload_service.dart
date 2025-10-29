import 'dart:io';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class ImgBBService {
  final Dio _dio = Dio();
  final ImagePicker _picker = ImagePicker();
  
  static const String _apiKey = '3d2fbfb3e5d1b6d772a4861e65050944';
  static const String _uploadUrl = 'https://api.imgbb.com/1/upload';

  /// Pick image from gallery
  Future<File?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );
      
      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<File?> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );
      
      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<String?> uploadImage(File imageFile) async {
    try {
      FormData formData = FormData.fromMap({
        'key': _apiKey,
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: 'product_${DateTime.now().millisecondsSinceEpoch}.jpg',
        ),
      });

      Response response = await _dio.post(
        _uploadUrl,
        data: formData,
        options: Options(
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        return response.data['data']['url'];
      }
      
      return null;
    } on DioException catch (e) {
      print('Upload error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected error: $e');
      return null;
    }
  }

  Future<String?> uploadImageWithProgress(
    File imageFile,
    void Function(double progress) onProgress,
  ) async {
    try {
      FormData formData = FormData.fromMap({
        'key': _apiKey,
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: 'product_${DateTime.now().millisecondsSinceEpoch}.jpg',
        ),
      });

      Response response = await _dio.post(
        _uploadUrl,
        data: formData,
        options: Options(
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        ),
        onSendProgress: (sent, total) {
          double progress = sent / total;
          onProgress(progress);
        },
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        return response.data['data']['url'];
      }
      
      return null;
    } on DioException catch (e) {
      print('Upload error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected error: $e');
      return null;
    }
  }
}