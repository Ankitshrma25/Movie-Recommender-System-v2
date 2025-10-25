# Movie Recommender System

A content-based movie recommendation system built with Streamlit that suggests similar movies based on your selection and displays their posters.

## Features

- Content-based movie recommendations using cosine similarity
- Fetches and displays movie posters using TMDb API
- Interactive web interface with Streamlit
- Processes movies based on genres, keywords, cast, crew and overview
- Shows top 5 similar movie recommendations

## Technology Stack

- Python 3.10+
- Streamlit for web interface
- Scikit-learn for content-based filtering
- NLTK for text processing
- TMDb API for movie data and posters
- Pandas & NumPy for data processing

## Project Structure

```
.
├── app.py                 # Streamlit web application
├── requirements.txt       # Python dependencies
├── setup.sh              # Setup script for deployment
├── Procfile              # Heroku deployment file
├── dataset/
│   ├── tmdb_5000_movies.csv    # Movies dataset
│   └── tmdb_5000_credits.csv   # Credits dataset
└── notebook/
    └── movie-recommender-system.ipynb    # Data preprocessing notebook
```

## How It Works

1. **Data Preprocessing**:
   - Combines movies and credits data from TMDb dataset
   - Extracts relevant features (genres, keywords, cast, crew, overview)
   - Processes text data using NLTK
   - Creates tags by combining all features
   - Vectorizes tags using CountVectorizer
   - Computes cosine similarity between movies

2. **Recommendation Engine**:
   - Uses cosine similarity to find similar movies
   - Ranks movies based on similarity scores
   - Returns top 5 most similar movies

3. **Web Interface**:
   - Allows users to select a movie from dropdown
   - Displays recommended movies with their posters
   - Fetches posters using TMDb API

## Setup & Installation

1. Clone the repository:
```bash
git clone https://github.com/Ankitshrma25/Movie-Recommender-System-v2.git
cd Movie-Recommendator-system
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

3. Set up TMDb API:
   - Get an API key from [TMDb](https://www.themoviedb.org/documentation/api)
   - Replace the API key in `app.py`

4. Run the application:
```bash
streamlit run app.py
```

## Usage

1. Select a movie from the dropdown menu
2. Click "Recommend" button
3. View 5 recommended movies with their posters

## Data Sources

The system uses the TMDb 5000 Movie Dataset which includes:
- Movie metadata (genres, keywords, overview)
- Cast and crew information
- Movie posters via TMDb API

## Future Improvements

- Add user-based collaborative filtering
- Implement rating-based recommendations
- Add movie trailers and reviews
- Enhance UI with more movie details
- Add search functionality

## License

This project is for educational purposes. Movie data and posters are sourced from TMDb.

## Acknowledgments

- TMDb for providing the movie database and API
- Streamlit for the web framework
- NLTK and scikit-learn for ML tools
