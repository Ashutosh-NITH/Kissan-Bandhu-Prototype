import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../utility/utility.dart';

class PredictionPage extends StatefulWidget {
  const PredictionPage({super.key});

  @override
  State<PredictionPage> createState() => _PredictionPageState();
}

class _PredictionPageState extends State<PredictionPage> {
  final label = {
    "0": "Apple___Apple_scab",
    "1": "Apple___Black_rot",
    "2": "Apple___Cedar_apple_rust",
    "3": "Apple___healthy",
    "4": "Blueberry___healthy",
    "5": "Cherry_(including_sour)___Powdery_mildew",
    "6": "Cherry_(including_sour)___healthy",
    "7": "Corn_(maize)___Cercospora_leaf_spot Gray_leaf_spot",
    "8": "Corn_(maize)___Common_rust_",
    "9": "Corn_(maize)___Northern_Leaf_Blight",
    "10": "Corn_(maize)___healthy",
    "11": "Grape___Black_rot",
    "12": "Grape___Esca_(Black_Measles)",
    "13": "Grape___Leaf_blight_(Isariopsis_Leaf_Spot)",
    "14": "Grape___healthy",
    "15": "Orange___Haunglongbing_(Citrus_greening)",
    "16": "Peach___Bacterial_spot",
    "17": "Peach___healthy",
    "18": "Pepper,_bell___Bacterial_spot",
    "19": "Pepper,_bell___healthy",
    "20": "Potato___Early_blight",
    "21": "Potato___Late_blight",
    "22": "Potato___healthy",
    "23": "Raspberry___healthy",
    "24": "Soybean___healthy",
    "25": "Squash___Powdery_mildew",
    "26": "Strawberry___Leaf_scorch",
    "27": "Strawberry___healthy",
    "28": "Tomato___Bacterial_spot",
    "29": "Tomato___Early_blight",
    "30": "Tomato___Late_blight",
    "31": "Tomato___Leaf_Mold",
    "32": "Tomato___Septoria_leaf_spot",
    "33": "Tomato___Spider_mites Two-spotted_spider_mite",
    "34": "Tomato___Target_Spot",
    "35": "Tomato___Tomato_Yellow_Leaf_Curl_Virus",
    "36": "Tomato___Tomato_mosaic_virus",
    "37": "Tomato___healthy",
  };
  File? _image;
  String? _result;
  bool _loading = false;

  final ImagePicker _picker = ImagePicker();

  // 🔗 Local FastAPI URL
  // Use 10.0.2.2 for Android Emulator
  // Use 127.0.0.1 for iOS Simulator
  // Use your PC’s LAN IP (e.g., http://192.168.1.5:8000/predict) for real device
  final String apiUrl = "http://10.0.2.2:8000/predict";

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _result = null;
      });
      await _uploadImage(_image!);
    }
  }

  Future<void> _uploadImage(File image) async {
    setState(() {
      _loading = true;
    });

    try {
      var request = http.MultipartRequest('POST', Uri.parse(apiUrl));
      request.files.add(await http.MultipartFile.fromPath('file', image.path));

      var response = await request.send();
      var responseData = await http.Response.fromStream(response);

      if (response.statusCode == 200) {
        var data = json.decode(responseData.body);
        setState(() {
          String predictedIndex = data['predicted_class'].toString();
          _result = "🌱 Disease: ${label[predictedIndex]}";
        });
      } else {
        setState(() {
          _result = "⚠️ Failed (${response.statusCode}): ${responseData.body}";
        });
      }
    } catch (e) {
      setState(() {
        _result = "❌ Error: Could not connect to server.\n$e";
      });
    }

    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.color2,
      appBar: AppBar(
        backgroundColor: MyAppColors.color3,
        title: Text("Leaf Scan".tr, style: AppTextStyles.heading6),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.center,
                child: Text(
                  "Upload or click a photo of your crop, and the app will instantly detect diseases. Get the disease name and tips to protect your crop."
                      .tr,
                  style: AppTextStyles.subheading4,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              // Selected Image
              _image != null
                  ? Image.file(_image!, height: 200)
                  : const Icon(Icons.image, size: 120, color: Colors.grey),
              const SizedBox(height: 20),

              // Buttons or Loader
              _loading
                  ? const CircularProgressIndicator()
                  : Column(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => _pickImage(ImageSource.gallery),
                          icon: const Icon(Icons.photo),
                          label: Text(
                            "Pick from Gallery".tr,
                            style: AppTextStyles.subheading4,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton.icon(
                          onPressed: () => _pickImage(ImageSource.camera),
                          icon: const Icon(Icons.camera_alt),
                          label: Text(
                            "Take a Photo".tr,
                            style: AppTextStyles.subheading4,
                          ),
                        ),
                      ],
                    ),
              const SizedBox(height: 20),

              // Prediction Result
              _result != null
                  ? Card(
                      color: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: SelectableText(
                          _result!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : Text(
                      "Pick or capture an image to see prediction".tr,
                      style: AppTextStyles.subheading5,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
