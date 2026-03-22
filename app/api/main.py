from fastapi.middleware.cors import CORSMiddleware
from fastapi import FastAPI, Depends
from auth import verify_token

app = FastAPI()
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],   # In production, specify allowed origins
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/")
def root():
    return {"message": "API is running"}


@app.get("/health")
def health():
    return {"status": "ok"}


# Protected endpoint
@app.get("/secure")
def secure_data(user=Depends(verify_token)):
    return {
        "message": "You are authorized",
        "user": user
    }