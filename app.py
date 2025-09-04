import joblib
import pandas as pd
import streamlit as st

# === Load Model ===
MODEL_PATH = "models/model.pkl"
model = joblib.load(MODEL_PATH)

# === Streamlit UI ===
st.set_page_config(page_title="🏠 House Price Prediction", layout="centered")
st.title("🏠 House Price Prediction")
st.write("Enter house details below to get a price prediction:")

# Input fields
sqft = st.number_input("Square Footage", min_value=300, max_value=5000, value=1500)
bedrooms = st.slider("Bedrooms", 1, 6, 3)
bathrooms = st.slider("Bathrooms", 1, 4, 2)

if st.button("Predict Price"):
    df = pd.DataFrame([{"sqft": sqft, "bedrooms": bedrooms, "bathrooms": bathrooms}])
    prediction = model.predict(df)[0]
    st.success(f"💰 Predicted Price: **${prediction:,.2f}**")
