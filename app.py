import streamlit as st
import pandas as pd
from pathlib import Path

st.set_page_config(
    page_title="Flipkart Product Analytics",
    layout="wide"
)

st.title("Flipkart Product Analytics Dashboard")

file_path = Path(__file__).parent / "flipkart_final_cleaned.csv"

df = pd.read_csv(file_path)

col1, col2, col3, col4 = st.columns(4)

col1.metric("Total Products", len(df))

col2.metric(
    "Average Price",
    f"₹{df['discount_price'].mean():,.2f}"
)

col3.metric(
    "Average Rating",
    round(df["rating"].mean(), 2)
)

col4.metric(
    "Average Discount",
    f"{df['discount_percentage'].mean():.2f}%"
)

st.subheader("Category Wise Products")

st.bar_chart(df["category"].value_counts())

st.subheader("Flipkart Product Dataset")

st.dataframe(df)