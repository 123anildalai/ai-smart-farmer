from fastapi import FastAPI

app = FastAPI(title="Smart Farming API", version="1.0.0")

@app.get("/")
def read_root():
    return {"message": "Welcome to Smart Farming API"}

@app.get("/health")
def health_check():
    return {"status": "healthy"}