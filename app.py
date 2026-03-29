from flask import Flask, request, jsonify
import tensorflow as tf
import numpy as np
import json
import cv2
import time

# Agora imports
from agora_token_builder import RtcTokenBuilder
from agora_token_builder.RtcTokenBuilder import Role_Attendee

app = Flask(__name__)

# ==========================
# AGORA CONFIG
# ==========================
APP_ID = "e91cc61449cc49279ffaf70e491c55d9"
APP_CERTIFICATE = "9ec98bf323c54c6fb39ca4393a723ad8"  # 🔴 PUT YOUR REAL CERTIFICATE
TOKEN_EXPIRATION_IN_SECONDS = 3600

# ==========================
# LOAD MODEL & CLASS NAMES
# ==========================
MODEL_PATH = "skin_disease_model_10class.keras"
CLASS_PATH = "class_names_10class.json"

model = tf.keras.models.load_model(MODEL_PATH)

with open(CLASS_PATH, "r") as f:
    class_names = json.load(f)

class_names = {v: k for k, v in class_names.items()}

IMG_SIZE = 224

# ==========================
# IMAGE PREPROCESS
# ==========================
def preprocess_image(image_bytes):
    image = np.frombuffer(image_bytes, np.uint8)
    image = cv2.imdecode(image, cv2.IMREAD_COLOR)
    image = cv2.resize(image, (224, 224))
    image = image.astype("float32") / 255.0
    image = np.expand_dims(image, axis=0)
    return image

# ==========================
# PREDICT API
# ==========================
@app.route("/predict", methods=["POST"])
def predict():
    if "image" not in request.files:
        return jsonify({"error": "No image uploaded"})

    file = request.files["image"]
    img = preprocess_image(file.read())

    preds = model.predict(img)[0]
    class_index = np.argmax(preds)
    confidence = float(preds[class_index] * 100)

    return jsonify({
        "disease": class_names[class_index],
        "confidence": round(confidence, 2)
    })

# ==========================
# AGORA TOKEN GENERATOR API
# ==========================
@app.route("/generate-token", methods=["GET"])
def generate_token():
    channel_name = request.args.get("channel")
    uid = request.args.get("uid")

    if not channel_name or not uid:
        return jsonify({"error": "channel and uid required"}), 400

    current_time = int(time.time())
    privilege_expired_ts = current_time + TOKEN_EXPIRATION_IN_SECONDS

    token = RtcTokenBuilder.buildTokenWithUid(
        APP_ID,
        APP_CERTIFICATE,
        channel_name,
        int(uid),
        Role_Attendee,
        privilege_expired_ts
    )

    return jsonify({
        "token": token,
        "appId": APP_ID,
        "channel": channel_name,
        "uid": uid
    })

# ==========================
# RUN SERVER
# ==========================
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
