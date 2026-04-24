# Entry point — mounts all routes and configures CORS for Flutter
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from routes import plant, disease

app = FastAPI(title="Smart Farming API", version="1.0")

# Allow requests from any origin (Flutter app on device)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(plant.router,   prefix="/api")
app.include_router(disease.router, prefix="/api")

@app.get("/health")
def health():
    return {"status": "ok"}