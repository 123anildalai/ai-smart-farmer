from fastapi import FastAPI, File, HTTPException, UploadFile
from fastapi.middleware.cors import CORSMiddleware

from services.image_utils import load_image_stats
from services.inference import detect_disease, predict_plant

app = FastAPI(title="Smart Farming API", version="1.0.0")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


def _read_root():
    return {"message": "Welcome to Smart Farming API"}


def _health_check():
    return {"status": "healthy"}


async def _predict_plant(file: UploadFile = File(...)):
    contents = await file.read()
    if not contents:
        raise HTTPException(status_code=400, detail="Empty file upload")

    try:
        stats = load_image_stats(contents)
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc

    return predict_plant(stats)


async def _detect_disease(file: UploadFile = File(...)):
    contents = await file.read()
    if not contents:
        raise HTTPException(status_code=400, detail="Empty file upload")

    try:
        stats = load_image_stats(contents)
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc

    return detect_disease(stats)


app.add_api_route("/", _read_root, methods=["GET"])
app.add_api_route("/api", _read_root, methods=["GET"])
app.add_api_route("/health", _health_check, methods=["GET"])
app.add_api_route("/api/health", _health_check, methods=["GET"])
app.add_api_route("/predict-plant", _predict_plant, methods=["POST"])
app.add_api_route("/api/predict-plant", _predict_plant, methods=["POST"])
app.add_api_route("/detect-disease", _detect_disease, methods=["POST"])
app.add_api_route("/api/detect-disease", _detect_disease, methods=["POST"])
