mkdir -p ~/.streamlit/
echo "[general]
email = \"<YOUR_EMAIL_HERE>\"
" > ~/.streamlit/credentials.toml
echo "[server]
headless = true
enableCORS = false
" > ~/.streamlit/config.toml