# Smart Farming App

A comprehensive smart farming application with Flutter frontend, FastAPI backend, and ML model training.

## Project Structure

- `frontend/`: Flutter mobile app for plant identification and disease detection
- `backend/`: FastAPI server providing API endpoints for inference
- `model/`: Python scripts for training machine learning models

## Setup Instructions

### Backend Setup

1. Navigate to the `backend` directory:
   ```bash
   cd backend
   ```

2. Install Python dependencies:
   ```bash
   pip install -r requirements.txt
   ```

3. Run the FastAPI server:
   ```bash
   uvicorn main:app --reload
   ```

The API will be available at `http://localhost:8000`.

### Frontend Setup

1. Ensure Flutter is installed on your system.

2. Navigate to the `frontend` directory:
   ```bash
   cd frontend
   ```

3. Install Flutter dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app on a connected device or emulator:
   ```bash
   flutter run
   ```

### Model Training

Navigate to the `model` directory and run the training scripts as needed:

- `python train_plant.py` - Train plant identification model
- `python train_disease.py` - Train disease detection model
- `python dataset_prep.py` - Prepare datasets
- `python export_tflite.py` - Export models to TensorFlow Lite format

## Features

- Plant identification from images
- Disease detection
- Voice commands
- Multi-language support (English, Hindi)

## API Endpoints

- `GET /` - Welcome message
- `GET /health` - Health check

## Troubleshooting

- Ensure Python 3.8+ is installed for backend
- Ensure Flutter SDK is properly configured
- Check that all dependencies are installed
- For Android: Ensure Android SDK and emulator are set up
- For iOS: Ensure Xcode is installed (macOS only)