import os
from fastapi import FastAPI

app = FastAPI(title="Zero-Trust Supply Chain Demo")


@app.get("/")
def root():
    return {
        "service": "zero-trust-demo-api",
        "version": os.getenv("APP_VERSION", "1.0.0"),
        "status": "running",
    }


@app.get("/health")
def health():
    return {"status": "Hellobrother man"}